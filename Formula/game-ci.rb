class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.77"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.77/game-ci-macos-arm64.tar.gz"
      sha256 "33dc0feb205d462209d9b6add635718bf1674c6bf1030afd24911f8b25376b55"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.77/game-ci-macos-x64.tar.gz"
      sha256 "71204bb6871821f80e2b47751e701e98c876f9b4eabb35a7bc4979eab564b77b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.77/game-ci-linux-arm64.tar.gz"
      sha256 "0830773494ceceb1615cb1c3bb5fb5d91917b77ef805a173d028727458e31cf4"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.77/game-ci-linux-x64.tar.gz"
      sha256 "d6ba1a0cb72ee78f5771e227903cbff6a15106fbbfe6e717e26bbfb2915bba54"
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
