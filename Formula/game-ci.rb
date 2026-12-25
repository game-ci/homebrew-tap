class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.86"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.86/game-ci-macos-arm64.tar.gz"
      sha256 "682501dec29798bf2bae7b2f2dcdab08b4ef0b3857b31f6e20b653971450eb04"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.86/game-ci-macos-x64.tar.gz"
      sha256 "2dd8894153f20409323407e1f2d484b0443de8a362488e5e7a0e2a993471e4d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.86/game-ci-linux-arm64.tar.gz"
      sha256 "99392337cd1475fbdde62316ec12ec0c030f81e90d095e5c0a6bc8f13c0cbc2e"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.86/game-ci-linux-x64.tar.gz"
      sha256 "2f8deb5eca9c6fc372e6453a1939c73cdd62e2b7d14aacf16c3e4f8dcdd717dc"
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
