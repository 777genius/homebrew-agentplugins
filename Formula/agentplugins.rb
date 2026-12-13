class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.120"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.120/agentplugins_0.1.120_darwin_arm64", using: :nounzip
      sha256 "3807036743846dfea72d0bd43add3f5bb45c23a31a9a6e33caf93ccdc55d9db6"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.120/agentplugins_0.1.120_darwin_amd64", using: :nounzip
      sha256 "63a3dfa4d5268cfdb85bc4570bb4a19178aaba06587c894f904b1e159f562395"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.120/agentplugins_0.1.120_linux_arm64", using: :nounzip
      sha256 "46341401cc5974983cb4ed39e0d4d01124b40f3a7cc4618bdeacc97446fb80a8"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.120/agentplugins_0.1.120_linux_amd64", using: :nounzip
      sha256 "bfc4a84398f76cecd173ea83dd2140e3e3faaac453ebcde12bcefed646acac02"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.120/THIRD_PARTY_NOTICES.txt", using: :nounzip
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
