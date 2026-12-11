class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.79"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.79/game-ci-macos-arm64.tar.gz"
      sha256 "b284b36b22df3e435706b666a4cbda5184a40b2d0696e5440bbb0cc11cc252a8"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.79/game-ci-macos-x64.tar.gz"
      sha256 "6f3faf717051b04d83cbc425435c6a84dea7c1d31d78561e969824b83cc7f711"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.79/game-ci-linux-arm64.tar.gz"
      sha256 "f73b6502a6778293071a131946ce5b6ed0ae11d9292c6c379c77a4b7e427427f"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.79/game-ci-linux-x64.tar.gz"
      sha256 "cf6791f36edab44d363ab75f2bce0680ba859af43c82d1a3fcd1b3652c68b147"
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
