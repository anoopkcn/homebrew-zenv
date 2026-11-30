class Zenv < Formula
  desc "Python virtual environment manager for HPC and development systems"
  homepage "https://github.com/anoopkcn/zenv"
  version "0.34.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.2/zenv-aarch64-macos.tar.gz"
      sha256 "2a9e6964cf81c989370161f340a857a77bb66554e2a8761909c8e7c5b8f12c15"
    end
    on_intel do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.2/zenv-x86_64-macos.tar.gz"
      sha256 "9b878b727bc885a806bcac93ddcfa6184f742fc75120e8cbdfe8cabb3d94327d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.2/zenv-aarch64-linux-musl.tar.gz"
      sha256 "294d0b1f798d10a4cd7b589384fdeae77824aa27c1dbcd6aea2f6db3a08d30a0"
    end
    on_intel do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.2/zenv-x86_64-linux-musl.tar.gz"
      sha256 "84fdc8a6bbbaa4049119eef1dec9c7e2650bcb4b664548b260edf53c9cc8ed9c"
    end
  end

  def install
    bin.install "zenv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zenv --version")
  end
end
