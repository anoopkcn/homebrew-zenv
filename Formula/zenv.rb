class Zenv < Formula
  desc "Python virtual environment manager for HPC and development systems"
  homepage "https://github.com/anoopkcn/zenv"
  version "0.34.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.3/zenv-aarch64-macos.tar.gz"
      sha256 "2ca0b02bcbd7c449b80931f0c31ec699ec9abe33f39b8c03c5c180a76c9cf5e5"
    end
    on_intel do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.3/zenv-x86_64-macos.tar.gz"
      sha256 "8fcb6e229ad99e1ca6a91fb696a39650f2767ad9650e9ffbb3e1e9cc1f9f22d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.3/zenv-aarch64-linux-musl.tar.gz"
      sha256 "0032cc56a0a2a428e9696b77da958cd6c86fe1e8cc4895aca6aa1ca4a3a29432"
    end
    on_intel do
      url "https://github.com/anoopkcn/zenv/releases/download/v0.34.3/zenv-x86_64-linux-musl.tar.gz"
      sha256 "322e2e9bdee2527bf7f8c3b1f1e52683174d2ba67c23a3e2198d3694d9a87f59"
    end
  end

  def install
    bin.install "zenv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zenv --version")
  end
end
