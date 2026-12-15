class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.82"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.82/game-ci-macos-arm64.tar.gz"
      sha256 "e2fc1bb29e931568f6b2de0c12a7112462fba4943ae47883f577bf6ed3e4caa0"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.82/game-ci-macos-x64.tar.gz"
      sha256 "7cc28eb7f56da387d40c8243b3e8ae57e7618a32fb22175c8379f733d76f624c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.82/game-ci-linux-arm64.tar.gz"
      sha256 "29f0611b8c066a9543f26dac6f5b618629426cda4cd3b8166d6bdbcbce4b5c9e"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.82/game-ci-linux-x64.tar.gz"
      sha256 "2a4e00bc16c64bb5342faa0fa6d4cfa59441decf7bd64ddf51ba4a8ad0ba9161"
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
