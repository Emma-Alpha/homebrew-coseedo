class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.11"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.11/coseedo-cli-1.0.11-darwin-arm64.tar.gz"
    sha256 "f395cc3086723f6d9467116494e87423c9bddc7b891b06207d093400e6bdcbf6"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.11/coseedo-cli-1.0.11-linux-x64.tar.gz"
    sha256 "80277873506292e0ad796eb5497b3d717a4b4264d64662d2557c311d9ca04fd9"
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
