{
  inputs,
  lib,
  ...
}: let
  moduleName = "gui-browser";
in {
  flake-file.inputs = {
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  flake.modules.homeManager.${moduleName} = {pkgs, ...}: {
    imports = [
      inputs.zen-browser.homeModules.twilight
    ];
    home.packages = [
      pkgs.bitwarden-desktop
      pkgs.fx-cast-bridge
    ];
    programs.zen-browser = {
      enable = true;
      nativeMessagingHosts = [
        pkgs.bitwarden-desktop
        pkgs.fx-cast-bridge
      ];
      policies = {
        DisableAppUpdate = true;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableTelemetry = true;
        DontCheckDefaultBrowser = true;
        NoDefaultBookmarks = true;
        OfferToSaveLogins = false;
        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };
        Preferences = {
          "browser.tabs.warnOnClose" = {
            "Value" = false;
            "Status" = "locked";
          };
        };
      };
    };
  };
}
