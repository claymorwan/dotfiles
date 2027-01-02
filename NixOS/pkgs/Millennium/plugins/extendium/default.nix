{
  stdenvNoCC,
  lib,
  fetchzip,
}:

stdenvNoCC.mkDerivation rec {
  pname = "extendium";
  version = "2.0.5";

  src = fetchzip {
    url = "https://github.com/BossSloth/Extendium/releases/download/v${version}/extendium-${version}.zip";
    hash = "sha256-oG9cR3Pn+dwvlTUQBiOiWGtu4+n0Tt7uQi6+wpxv3xc=";
    stripRoot = false;
  };

  installPhase = ''
    cp -r extendium $out
  '';

  meta = {
    description = "";
    homepage = "";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ claymorwan ];
  };
}
