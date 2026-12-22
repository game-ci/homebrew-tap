class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.85"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.85/game-ci-macos-arm64.tar.gz"
      sha256 "8e9ba0772147d2445d497e7f1eeccabc7772f517b23030424f69a4bea3febc82"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.85/game-ci-macos-x64.tar.gz"
      sha256 "9a3376b3c1b38b3392ab8e11cbdbc8e2d6a154075d33c17e7781703109a2c76b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.85/game-ci-linux-arm64.tar.gz"
      sha256 "56c1d636e4679217cf4a122f38f848f3fff76b440621008da4774946b01f2e16"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.85/game-ci-linux-x64.tar.gz"
      sha256 "a3639cbcfb6a5610935553a683b18c924ecf98c99a09df971b1f3a21f57e08fe"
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
