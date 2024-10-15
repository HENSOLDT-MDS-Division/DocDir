{ fetchurl, fetchgit, linkFarm, runCommand, gnutar }: rec {
  offline_cache = linkFarm "offline" packages;
  packages = [
    {
      name = "adler_32___adler_32_1.2.0.tgz";
      path = fetchurl {
        name = "adler_32___adler_32_1.2.0.tgz";
        url  = "https://registry.yarnpkg.com/adler-32/-/adler-32-1.2.0.tgz";
        sha512 = "/vUqU/UY4MVeFsg+SsK6c+/05RZXIHZMGJA+PX5JyWI0ZRcBpupnRuPLU/NXXoFwMYCPCoxIfElM2eS+DUXCqQ==";
      };
    }
    {
      name = "adler_32___adler_32_1.3.1.tgz";
      path = fetchurl {
        name = "adler_32___adler_32_1.3.1.tgz";
        url  = "https://registry.yarnpkg.com/adler-32/-/adler-32-1.3.1.tgz";
        sha512 = "ynZ4w/nUUv5rrsR8UUGoe1VC9hZj6V5hU9Qw1HlMDJGEJw5S7TfTErWTjMys6M7vr0YWcPqs3qAr4ss0nDfP+A==";
      };
    }
    {
      name = "cfb___cfb_1.2.2.tgz";
      path = fetchurl {
        name = "cfb___cfb_1.2.2.tgz";
        url  = "https://registry.yarnpkg.com/cfb/-/cfb-1.2.2.tgz";
        sha512 = "KfdUZsSOw19/ObEWasvBP/Ac4reZvAGauZhs6S/gqNhXhI7cKwvlH7ulj+dOEYnca4bm4SGo8C1bTAQvnTjgQA==";
      };
    }
    {
      name = "codepage___codepage_1.14.0.tgz";
      path = fetchurl {
        name = "codepage___codepage_1.14.0.tgz";
        url  = "https://registry.yarnpkg.com/codepage/-/codepage-1.14.0.tgz";
        sha512 = "iz3zJLhlrg37/gYRWgEPkaFTtzmnEv1h+r7NgZum2lFElYQPi0/5bnmuDfODHxfp0INEfnRqyfyeIJDbb7ahRw==";
      };
    }
    {
      name = "commander___commander_2.14.1.tgz";
      path = fetchurl {
        name = "commander___commander_2.14.1.tgz";
        url  = "https://registry.yarnpkg.com/commander/-/commander-2.14.1.tgz";
        sha512 = "+YR16o3rK53SmWHU3rEM3tPAh2rwb1yPcQX5irVn7mb0gXbwuCCrnkbV5+PBfETdfg1vui07nM6PCG1zndcjQw==";
      };
    }
    {
      name = "commander___commander_2.17.1.tgz";
      path = fetchurl {
        name = "commander___commander_2.17.1.tgz";
        url  = "https://registry.yarnpkg.com/commander/-/commander-2.17.1.tgz";
        sha512 = "wPMUt6FnH2yzG95SA6mzjQOEKUU3aLaDEmzs1ti+1E9h+CsrZghRlqEM/EJ4KscsQVG8uNN4uVreUeT8+drlgg==";
      };
    }
    {
      name = "crc_32___crc_32_1.2.2.tgz";
      path = fetchurl {
        name = "crc_32___crc_32_1.2.2.tgz";
        url  = "https://registry.yarnpkg.com/crc-32/-/crc-32-1.2.2.tgz";
        sha512 = "ROmzCKrTnOwybPcJApAA6WBWij23HVfGVNKqqrZpuyZOHqK2CwHSvpGuyt/UNNvaIjEd8X5IFGp4Mh+Ie1IHJQ==";
      };
    }
    {
      name = "exit_on_epipe___exit_on_epipe_1.0.1.tgz";
      path = fetchurl {
        name = "exit_on_epipe___exit_on_epipe_1.0.1.tgz";
        url  = "https://registry.yarnpkg.com/exit-on-epipe/-/exit-on-epipe-1.0.1.tgz";
        sha512 = "h2z5mrROTxce56S+pnvAV890uu7ls7f1kEvVGJbw1OlFH3/mlJ5bkXu0KRyW94v37zzHPiUd55iLn3DA7TjWpw==";
      };
    }
    {
      name = "fflate___fflate_0.3.11.tgz";
      path = fetchurl {
        name = "fflate___fflate_0.3.11.tgz";
        url  = "https://registry.yarnpkg.com/fflate/-/fflate-0.3.11.tgz";
        sha512 = "Rr5QlUeGN1mbOHlaqcSYMKVpPbgLy0AWT/W0EHxA6NGI12yO1jpoui2zBBvU2G824ltM6Ut8BFgfHSBGfkmS0A==";
      };
    }
    {
      name = "frac___frac_1.1.2.tgz";
      path = fetchurl {
        name = "frac___frac_1.1.2.tgz";
        url  = "https://registry.yarnpkg.com/frac/-/frac-1.1.2.tgz";
        sha512 = "w/XBfkibaTl3YDqASwfDUqkna4Z2p9cFSr1aHDt0WoMTECnRfBOv2WArlZILlqgWlmdIlALXGpM2AOhEk5W3IA==";
      };
    }
    {
      name = "printj___printj_1.1.2.tgz";
      path = fetchurl {
        name = "printj___printj_1.1.2.tgz";
        url  = "https://registry.yarnpkg.com/printj/-/printj-1.1.2.tgz";
        sha512 = "zA2SmoLaxZyArQTOPj5LXecR+RagfPSU5Kw1qP+jkWeNlrq+eJZyY2oS68SU1Z/7/myXM4lo9716laOFAVStCQ==";
      };
    }
    {
      name = "ssf___ssf_0.11.2.tgz";
      path = fetchurl {
        name = "ssf___ssf_0.11.2.tgz";
        url  = "https://registry.yarnpkg.com/ssf/-/ssf-0.11.2.tgz";
        sha512 = "+idbmIXoYET47hH+d7dfm2epdOMUDjqcB4648sTZ+t2JwoyBFL/insLfB/racrDmsKB3diwsDA696pZMieAC5g==";
      };
    }
    {
      name = "wmf___wmf_1.0.2.tgz";
      path = fetchurl {
        name = "wmf___wmf_1.0.2.tgz";
        url  = "https://registry.yarnpkg.com/wmf/-/wmf-1.0.2.tgz";
        sha512 = "/p9K7bEh0Dj6WbXg4JG0xvLQmIadrner1bi45VMJTfnbVHsc7yIajZyoSoK60/dtVBs12Fm6WkUI5/3WAVsNMw==";
      };
    }
    {
      name = "word___word_0.3.0.tgz";
      path = fetchurl {
        name = "word___word_0.3.0.tgz";
        url  = "https://registry.yarnpkg.com/word/-/word-0.3.0.tgz";
        sha512 = "OELeY0Q61OXpdUfTp+oweA/vtLVg5VDOXh+3he3PNzLGG/y0oylSOC1xRVj0+l4vQ3tj/bB1HVHv1ocXkQceFA==";
      };
    }
    {
      name = "xlsx___xlsx_0.16.9.tgz";
      path = fetchurl {
        name = "xlsx___xlsx_0.16.9.tgz";
        url  = "https://registry.yarnpkg.com/xlsx/-/xlsx-0.16.9.tgz";
        sha512 = "gxi1I3EasYvgCX1vN9pGyq920Ron4NO8PNfhuoA3Hpq6Y8f0ECXiy4OLrK4QZBnj1jx3QD+8Fq5YZ/3mPZ5iXw==";
      };
    }
  ];
}
