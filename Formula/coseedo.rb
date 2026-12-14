class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.12"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.12/coseedo-cli-1.0.12-darwin-arm64.tar.gz"
    sha256 "80037821858c8e9f2f91aadbc494cf68a670a9cec43d74d2c9ee7e2686118579"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.12/coseedo-cli-1.0.12-linux-x64.tar.gz"
    sha256 "d38277f76e2206223fbf46774ccf8bbb323f33225a77e86aac8988216ec0a799"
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
