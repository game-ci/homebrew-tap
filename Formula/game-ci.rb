class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.81"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.81/game-ci-macos-arm64.tar.gz"
      sha256 "49a9713d1862774a6c58ff154951150ede6d511881c11e149ec60df8e655d852"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.81/game-ci-macos-x64.tar.gz"
      sha256 "0615093f8b9605bd48c28d7a2575aed7feb92bc358d1658ab62dfa2eb481cf5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.81/game-ci-linux-arm64.tar.gz"
      sha256 "13754aa6d246d2a107688d7019a7d8b1dffab53912bcfbbb3d757e3fb7be3a3d"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.81/game-ci-linux-x64.tar.gz"
      sha256 "e6f581ba9e29953bef1810217672228548852f91388f3c540d643765e5d94b6d"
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
