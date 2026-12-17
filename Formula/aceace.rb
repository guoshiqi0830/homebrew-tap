class Aceace < Formula
  desc "Terminal Texas Hold'em arena for humans and AI agents"
  homepage "https://github.com/guoshiqi0830/aceace"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm

    url "https://github.com/guoshiqi0830/aceace/releases/download/v0.1.1/aceace-darwin-arm64.tar.gz"
    sha256 "e30ce5efc921a501adaaea1a02aef9c1c043a6f5d67fa8f9edaf8fad5f160eb8"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/guoshiqi0830/aceace/releases/download/v0.1.1/aceace-linux-x64.tar.gz"
    sha256 "936d8631165a7ce517ac44a3a608924500915bbe77d9c0e0ad59790d0e20d83a"
  end

  def install
    bin.install "aceace"
    pkgshare.install "licenses", "LICENSE"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/aceace --version").strip
  end
end
