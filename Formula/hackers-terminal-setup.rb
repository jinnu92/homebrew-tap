class HackersTerminalSetup < Formula
  desc "Installer for a security, development and AI terminal environment"
  homepage "https://github.com/jinnu92/Hackers-terminal-setup"
  url "https://github.com/jinnu92/Hackers-terminal-setup/releases/download/v2.1.0/ter.sh"
  version "2.1.0"
  sha256 "c950bfd3aa05b54f6ab51f9dd044fb03dbc0c00c23083b94c604d27f702c22b0"
  license "MIT"

  def install
    bin.install "ter.sh" => "hackers-terminal-setup"
  end

  def caveats
    <<~EOS
      This formula installs only the launcher. Nothing else is changed until you run it.

      Preview what a run would do:
        hackers-terminal-setup --dry-run --all

      Then pick components, for example:
        hackers-terminal-setup --shell-tools --config

      The offensive security tooling is for authorized testing, labs and CTFs only.
    EOS
  end

  test do
    assert_match "Hackers Terminal Setup #{version}", shell_output("#{bin}/hackers-terminal-setup --version")
    assert_match "Dry run complete", shell_output("#{bin}/hackers-terminal-setup --dry-run --fonts")
  end
end
