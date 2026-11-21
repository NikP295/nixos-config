{ config, pkgs, ... }:

{
  imports = [
    ../hardware/thinkchad-hw.nix
    ../modules/system-settings.nix

    ../modules/common.nix
    ../modules/plasma/plasma.nix
    ../modules/hyprland/hyprland.nix
    ../modules/virtualization.nix

    ../modules/gaming.nix
    ../modules/programming.nix
    ../modules/neovim.nix
    ../modules/internet_apps.nix

    ../modules/misc_programs.nix
  ];
 
  environment.systemPackages = with pkgs; [
    mesa
    #amdvlk
    vulkan-loader
  ];

  programs.adb.enable = true;
  users.users.<your-username>.extraGroups = [ "adbusers" "kvm" ];

  nixpkgs.config.allowUnfree = true;

  networking.hostName = "nixos-thinkchad";
  networking.firewall.enable = true; 

  boot.kernelModules = [ "amdgpu" ];
 
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  hardware.cpu.amd.updateMicrocode = true;

  # Wayland support
  services.xserver.enable = true;
}
