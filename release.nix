# The release the package is built from: the version and the flat sha256 of each file, as fetchurl checks them. The three
# numbers are the ones of SHA256SUMS.txt beside the files (nix hash convert --hash-algo sha256 --to sri <number>).
rec {
  version = "0.2.3";
  tag = "v${version}-beta";
  hashes = {
    "GusterRad-${tag}-linux-x86_64.tar.gz" = "sha256-cfoh4t7rDGe5Uv4hg/iApoglB/2kLaVnZQ8+2TlrMaw=";
    "GusterRad-${tag}-daten.pck" = "sha256-zOunpmWJ1v8xJhxmo4bZ9dYntxeACy+rDNouIifpZP0=";
    "GusterRad-${tag}-daten-2.pck" = "sha256-hXK0XJdVoPZvE4+1BbTo0ZXhkSzNLQvcDWRpr6GXOVE=";
  };
}
