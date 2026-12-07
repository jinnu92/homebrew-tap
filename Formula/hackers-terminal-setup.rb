class HackersTerminalSetup < Formula
  desc "Installer for a security, development and AI terminal environment"
  homepage "https://github.com/jinnu92/Hackers-terminal-setup"
  url "https://github.com/jinnu92/Hackers-terminal-setup/releases/download/v2.1.2/ter.sh"
  version "2.1.2"
  sha256 "cd2ab1d69a1ee2887d96d1cef84eaf7140b85d3734258abee2084356be22c955"
  license "MIT"

  def install
    bin.install "ter.sh" => "hackers-terminal-setup"
    # Started under this name the script acts as the hts command (config, doctor, ...).
    bin.install_symlink "hackers-terminal-setup" => "hts"
  end

  def caveats
    <<~EOS
      This formula installs only the launcher. Nothing else is changed until you run it.

      Preview what a run would do:
        hackers-terminal-setup --dry-run --all

      Then pick components, for example:
        hackers-terminal-setup --shell-tools --config

      The short command hts is installed too:
        hts help
        hts doctor

      The offensive security tooling is for authorized testing, labs and CTFs only.
    EOS
  end

  test do
    assert_match "Hackers Terminal Setup #{version}", shell_output("#{bin}/hackers-terminal-setup --version")
    assert_match "Dry run complete", shell_output("#{bin}/hackers-terminal-setup --dry-run --fonts")
    assert_match "Usage: hts <command>", shell_output("#{bin}/hts")
    assert_match "Hackers Terminal Setup #{version}", shell_output("#{bin}/hts version")
    assert_match "Settings file:", shell_output("#{bin}/hts config")
  end
end
