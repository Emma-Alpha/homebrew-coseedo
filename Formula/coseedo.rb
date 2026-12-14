class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.13"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.13/coseedo-cli-1.0.13-darwin-arm64.tar.gz"
    sha256 "5cd2a98297e2e38b47e5b0b8582a55fe6f831739f11bd9ba61f226c5a7665285"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.13/coseedo-cli-1.0.13-linux-x64.tar.gz"
    sha256 "56e3cd13be72fb7d1d4e60beced166b5f8da572a7852a06d6724d2f7a6030393"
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
