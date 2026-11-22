{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          bazel_8
          llvmPackages_18.clang
          llvmPackages_18.clang-tools
          llvmPackages_18.lld
          python312
        ];

        shellHook = ''
          if [ ! -d .venv ]; then
            python -m venv .venv
          fi

          source .venv/bin/activate
        '';
      };
    };
}
