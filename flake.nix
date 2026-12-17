{
  description = "Presentations at the speed of Markdown";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "i686-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem =
        { pkgs, system, ... }:
        let
          manifest = pkgs.lib.importJSON ./manifest.json;
          slidesdown = pkgs.callPackage ./default.nix { inherit pkgs; };
          yarnOfflineCache = pkgs.fetchYarnDeps {
            yarnLock = ./yarn.lock;
            hash = "sha256-yqpmFhHyXDAGuLlxCM4qa5cOPVSwwBPWWwfPk+DxCGg=";
          };

          revealjs = pkgs.fetchFromGitHub {
            # Source: https://github.com/hakimel/reveal.js
            owner = "hakimel";
            repo = "reveal.js";
            rev = "6.0.2";
            # hash = pkgs.lib.fakeHash;
            hash = "sha256-yh9Fwp8PT6fFrbSsih7cD9EzH2wbfd3idjyemOQTqF8=";
          };

          revealjsPlugins = pkgs.fetchFromGitHub {
            # Source: https://github.com/rajgoel/reveal.js-plugins
            owner = "rajgoel";
            repo = "reveal.js-plugins";
            rev = "4.6.0";
            # hash = pkgs.lib.fakeHash;
            hash = "sha256-N4PWZl4pMM4aeFpPN/Qve+BaUs+IEhlvq9FlQKwCLzk=";
          };

          revealPdfexport = pkgs.fetchFromGitHub {
            # Source: https://github.com/McShelby/reveal-pdfexport
            owner = "McShelby";
            repo = "reveal-pdfexport";
            rev = "2.0.1";
            # hash = pkgs.lib.fakeHash;
            hash = "sha256-XwcoME4hsZxl57CvhV5bC/K3ydkjfRQwweNPNfE/qh0=";
          };

          srvNodeModules = pkgs.stdenv.mkDerivation {
            pname = "${manifest.name}-node-modules";
            version = manifest.version;
            src = pkgs.lib.fileset.toSource {
              root = ./.;
              fileset = pkgs.lib.fileset.unions [
                ./package.json
                ./yarn.lock
              ];
            };
            nativeBuildInputs = with pkgs; [
              nodejs_26
              yarn
              yarnConfigHook
            ];
            inherit yarnOfflineCache;
            buildPhase = ''
              runHook preBuild
              yarn install --offline --frozen-lockfile --production=true --ignore-scripts
              runHook postBuild
            '';
            installPhase = ''
              runHook preInstall
              mkdir -p $out
              cp -r node_modules $out/
              runHook postInstall
            '';
          };

          published = pkgs.stdenv.mkDerivation {
            pname = "${manifest.name}-published";
            version = manifest.version;

            src = ./.;

            nativeBuildInputs = with pkgs; [
              nodejs_26
              yarn
              yarnConfigHook
            ];

            inherit yarnOfflineCache;

            buildPhase = ''
              runHook preBuild
              yarn install --offline --frozen-lockfile --ignore-scripts

              mkdir -p public/vendor

              # update-mathjax
              rm -rf public/vendor/mathjax
              ln -s "$PWD/node_modules/mathjax" public/vendor/mathjax

              # update-echarts
              rm -rf public/vendor/echarts
              ln -s "$PWD/node_modules/echarts/dist" public/vendor/echarts

              # update-unocss
              rm -rf public/vendor/unocss
              mkdir -p public/vendor/unocss
              for f in "$PWD"/node_modules/@unocss/runtime/*.js; do
                ln -s "$f" public/vendor/unocss/
              done

              # update-iconify
              rm -rf public/vendor/@iconify-json
              mkdir -p public/vendor/@iconify-json
              for f in "$PWD"/node_modules/@iconify/json/json/*.json; do
                name=$(basename "$f" .json)
                mkdir -p "public/vendor/@iconify-json/$name"
                ln -s "$f" "public/vendor/@iconify-json/$name/icons.json"
              done

              # update-dompurify
              rm -rf public/vendor/dompurify
              ln -s "$PWD/node_modules/dompurify/dist" public/vendor/dompurify

              # update-mermaid
              rm -rf public/vendor/mermaid
              ln -s "$PWD/node_modules/mermaid/dist" public/vendor/mermaid

              # update-marked
              rm -rf public/vendor/marked public/vendor/marked-base-url public/vendor/marked-gfm-heading-id public/vendor/github-slugger
              ln -s "$PWD/node_modules/marked/lib" public/vendor/marked
              ln -s "$PWD/node_modules/marked-base-url/src" public/vendor/marked-base-url
              ln -s "$PWD/node_modules/marked-gfm-heading-id/src" public/vendor/marked-gfm-heading-id
              ln -s "$PWD/node_modules/github-slugger" public/vendor/github-slugger

              # update-revealjs
              rm -rf public/vendor/reveal.js
              ln -s "${revealjs}/dist" public/vendor/reveal.js

              # update-revealjs-plugins
              rm -rf public/vendor/reveal.js-plugins
              cp -r ${revealjsPlugins} public/vendor/reveal.js-plugins
              chmod -R u+w public/vendor/reveal.js-plugins
              cp -f patches/chalkboard-plugin.js public/vendor/reveal.js-plugins/chalkboard/plugin.js

              # update-revealjs-pdfexport
              rm -rf public/vendor/reveal-pdfexport
              cp -r ${revealPdfexport} public/vendor/reveal-pdfexport
              chmod -R u+w public/vendor/reveal-pdfexport
              patch -d public/vendor/reveal-pdfexport -p4 < src/pdfexport_add_export.patch

              # update-highlight
              rm -rf public/vendor/highlight.js
              ln -s "$PWD/node_modules/highlight.js/styles" public/vendor/highlight.js

              # update-reveal-multiplex
              if [ -f multiplex/client.js ] && [ -f multiplex/master.js ]; then
                rm -rf public/vendor/multiplex
                mkdir -p public/vendor/multiplex
                ln -s "$PWD/multiplex/client.js" public/vendor/multiplex/client.js
                ln -s "$PWD/multiplex/master.js" public/vendor/multiplex/master.js
              fi

              rm -rf published
              yarn run build
              runHook postBuild
            '';

            installPhase = ''
              runHook preInstall
              cp -r published $out
              runHook postInstall
            '';
          };

          multiplexDir =
            if builtins.pathExists ./multiplex/package.json then
              let
                multiplexNodeModules = pkgs.importNpmLock.buildNodeModules {
                  npmRoot = ./multiplex;
                  nodejs = pkgs.nodejs_24;
                };
              in
              pkgs.runCommand "${manifest.name}-multiplex" { } ''
                mkdir -p $out/multiplex
                ln -s ${./multiplex/package.json} $out/multiplex/package.json
                ln -s ${./multiplex/package-lock.json} $out/multiplex/package-lock.json
                ln -s ${./multiplex/index.js} $out/multiplex/index.js
                ln -s ${multiplexNodeModules}/node_modules $out/multiplex/node_modules
              ''
            else
              pkgs.runCommand "${manifest.name}-multiplex-empty" { } ''
                mkdir -p $out/multiplex
              '';

          containerRoot = pkgs.runCommand "${manifest.name}-container-root" { } ''
            mkdir -p $out/srv
            ln -s ${./src/entrypoint.nu} $out/entrypoint.nu

            ln -s ${multiplexDir}/multiplex $out/multiplex

            ln -s ${./package.json} $out/srv/package.json
            ln -s ${./yarn.lock} $out/srv/yarn.lock
            ln -s ${./vite.config.js} $out/srv/vite.config.js
            ln -s ${srvNodeModules}/node_modules $out/srv/node_modules

            cp -r ${published} $out/srv/public
            cp ${published}/index.html $out/srv/index.html
          '';

          allOsPackages = with pkgs; [
            # Nix packages: https://search.nixos.org/packages
            bashInteractive # bash used in scripts
            curl # HTTP and more CLI https://curl.se/
            # unstable.deno # JS interpreter https://deno.land/
            gh # GitHub CLI https://cli.github.com/
            git-cliff # Changelog generator https://github.com/orhun/git-cliff
            just # Simple make replacement https://just.systems/
            nodejs_26 # node used for husky installation and building https://nodejs.org/en/
            nushell # Nu Shell https://www.nushell.sh/
            yarn # JS package manager https://yarnpkg.com/
          ];
          linuxOnlyPackages = [ ];
        in
        {
          _module.args.pkgs = import inputs.nixpkgs {
            inherit system;
            overlays = [
              (self: super: {
                unstable = import inputs.nixpkgs-unstable {
                  inherit system;
                  # config.allowUnfree = true;
                };
              })
            ];
          };

          packages = {
            default = slidesdown;
            inherit slidesdown;

            docker = pkgs.dockerTools.streamLayeredImage {
              # Documentation: https://ryantm.github.io/nixpkgs/builders/images/dockertools/
              name = "${manifest.registry.name}/${manifest.name}";
              tag = manifest.version;

              contents = with pkgs; [
                dockerTools.usrBinEnv
                dockerTools.binSh
                dockerTools.caCertificates
                dockerTools.fakeNss
                bashInteractive
                cloudflared
                coreutils
                nodejs_26
                nushell
                tini
                yarn
                containerRoot
              ];

              enableFakechroot = true;
              fakeRootCommands = ''
                mkdir -p /tmp /srv/slides
                chmod 1777 /tmp
              '';

              config = {
                ExposedPorts = {
                  "8080/tcp" = { };
                };
                Entrypoint = [
                  "${pkgs.tini}/bin/tini"
                  "/entrypoint.nu"
                ];
                Env = [
                  "NODE_ENV=production"
                  "SERVING_SLIDESDOWN=1"
                  "PATH=/bin:/usr/bin"
                  "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
                ];
                WorkingDir = "/srv";
                Labels = {
                  # Well-known annotations: https://github.com/opencontainers/image-spec/blob/main/annotations.md
                  "org.opencontainers.image.ref.name" =
                    "${manifest.registry.name}/${manifest.name}:${manifest.version}";
                  "org.opencontainers.image.licenses" = manifest.license;
                  "org.opencontainers.image.description" = manifest.description;
                  "org.opencontainers.image.documentation" = manifest.registry.url;
                  "org.opencontainers.image.version" = manifest.version;
                  "org.opencontainers.image.vendor" = manifest.author;
                  "org.opencontainers.image.authors" = builtins.elemAt manifest.contributors 0;
                  "org.opencontainers.image.url" = manifest.homepage;
                  "org.opencontainers.image.source" = manifest.repository.url;
                  "org.opencontainers.image.revision" = manifest.version;
                };
              };
            };
          };
          devShells.default = pkgs.mkShell {
            nativeBuildInputs =
              if system == "x86_64-linux" then allOsPackages ++ linuxOnlyPackages else allOsPackages;
            buildInputs = [ ];
          };
        };
    };
}
