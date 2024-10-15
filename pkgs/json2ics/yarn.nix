{ fetchurl, fetchgit, linkFarm, runCommand, gnutar }: rec {
  offline_cache = linkFarm "offline" packages;
  packages = [
    {
      name = "_hapi_address___address_4.1.0.tgz";
      path = fetchurl {
        name = "_hapi_address___address_4.1.0.tgz";
        url  = "https://registry.yarnpkg.com/@hapi/address/-/address-4.1.0.tgz";
        sha512 = "SkszZf13HVgGmChdHo/PxchnSaCJ6cetVqLzyciudzZRT0jcOouIF/Q93mgjw8cce+D+4F4C1Z/WrfFN+O3VHQ==";
      };
    }
    {
      name = "_hapi_formula___formula_2.0.0.tgz";
      path = fetchurl {
        name = "_hapi_formula___formula_2.0.0.tgz";
        url  = "https://registry.yarnpkg.com/@hapi/formula/-/formula-2.0.0.tgz";
        sha512 = "V87P8fv7PI0LH7LiVi8Lkf3x+KCO7pQozXRssAHNXXL9L1K+uyu4XypLXwxqVDKgyQai6qj3/KteNlrqDx4W5A==";
      };
    }
    {
      name = "_hapi_hoek___hoek_9.3.0.tgz";
      path = fetchurl {
        name = "_hapi_hoek___hoek_9.3.0.tgz";
        url  = "https://registry.yarnpkg.com/@hapi/hoek/-/hoek-9.3.0.tgz";
        sha512 = "/c6rf4UJlmHlC9b5BaNvzAcFv7HZ2QHaV0D4/HNlBdvFnvQq8RI4kYdhyPCl7Xj+oWvTWQ8ujhqS53LIgAe6KQ==";
      };
    }
    {
      name = "_hapi_joi___joi_17.1.1.tgz";
      path = fetchurl {
        name = "_hapi_joi___joi_17.1.1.tgz";
        url  = "https://registry.yarnpkg.com/@hapi/joi/-/joi-17.1.1.tgz";
        sha512 = "p4DKeZAoeZW4g3u7ZeRo+vCDuSDgSvtsB/NpfjXEHTUjSeINAi/RrVOWiVQ1isaoLzMvFEhe8n5065mQq1AdQg==";
      };
    }
    {
      name = "_hapi_pinpoint___pinpoint_2.0.0.tgz";
      path = fetchurl {
        name = "_hapi_pinpoint___pinpoint_2.0.0.tgz";
        url  = "https://registry.yarnpkg.com/@hapi/pinpoint/-/pinpoint-2.0.0.tgz";
        sha512 = "vzXR5MY7n4XeIvLpfl3HtE3coZYO4raKXW766R6DZw/6aLqR26iuZ109K7a0NtF2Db0jxqh7xz2AxkUwpUFybw==";
      };
    }
    {
      name = "_hapi_topo___topo_5.1.0.tgz";
      path = fetchurl {
        name = "_hapi_topo___topo_5.1.0.tgz";
        url  = "https://registry.yarnpkg.com/@hapi/topo/-/topo-5.1.0.tgz";
        sha512 = "foQZKJig7Ob0BMAYBfcJk8d77QtOe7Wo4ox7ff1lQYoNNAb6jwcY1ncdoy2e9wQZzvNy7ODZCYJkK8kzmcAnAg==";
      };
    }
    {
      name = "ics___ics_2.26.2.tgz";
      path = fetchurl {
        name = "ics___ics_2.26.2.tgz";
        url  = "https://registry.yarnpkg.com/ics/-/ics-2.26.2.tgz";
        sha512 = "FlgLVXnW+0v51g0r2xMLHye3yxUQZ6e0cBweR5SonR5FzoSQnjWoSiacPQ3v+Y8uEJ1kokfrF7TZh39WRd0Hdg==";
      };
    }
    {
      name = "uuid___uuid_3.4.0.tgz";
      path = fetchurl {
        name = "uuid___uuid_3.4.0.tgz";
        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.4.0.tgz";
        sha512 = "HjSDRw6gZE5JMggctHBcjVak08+KEVhSIiDzFnT9S9aegmp85S/bReBVTb4QTFaRNptJ9kuYaNhnbNEOkbKb/A==";
      };
    }
  ];
}
