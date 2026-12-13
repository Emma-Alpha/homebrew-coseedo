class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.8"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.8/coseedo-cli-1.0.8-darwin-arm64.tar.gz"
    sha256 "045bc785f639ce86ccdc90fde328be29603a7688a587cffa0a3a91c3281c27d3"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.8/coseedo-cli-1.0.8-linux-x64.tar.gz"
    sha256 "188c3d5b09cb5c880559c5266e4513f5dda08958cea31f5b1a41c32c5ca87dcd"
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
