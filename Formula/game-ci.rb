class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.76"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.76/game-ci-macos-arm64.tar.gz"
      sha256 "425e0c9b559bee23e5ff8b6c67efdf9341bcb688823af757d139b4eb7c95d438"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.76/game-ci-macos-x64.tar.gz"
      sha256 "1bb2dd247941b62534a26a628038e1fba589bdb7cb2b4e42c1d131d08bf78f9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.76/game-ci-linux-arm64.tar.gz"
      sha256 "de6ee5c93197050d9f84d8bd61f24845d2297dbf4faa04993af34d965bf9548d"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.76/game-ci-linux-x64.tar.gz"
      sha256 "b49c832e23cca815e6d326d90470ed722f396f7fdca478847debce10798f863b"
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
