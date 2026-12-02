class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.117"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.117/agentplugins_0.1.117_darwin_arm64", using: :nounzip
      sha256 "358206177e38a7e5a18bed1ed685bc618ae0b1c7c016f41befb5174189a6c369"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.117/agentplugins_0.1.117_darwin_amd64", using: :nounzip
      sha256 "62d7178677fdd8b52449c8fa6e616ed0ffba2e31a350e41cdab9db290e911414"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.117/agentplugins_0.1.117_linux_arm64", using: :nounzip
      sha256 "7442c482a54dabdf8fe70228d6011099cc252f685eeba62455c9df030a2bc66c"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.117/agentplugins_0.1.117_linux_amd64", using: :nounzip
      sha256 "a240cc2c5044d2a51ab0adb1b9b6966f89a35143a25b6261c4e96e0e7844e17b"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.117/THIRD_PARTY_NOTICES.txt", using: :nounzip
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
