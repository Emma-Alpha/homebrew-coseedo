class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.15"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.15/coseedo-cli-1.0.15-darwin-arm64.tar.gz"
    sha256 "166de38e2ddf19ce16bcb1d3c9ebefa4157ab5935c872e814eb243143dd1d8e2"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.15/coseedo-cli-1.0.15-linux-x64.tar.gz"
    sha256 "0498f8e97174d25cb572bc257fd035001f5c78b572f0ab77a10fb6e29e218919"
    depends_on arch: :x86_64
  end

  def install
    libexec.install "bin", "lib", "libexec", "node", "coseedo-cli.json"
    bin.write_exec_script libexec/"bin/coseedo"
  end

  test do
    assert_equal "coseedo #{version}", shell_output("#{bin}/coseedo --version").lines.first.chomp
  end
end
