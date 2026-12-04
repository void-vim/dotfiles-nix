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
          name = "free proxy 1gb";
          url = "https://www.webshare.io/";
        }
        {
          name = "Crypto";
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

            {
              name = "Psychonaut Incubation Program";
              url = "https://psy.xyz/psychonaut?icode=2F5E9C8C";
            }
            {
              name = "ETH on Ethereum | Relay";
              url = "https://relay.link/bridge/robinhood?fromChainId=1&toCurrency=0x0000000000000000000000000000000000000000";
            }
            {
              name = "Waypoint MintScan";
              url = "https://waypoint.tools/mintscan/#0x387c41b0b2f1128de44db1bcf8baad085f26392c";
            }
            {
              name = "Swap X17Z on Robinhood | Trade at Best Price | Matcha";
              url = "https://matcha.xyz/tokens/robinhood/0xf1c66c8d49744067333dbf2ca2ad01aa92b12777?sellChain=4663&sellAddress=0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee&sellAmount=0.004734545539440819";
            }
            {
              name = "Callouts — Realtime pump.fun + fomo callouts, trades & leaderboards";
              url = "https://callouts.pro/";
            }
            {
              name = "fomopulse — the live tape";
              url = "https://fomopulse.app/?window=1h";
            }
            {
              name = "Signals Feed";
              url = "https://data-public.vercel.app/";
            }
            {
              name = "FOMO Twitter Tracker · Buy the tweet before the crowd sees it";
              url = "https://fomotrackers.com/#use";
            }
            {
              name = "Fomo Ape Terminal — Thesis high conviction trades";
              url = "https://apesonfomo.com/";
            }
            {
              name = "leak.me — alpha, leaked";
              url = "https://leak.me/";
            }
            {
              name = "rhtrenches — live fomo.family trader tape";
              url = "https://rhtrenches.com/";
            }
            {
              name = "HoodStalk — Robinhood Chain, watched";
              url = "https://www.hoodstalk.ai/address/0x49BbF2b70955Fb3a106e084D4BFDa92d334573d2";
            }
            {
              name = "Revoke Your Token Approvals on Over 100 Networks | Revoke.cash";
              url = "https://revoke.cash/";
            }
            {
              name = "Trending Solana Tokens | Live Price Action";
              url = "https://www.solanatracker.io/tokens/trending";
            }
            {
              name = "Memecoin Launchpad Fees & Revenue Rankings | MemeFees";
              url = "https://memefees.com/";
            }
            {
              name = "Latest Crypto News | CoinDesk";
              url = "https://www.coindesk.com/latest-crypto-news";
            }
            {
              name = "CryptoPanic - News aggregator platform indicating impact on price and market for traders and cryptocurrency enthusiasts";
              url = "https://cryptopanic.com/news/33415740/Clandestine-Crypto-Mine-Uncovered-in-Mexican-Mountains-Highlights-Cartel-Power-Theft-and-Money-Laundering";
            }
            {
              name = "LaunchProof by THE LEAK — All Uniswap launches";
              url = "https://www.launchproof.fun/";
            }
            {
              name = "CoinCatapult — Discover the next crypto gem";
              url = "https://www.coincatapult.com/";
            }
            {
              name = "degentape · live trader tape";
              url = "https://degentape.com/";
            }
            {
              name = "whobought · who's buying what on Solana, live";
              url = "https://whobought.xyz/?side=buy&min=1000";
            }
            {
              name = "kolscan";
              url = "https://kolscan.io/";
            }
            {
              name = "Trending | Cielo";
              url = "https://app.cielo.finance/trending";
            }
            {
              name = "whobought · who's buying what on Solana, live";
              url = "https://whobought.xyz/";
            }
            {
              name = "Most Searched Crypto Accounts - Community Insights | Sorsa";
              url = "https://app.sorsa.io/most-searched";
            }
            {
              name = "Discover new web3 projects super early and get actionable Insights you can’t get anywhere else.";
              url = "https://app.moni.ai/followings-feed";
            }
            {
              name = "Degenerator on X: \"How to tell a memecoin's dead before the price does. If your bags are down you might not want to watch this: https://t.co/rbvZFHulbs\" / X";
              url = "https://x.com/Degeneratord/status/2103352310243942777";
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
