class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.122"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.122/agentplugins_0.1.122_darwin_arm64", using: :nounzip
      sha256 "e9d9fce60be3bad446e660fd8dd531e1b40338444d466add6cea4f937b783ef8"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.122/agentplugins_0.1.122_darwin_amd64", using: :nounzip
      sha256 "77749b1353c8a2ef761952cd877cd268d9960310f1de00c97e523e3d8dbcfe82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.122/agentplugins_0.1.122_linux_arm64", using: :nounzip
      sha256 "82600b5839bb80be29a412201f0a77ecf51ad6c940b5e9122c2f6c3698b24ef2"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.122/agentplugins_0.1.122_linux_amd64", using: :nounzip
      sha256 "a226aa1b9aeccddcd3df8ce7dc23fcb76f92cae40b48e64eee4f4a475b3ab1e7"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.122/THIRD_PARTY_NOTICES.txt", using: :nounzip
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
