{

  # Host name
  networking.hostName = "tebako";

  # Display rotation
  boot.loader.limine.extraConfig = "interface_rotation: 90";
  boot.kernelParams = [
    "fbcon=rotate:1"
    "video=DSI-1:panel_orientation=right_side_up"
  ];

}
