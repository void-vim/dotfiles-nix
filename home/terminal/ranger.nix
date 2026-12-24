{pkgs, ...}: {
  programs.ranger = {
    enable = true;

    settings = {
      preview_images = true;
      preview_images_method = "kitty";
      show_hidden = false;
    };
  };

  home.packages = with pkgs; [
    imagemagick # for image previews (used by scope.sh)
  ];
}
