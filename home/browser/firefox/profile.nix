{...}: {
  programs.firefox.profiles.default = {
    bookmarks = {
      force = true; # Optional: forces override of existing local bookmarks
      settings = [
        {
          name = "Temp Mail";
          url = "https://temp-mail.org/";
        }
        {
          name = "Crypto Resource";
          toolbar = false;
          bookmarks = [
            {
              name = "Chainlist Explorer";
              url = "https://chainid.network/chains.json";
            }
            {
              name = "Blockscout api";
              url = "https://eth.blockscout.com/api/v2/addresses/0x5cddebd8a7b3bc60156550187bf5465b1c3290f5/token-transfers?type=ERC-20&filter=from";
            }
          ];
        }
        {
          name = "Community Folders";
          toolbar = false; # true if you want this folder on the Bookmarks Toolbar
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
              name = "YTDL";
              url = "https://dirpy.cc";
            }
            {
              name = "FMHY";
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
