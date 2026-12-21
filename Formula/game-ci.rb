class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.84"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.84/game-ci-macos-arm64.tar.gz"
      sha256 "a048de81384b3ed26ce7c9a6bf080d5991268f9a08837e095ea45573c88fdb95"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.84/game-ci-macos-x64.tar.gz"
      sha256 "25ff70ae633be902cf57c0c2c6167ccb763800ac4432228fdd0e5a5ddd6ace59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.84/game-ci-linux-arm64.tar.gz"
      sha256 "073130fbbed818227c509f2f3d56547201ac42715f63ce4cbddbc4bcf66ed630"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.84/game-ci-linux-x64.tar.gz"
      sha256 "72fb94d55e6a963f1cac7e2c05c4cec8d6a70d0b521583c5fe19c6336977a239"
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
