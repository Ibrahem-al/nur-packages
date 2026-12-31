{ lib, fetchurl, python3, python3Packages, runCommand }:

let
  version = "0.5.1";

  module = python3Packages.buildPythonPackage {
    pname = "loadcap";
    inherit version;
    pyproject = true;
    src = fetchurl {
      url = "https://github.com/Ibrahem-al/loadcap/releases/download/v${version}/loadcap-${version}.tar.gz";
      hash = "sha256-uT10OzTGjoi4+HjiXh1lerJVSSx8D9fi5zp58jBwGQ4=";
    };
    build-system = [ python3Packages.hatchling ];
    dependencies = with python3Packages; [ fastapi psutil uvicorn ];
    pythonImportsCheck = [ "loadcap.app" ];
    # The usual wrapper puts this Python first in PATH, and `loadcap run -- python3 ...` would get it
    # instead of the user's own.
    dontWrapPythonPrograms = true;
  };

  # loadcap starts its coordinator with `sys.executable -m loadcap.server`, so it needs a Python that finds
  # loadcap. permitUserSite: otherwise PYTHONNOUSERSITE is set for the user's commands too.
  python = python3.buildEnv.override { extraLibs = [ module ]; permitUserSite = true; };
in
runCommand "loadcap-${version}"
{
  pname = "loadcap";
  inherit version;
  meta = {
    description = "Queue for heavy commands from parallel AI coding agents";
    longDescription = ''
      loadcap gives builds, tests and other heavy commands their share of CPU and memory on one computer. When
      several coding agents work at the same time, a command waits until there is room for it.
    '';
    homepage = "https://github.com/Ibrahem-al/loadcap";
    changelog = "https://github.com/Ibrahem-al/loadcap/blob/v${version}/CHANGELOG.md";
    license = with lib.licenses; [ asl20 mit ]; # MIT: the dashboard contains React
    sourceProvenance = with lib.sourceTypes; [ fromSource obfuscatedCode ]; # the dashboard's JavaScript comes minified
    mainProgram = "loadcap";
    platforms = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
  };
} ''
  mkdir -p $out/bin
  ln -s ${python}/bin/loadcap ${python}/bin/loadcap-coordinator $out/bin/
''
