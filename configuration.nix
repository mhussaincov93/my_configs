# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];




  # Bootloader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;
boot.kernelPackages = pkgs.linuxPackages_latest;
#boot.kernelPackages = pkgs.linuxPackages_zen;


  networking.hostName = "majid-top"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
networking.modemmanager.enable = true;
networking.networkmanager.wifi.powersave = false;
#networking.networkmanager.wifi.backend = "iwd";
#networking.wireless.iwd.enable = true;



#systemd configuration
  services.logind.lidSwitch = "ignore";
  services.logind.lidSwitchExternalPower = "ignore";









  # Set your time zone.
  time.timeZone = "Europe/London";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;
#hardware.opengl.enable = true;
  # Enable the MATE Desktop Environment.
  services.xserver.displayManager.lightdm.enable = true;
services.xserver.displayManager.gdm.enable = false;

  services.xserver.desktopManager.mate.enable = true;
#services.xserver.displayManager.lightdm.extraConfig = 
#services.xserver.desktopManager.mate.enableWaylandSession = true;

#enable mtp
services.gvfs.enable = true;








  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "uk";

  # Enable CUPS to print documents.
  services.printing.enable = false;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    jack.enable = true;
#services.pipewire.wireplumber.enable = true;
#services.pipewire.systemWide.enable = true;



    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
services.libinput.enable = true;

  # Enable Accessibility Features
  services.gnome.at-spi2-core.enable = true;
services.speechd.enable = true;
services.orca.enable = true;
#enable cleanup of store 
nix.optimise.automatic = true;
services.thermald.enable = true;


#pihole
#services.pihole-ftl.enable = true;

#services.pihole-web.enable = true;

#services.pihole-ftl.openFirewallDNS = true;
#services.pihole-ftl.openFirewallDHCP = true;
#services.pihole-ftl.openFirewallWebserver = false;
#services.pihole-web.ports = [ 3000 ];
#crab-hole
#services.crab-hole.enable = true;











#enable dnsmasq
services.dnsmasq.enable = true;



# enable appimage support
programs.appimage.enable = true;
#fan stuff
#hardware.fancontrol.enable = true;
#more hardware
#services.xserver.synaptics.enable = true;
hardware.usbStorage.manageShutdown = true;
hardware.cpu.intel.updateMicrocode = true;





#usb hardware
services.usbmuxd.enable = true;
hardware.cpu.x86.msr.enable = true;
services.thermald.ignoreCpuidCheck = true;






#torrent stuff
#deluge
services.deluge.enable = true;
#rtorrent
services.rtorrent.enable = true;
#enabling dconf
programs.dconf.enable = true;

#enable irqbalance
services.irqbalance.enable = true;




#vm stuff
virtualisation.libvirtd.qemu.swtpm.enable = true;
virtualisation.spiceUSBRedirection.enable = true;
virtualisation.libvirtd.qemu.ovmf.enable = true;
virtualisation.libvirtd.enable = true;
virtualisation.virtualbox.host.enableKvm = true;
virtualisation.virtualbox.host.enableExtensionPack = true;
#virtualisation.virtualbox.host.enable = true;
virtualisation.lxc.enable = true;
virtualisation.lxc.lxcfs.enable = true;
virtualisation.lxd.enable = true;
#virtualisation.virtualbox.host.addNetworkInterface = false;
virtualisation.podman.enable = true;
virtualisation.podman.dockerCompat = true;
#virtualisation.tpm.enable = true;
virtualisation.lxd.ui.enable = true;
virtualisation.containerd.enable = true;
virtualisation.containers.enable = true;


programs.nix-ld.enable = true;






#boot params
boot.kernelParams = [ "intel_pstate=disable"
"mitigations=off"  ];
  boot.blacklistedKernelModules = [ "intel_pstate"  ];
  boot.kernelModules = [ "acpi-cpufreq" ];
#hardware querks i  fix somehow
#network
hardware.usb-modeswitch.enable = true;
#bluetooth
  hardware.bluetooth.enable = true;
hardware.bluetooth.hsphfpd.enable = false;
services.blueman.enable = true;
#cpu
#services.cpupower-gui.enable = true;
services.upower.enable = true;

#calibre-web
services.calibre-web.enable = true;
services.calibre-web.options.enableBookUploading = true;
services.calibre-web.options.enableKepubify = true;
services.calibre-web.options.calibreLibrary = "/home/majid/Calibre Library";
services.calibre-web.options.enableBookConversion = true;







#graphics
  hardware.graphics.enable = true;
  hardware.graphics.extraPackages = [pkgs.vaapiIntel];
#enable undervolt
services.undervolt.enable = false;
services.undervolt.turbo = 1;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.majid = {
    isNormalUser = true;
    description = "majid";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;






#make sure nm-applet is working
programs.nm-applet.enable = true;

#work arounds{
  nixpkgs.config.permittedInsecurePackages = [
    "libsoup-2.74.3"
  ];




  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
  pcmanfm
nixos-generators
  aria2
#chromium
  espeak
espeakup
  speechd
fanficfare
nixos-option
bind

nix-bash-completions
nixops_unstablePlugins.nixos-modules-contrib
compose2nix
#audio
audacity
easyaudiosync
pipecontrol



dconf2nix
 # mate.pluma
dconf-editor
pwvucontrol
#sonusmix
gnome-sound-recorder
nh
#home-manager
#audio-recorder
#reco
tokodon



libdvdcss
p7zip
irqbalance
xarchiver
#linux-wifi-hotspot
streamripper
koboldcpp
llama-cpp
sqlitebrowser
mediainfo
mediainfo-gui




audacious
audacious-plugins
networkmanagerapplet
getmail6






usbutils
 # mate.mate-terminal
gpodder
orca
gparted
gpart
soundconverter
  lightdm
nvd
virt-manager
lsb-release
git
#qemu_full
qemu
xfce.xfburn
bleachbit




mygpoclient
opusfile
appimage-run
unzip
rar
cdrkit
fdk-aac-encoder
tageditor
libsForQt5.soundkonverter
systemdUkify
#sonobus
calibre-web
calibre









opusTools
libopusenc
android-tools
vlc
podman-tui
podman-compose
pods
fetchit
lilipod







gst_all_1.gstreamer
#mate.mate-tweak
#mate.mate-system-monitor
#mate.mate-netbook
#mate.mate-media
#mate.mate-backgrounds
#mate.engrampa
lm_sensors
swtpm
virt-v2v
linuxKernel.kernels.linux_zen
#linuxKernel.packages.linux_zen.x86_energy_perf_policy
libsoup_3
chromium


#linuxKernel.packages.linux_zen.virtio_vmmci
#linuxKernel.packages.linux_zen.kvmfr
#linuxKernel.packages.linux_zen.hpuefi-mod
linuxKernel.packages.linux_zen.cpupower

linux-firmware
#python314
yt-dlp
#qemu_kvm
nmap
zenmap
thunderbird
get_iplayer
ffmpeg-full
sox
quickemu
pipx
sayonara
qjackctl
wireshark




deluge
rtorrent
rdesktop
mp3cat
  lightdm-gtk-greeter
  ];

  environment.mate.excludePackages = with pkgs; [
mate.atril
mate.mate-screensaver
mate.caja-with-extensions



mate.caja
mate.caja-dropbox
mate.caja-extensions
mate.mate-user-guide
mate.mate-themes
mate.mate-power-manager
mate.mate-netbook
mate.mate-icon-theme
mate.mate-icon-theme-faenza
mate.mate-calc
mate.mate-backgrounds

  ];


  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
   services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
   networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
