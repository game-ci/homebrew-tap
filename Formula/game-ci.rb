class GameCi < Formula
  desc "CLI for building and testing games in CI (Unity, Godot, Unreal, Bevy)"
  homepage "https://game.ci"
  version "0.1.83"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.83/game-ci-macos-arm64.tar.gz"
      sha256 "76bf9ef2664e44bd579102b32b78b4890b9e4ec294b2dd8e82f79edafe03a508"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.83/game-ci-macos-x64.tar.gz"
      sha256 "d149029f1a53cc789d2745e4d7b670b77aff3c1ef858f429bc283167fc9f4131"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/game-ci/cli/releases/download/v0.1.83/game-ci-linux-arm64.tar.gz"
      sha256 "790a4374ad8842aedc3eae61b714b0fa44172e90a46a80ac6f56dfb7b5f79673"
    end
    on_intel do
      url "https://github.com/game-ci/cli/releases/download/v0.1.83/game-ci-linux-x64.tar.gz"
      sha256 "052ba38bcf4d36de3a9c2dd06b66a6c4418cde138e776485c9eb299193a85e7d"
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
