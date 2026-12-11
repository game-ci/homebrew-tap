class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.78"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.78/game-ci-macos-arm64.tar.gz"
      sha256 "552c7d8a25f570c350bc899cfb81b8cc20cf1e02e3cca76fbbb7380c0863f137"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.78/game-ci-macos-x64.tar.gz"
      sha256 "86c9c2494b3b6040ba8aa8cff8863cfc268504f1673fdb3bd5e5e52670f81e6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.78/game-ci-linux-arm64.tar.gz"
      sha256 "24e4b6ecd51c75d7d465525c55c2089c388f14c4e5bfe0d495a3261e3e64529d"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.78/game-ci-linux-x64.tar.gz"
      sha256 "2c26bd5aad177acd1d54fb09eb5b667764f204dba2d7d9af8f4c0b37dc7fc13a"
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
