{
  lib,
  fetchurl,
  fetchFromForgejo,
  fetchFromGitHub,
}:
let
  src = lib.importJSON ./src.json;
in
{
  inherit (src) packageVersion;
  source = fetchFromForgejo (
    src.source
    // {
      domain = "librewolf.dev";
      owner = "librewolf";
      repo = "source";
    }
  );
  firefox = fetchurl (
    src.firefox
    // {
      url = "mirror://mozilla/firefox/releases/${src.firefox.version}/source/firefox-${src.firefox.version}.source.tar.xz";
    }
  );

  firefoxVersion = src.firefox.version;

  l10n = fetchFromGitHub (
    src.l10n
    // {
      owner = "mozilla-l10n";
      repo = "firefox-l10n";
      name = "firefox-l10n";
    }
  );
}
