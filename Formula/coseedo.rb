class Coseedo < Formula
  desc "Terminal client for Coseedo"
  homepage "https://www.coseedo.com/"
  version "1.0.16"

  on_macos do
    url "https://static.coseedo.com/coseedo-cli/1.0.16/coseedo-cli-1.0.16-darwin-arm64.tar.gz"
    sha256 "487f5b4e847e635fabc6b62b1775b7a5284e4acf45059b37c522c14980fe345a"
    depends_on arch: :arm64
  end

  on_linux do
    url "https://static.coseedo.com/coseedo-cli/1.0.16/coseedo-cli-1.0.16-linux-x64.tar.gz"
    sha256 "dde78e38a80b438f0edc1e9c0f06dd4921628a347e2431d30064cbd6884c95bd"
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
