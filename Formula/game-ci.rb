class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.80"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.80/game-ci-macos-arm64.tar.gz"
      sha256 "2d4efcab1707953542d974032c185d0f4a07e5f812fc12b6d4663a2b25127272"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.80/game-ci-macos-x64.tar.gz"
      sha256 "761f169972bfc86723070f460d98acda756d09ccea8febe5026d1aa592e03cda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.80/game-ci-linux-arm64.tar.gz"
      sha256 "cc56cf6c1132ddcc17f7752a5a040153b31eab5a05888d58170ed76c9ce0088b"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.80/game-ci-linux-x64.tar.gz"
      sha256 "47c1c2eb6d23bd774644c5f023bac9d6711d897aea0e738ac1d59105308f4fe1"
    end
  end

  def install
    # The binary is not self-contained: it resolves its own static assets
    # (default-build-script/, platforms/*, unity-config/) from a dist/
    # directory that must sit next to it on disk, and those are mounted into
    # Docker containers as real paths (see game-ci/cli#73). Keep the whole
    # extracted tree together in libexec and expose the binary via a wrapper
    # rather than symlinking it out of its directory.
    libexec.install "game-ci", "dist"
    (bin/"game-ci").write_env_script libexec/"game-ci", {}
  end

  test do
    assert_match "game-ci", shell_output("#{bin}/game-ci --help")
  end
end
