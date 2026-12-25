class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.124"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.124/agentplugins_0.1.124_darwin_arm64", using: :nounzip
      sha256 "254725dbcc7c6e4e0987f19404ecfc4d8d4680d026867fce404917244cc1bdb7"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.124/agentplugins_0.1.124_darwin_amd64", using: :nounzip
      sha256 "cfdb15d4f8859330553874a5244464c4d01a76594b208a5efb382a0924d92f80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.124/agentplugins_0.1.124_linux_arm64", using: :nounzip
      sha256 "9890fb1a73b63753beeed8546fa31ec7ae94ad5b9d28eaccff99f90e3b23ab8d"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.124/agentplugins_0.1.124_linux_amd64", using: :nounzip
      sha256 "7efd1976e70d356cec4f8e717e4e99d5dcffb6fc8866f2f1c6a1e7857fdfa8b9"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.124/THIRD_PARTY_NOTICES.txt", using: :nounzip
    sha256 "bd0fc8abac0562b3a4ee661ba9d2e834c8a75f57b7fd65bff917aa80db23a5b7"
  end

  def install
    asset = Dir["agentplugins_*"].fetch(0)
    bin.install asset => "agentplugins"
    chmod 0755, bin/"agentplugins"
    resource("third-party-notices").stage { prefix.install "THIRD_PARTY_NOTICES.txt" }
  end

  test do
    assert_equal "agentplugins #{version}", shell_output("#{bin}/agentplugins version").strip
  end
end
