class Bragi < Formula
  desc "Local-first editorial CMS and decision ledger for human-agent co-writing"
  homepage "https://github.com/Fiction000/bragi"
  url "https://registry.npmjs.org/bragi-cms/-/bragi-cms-0.1.0.tgz"
  sha256 "8e6cd963e01f450a65b14000032d16fef945423f5129130f4e28057aefe8b7d8"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "bragi #{version}", shell_output("#{bin}/bragi --version")
    assert_match "bragi doctor", shell_output("#{bin}/bragi --help")
  end
end
