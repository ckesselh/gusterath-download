# The release the package is built from: the version and the flat sha256 of each file, as fetchurl checks them. The three
# numbers are the ones of SHA256SUMS.txt beside the files (nix hash convert --hash-algo sha256 --to sri <number>).
rec {
  version = "0.2.4";
  tag = "v${version}-beta";
  hashes = {
    "GusterRad-${tag}-linux-x86_64.tar.gz" = "sha256-+i+zepjejWv4zqwSOoKf56G/snDTB4x400ajzgprHG8=";
    # Map data that has not changed keeps the name of the version it came with, and lies in that release.
    "GusterRad-v0.2.3-beta-daten.pck" = "sha256-zOunpmWJ1v8xJhxmo4bZ9dYntxeACy+rDNouIifpZP0=";
    "GusterRad-${tag}-daten-2.pck" = "sha256-qzI7ruxvvggJZxAhE3box/EZ0BUJlOVQUrsbLQjdFM4=";
  };
}
