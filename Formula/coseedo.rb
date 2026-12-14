class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.14"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.14/coseedo-cli-1.0.14-darwin-arm64.tar.gz"
    sha256 "bd5e51dc49853789b62c2111a6e267533b677752bda0de8c9e86520317910388"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.14/coseedo-cli-1.0.14-linux-x64.tar.gz"
    sha256 "1cf7b2bc56c03a91986cfaf78ccea5994557af499d545cf047d6f2cfd71aeb0e"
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
