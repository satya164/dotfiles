{ pkgs, ... }:

let
  constants = {
    username = "satya";
  };
in
{
  imports = [
    ../../common/nix.nix
    ../../common/packages.nix
  ];

  system.primaryUser = "${constants.username}";

  environment.systemPackages = with pkgs; [
    watchman
    ccache
    clang-tools
    xcbeautify
    swiftlint
    cloudflared
    yt-dlp
    podman
    podman-compose
    vfkit # needed for podman
    gh
    fnm
  ];

  homebrew = {
    enable = true;
    onActivation.cleanup = "zap"; # remove brews not in the list
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;
    taps = [
      {
        name = "sdkman/tap";
        trusted = true;
      }
      {
        name = "anomalyco/tap";
        trusted = true;
      }
      {
        name = "facebook/fb";
        trusted = true;
      }
    ];
    brews = [
      "aria2"
      "cocoapods"
      "gnupg"
      "idb-companion"
      "pinentry-mac"
      "pnpm"
      "rbenv"
      "ruby-build"
      "scrcpy"
      "sdkman-cli"
      "xcode-build-server"
      "xcodes"
      "yarn"
    ];
    casks = [
      "affinity"
      "alfred"
      "android-studio"
      "appcleaner"
      "beeper"
      "bitwarden"
      "cleanshot"
      "clop"
      "cyberduck"
      "daisydisk"
      "discord"
      "ente-auth"
      "etcher"
      "firefox"
      "font-sf-compact"
      "font-sf-pro"
      "ghostty"
      "google-chrome"
      "harper-desktop"
      "hex"
      "home-assistant"
      "hoppscotch"
      "iina"
      "imageoptim"
      "latest"
      "maccy"
      "moonlight"
      "notunes"
      "obsidian"
      "paragon-ntfs"
      "passepartout"
      "pika"
      "pixelsnap"
      "podman-desktop"
      "rustdesk"
      "sf-symbols"
      "slack"
      "steam"
      "surfshark"
      "syncthing-app"
      "t3-code"
      "tailscale-app"
      "telegram"
      "the-unarchiver"
      "upscayl"
      "visual-studio-code"
      "whatsapp"
    ];
    masApps = {
      "Amperfy" = 1530145038;
      "Folder Quick Look" = 6753110395;
      "iMovie" = 408981434;
      "Infuse" = 1136220934;
      "Keynote" = 361285480;
      "Numbers" = 361304891;
      "Pages" = 361309726;
      "Pixel Perfect Tool" = 1512043611;
      "Pixelmator Pro" = 1289583905;
      "Prime Video" = 545519333;
      "Steam Link" = 1246969117;
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
  ];

  programs.zsh.enable = true;

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true; # Touch ID inside tmux
  };

  system.defaults = {
    dock.autohide = true;
    dock.autohide-delay = 0.0;
    dock.autohide-time-modifier = 1.0;
    dock.expose-group-apps = true;
    dock.mineffect = "scale";
    dock.minimize-to-application = true;
    dock.mru-spaces = false;
    dock.show-recents = false;
    dock.tilesize = 64;
    dock.wvous-bl-corner = 1; # Disable
    dock.wvous-br-corner = 1;
    dock.wvous-tl-corner = 2; # Mission Control
    dock.wvous-tr-corner = 1;
    finder.AppleShowAllExtensions = true;
    finder.FXDefaultSearchScope = "SCcf"; # Search current folder
    finder.FXEnableExtensionChangeWarning = false;
    finder.FXRemoveOldTrashItems = true;
    finder.NewWindowTarget = "Home";
    finder._FXSortFoldersFirst = true;
    finder._FXSortFoldersFirstOnDesktop = true;
    magicmouse.MouseButtonMode = "TwoButton";
    menuExtraClock.Show24Hour = true;
    menuExtraClock.ShowDate = 0; # Show date when space is available
    screencapture.location = "~/Desktop";
    screencapture.show-thumbnail = false;
    SoftwareUpdate.AutomaticallyInstallMacOSUpdates = true;
    spaces.spans-displays = false;
    trackpad.Clicking = true;
    WindowManager.EnableStandardClickToShowDesktop = false;
    WindowManager.EnableTiledWindowMargins = false;
    WindowManager.EnableTilingByEdgeDrag = true;
    WindowManager.EnableTopTilingByEdgeDrag = true;
    WindowManager.HideDesktop = true;
    ".GlobalPreferences"."com.apple.mouse.scaling" = 3.0;
    NSGlobalDomain."com.apple.mouse.tapBehavior" = 1;
    NSGlobalDomain."com.apple.sound.beep.feedback" = 1;
    NSGlobalDomain.AppleEnableMouseSwipeNavigateWithScrolls = false;
    NSGlobalDomain.AppleEnableSwipeNavigateWithScrolls = false;
    NSGlobalDomain.AppleFontSmoothing = 2;
    NSGlobalDomain.AppleScrollerPagingBehavior = true;
    NSGlobalDomain.AppleShowScrollBars = "WhenScrolling";
    NSGlobalDomain.NSAutomaticQuoteSubstitutionEnabled = false;
    NSGlobalDomain.NSAutomaticPeriodSubstitutionEnabled = false;

    CustomUserPreferences = {
      "com.apple.AdLib".allowApplePersonalizedAdvertising = false;
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
      "com.apple.screencapture".showsClicks = true;
      "com.apple.TimeMachine".DoNotOfferNewDisksForBackup = true;
    };
  };

  system.stateVersion = 6;
}
