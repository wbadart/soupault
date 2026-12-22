{ darwin, ocamlPackages }:
ocamlPackages.buildDunePackage {
  pname = "soupault";
  version = "5.2.1";
  minimalOCamlVersion = "4.14";
  src = ./.;
  buildInputs = with ocamlPackages; [
    base64
    camomile
    cmarkit
    csv
    digestif
    ezjsonm
    fileutils
    jingoo
    lambdasoup
    lua-ml
    odate
    otoml
    spelll
    tsort
    yaml
  ];
  nativeBuildInputs = [
    darwin.sigtool
  ];
}
