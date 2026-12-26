class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.125"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.125/agentplugins_0.1.125_darwin_arm64", using: :nounzip
      sha256 "c042071a7c8d7f19bcf7876f1041ed817de87142a64243671a05257be11e783c"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.125/agentplugins_0.1.125_darwin_amd64", using: :nounzip
      sha256 "155c7279c59416375adc706bc8d5f5cccaa129149ed0bcc92af68b0c67533efa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.125/agentplugins_0.1.125_linux_arm64", using: :nounzip
      sha256 "7ca986c8f6085b95673adeb8305fdc79aca4d39069ac9d84a554f18c3bb87f1e"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.125/agentplugins_0.1.125_linux_amd64", using: :nounzip
      sha256 "f627083804bb6925dcea3fdc4e7b892fe7a189c868dbc3d12a9ce86ad8120ae0"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.125/THIRD_PARTY_NOTICES.txt", using: :nounzip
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
