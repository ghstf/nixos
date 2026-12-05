{ lib, rustPlatform, fetchFromGitHub, pkg-config, dbus, aws-lc }:

rustPlatform.buildRustPackage {
  pname = "settings-tui";
  version = "unstable";

  src = fetchFromGitHub {
    owner = "ziuus";
    repo = "settings-tui";
    tag = "v0.1.23";
    hash = "sha256-8Nm/3aumLNzVFJ36LjwUJiXAV1AuLWyOd8LP2Ply/pg=";
  };

  cargoHash = "sha256-LMnfovVGqrrUGH8Vl1ly+6oHC8iIEjVXzHsKqT30d0M=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ dbus aws-lc ];

  meta = {
    description = "Terminal-based Linux control center";
    homepage = "https://github.com/ziuus/settings-tui";
    license = lib.licenses.mit;
    mainProgram = "settings-tui";
    platforms = lib.platforms.linux;
  };
}
