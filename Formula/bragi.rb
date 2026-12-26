class Bragi < Formula
  desc "Local-first editorial CMS and decision ledger for human-agent co-writing"
  homepage "https://github.com/Fiction000/bragi"
  url "https://github.com/Fiction000/bragi/releases/download/v0.2.3/bragi-cms-0.2.3.tgz"
  sha256 "9771ad434b29e90acf7fc7a843e2725ba45b996091831926eda09d5be01e916a"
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
