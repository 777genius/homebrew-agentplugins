class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.119"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.119/agentplugins_0.1.119_darwin_arm64", using: :nounzip
      sha256 "4bcee6a20b1483eb4d54c3662af010ef5cf44a18b66e9a392efd89cc4110d731"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.119/agentplugins_0.1.119_darwin_amd64", using: :nounzip
      sha256 "1b8ddac54490ab1935a72413633eae3713722db113b6f6c210c1ad04cbd5a9c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.119/agentplugins_0.1.119_linux_arm64", using: :nounzip
      sha256 "b5238f19ed9b72171af7d4cdebe5b2885c4a5acbee75713f6ce8f095a3b5c522"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.119/agentplugins_0.1.119_linux_amd64", using: :nounzip
      sha256 "133fe9b21759158b67c4a4d7edabd947fa86d655af62ffdfc8a0a2450f93f505"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.119/THIRD_PARTY_NOTICES.txt", using: :nounzip
    sha256 "f19bbcef2085b8ec5c11e242130d9218260ad70552a077af0fe2093184c75bfb"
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
