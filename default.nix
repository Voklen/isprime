{
	lib,
	fetchFromGitHub,
	rustPlatform,
	openssl,
	zstd,
	pkg-config,
}:

let
	CargoToml = with builtins; fromTOML (readFile ./Cargo.toml);
in
rustPlatform.buildRustPackage rec {
	pname = "isprime";
	version = CargoToml.package.version;

	src = lib.fileset.toSource {
		root = ./.;
		fileset = lib.fileset.unions [
			./src
			./Cargo.toml
			./Cargo.lock
		];
	};
	cargoLock = {
		lockFile = ./Cargo.lock;
	};

	nativeBuildInputs = [
		pkg-config
	];
	buildInputs = [
		openssl
		zstd
	];

	meta = {
		mainProgram = "isprimeapi";
		description = "An API to check if a number is prime";
		homepage = "https://isprimeapi.xyz/";
		license = lib.licenses.gpl3Only;
		maintainers = [ ];
	};
}
