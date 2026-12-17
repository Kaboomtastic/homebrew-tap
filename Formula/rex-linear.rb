class RexLinear < Formula
  desc "Your Linear tickets in a Rex terminal view, with linked PRs and comments"
  homepage "https://github.com/Kaboomtastic/rex-linear"
  url "https://github.com/Kaboomtastic/rex-linear/archive/refs/tags/v0.0.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/tickets"
  end

  def caveats
    <<~EOS
      Add the cmd+i shortcut to Rex:  tickets shortcut
      Sign in to Linear:              tickets login
      The pull request view needs the GitHub CLI:  brew install gh
    EOS
  end

  test do
    assert_match "tickets #{version}", shell_output("#{bin}/tickets --version")
  end
end
