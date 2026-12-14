class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.17"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.17/coseedo-cli-1.0.17-darwin-arm64.tar.gz"
    sha256 "2656a096ac27ec1a8377608771954c4ca101b4b49b631f567589654c0057ef9f"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.17/coseedo-cli-1.0.17-linux-x64.tar.gz"
    sha256 "96c781c2df83dfcef0082717731af0f15166b942c3362d10fdd59444b1afc632"
    depends_on arch: :x86_64
  end

  def install
    libexec.install "bin", "lib", "libexec", "node", "coseedo-cli.json"
    bin.write_exec_script libexec/"bin/coseedo"
  end

  test do
    assert_equal "coseedo #{version}", shell_output("#{bin}/coseedo --version").chomp
    assert_equal "coseedo #{version}", shell_output("#{libexec}/libexec/engine/bin/coseedo --version").chomp
  end
end
