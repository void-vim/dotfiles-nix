{...}: {
  programs.firefox.profiles.default = {
    bookmarks = {
      force = true; # Optional: forces override of existing local bookmarks
      settings = [
        # {
        #   name = "NixOS";
        #   url = "https://nixos.org";
        # }
        {
          name = "Community Folders";
          toolbar = true; # Set to true if you want this folder on the Bookmarks Toolbar
          bookmarks = [
            {
              name = "NixOS";
              url = "https://nixos.org";
            }
            {
              name = "GitHub";
              url = "https://github.com";
            }
            {
              name = "Reddit";
              url = "https://reddit.com";
            }
          ];
        }
        {
          name = "Download or Stream";
          toolbar = true;
          bookmarks = [
            {
              name = "Ebook";
              url = "https://oceanofpdf.com";
            }
            {
              name = "YT";
              url = "https://dirpy.cc";
            }
            {
              name = "Free Media";
              url = "https://fmhy.net/";
            }
          ];
        }
      ];
    };

    settings = {
      "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      "browser.urlbar.placeholderName" = "DuckDuckGo";
      "browser.urlbar.placeholderName.private" = "DuckDuckGo";
      "browser.startup.homepage" = "chrome://browser/content/blanktab.html";
      "browser.search.region" = "US";
      "browser.uidensity" = "1";
      "doh-rollout.home-region" = "US";
      "sidebar.verticalTabs" = true;
      "sidebar.main.tools" = "";
    };

    userChrome = builtins.readFile ./user-chrome.css;
  };
}
