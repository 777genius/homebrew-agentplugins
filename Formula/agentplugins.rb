class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.118"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.118/agentplugins_0.1.118_darwin_arm64", using: :nounzip
      sha256 "ceb903b6d0bbb9785a55e6db83d6612b8d0d1d9798c733b62274afffa699f382"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.118/agentplugins_0.1.118_darwin_amd64", using: :nounzip
      sha256 "1589422044ca9779cac9b18fbde14616ab6865d5974e5525bc8ad9392ed77484"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.118/agentplugins_0.1.118_linux_arm64", using: :nounzip
      sha256 "0d451fb975820a10331f5784f29be2035a0c1ca928b191cc1a2e18be746c0a44"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.118/agentplugins_0.1.118_linux_amd64", using: :nounzip
      sha256 "24f95d20d88f8b6bff29ef51e02549b4e2cbba9162fd491c5ffe5c98259bfb6f"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.118/THIRD_PARTY_NOTICES.txt", using: :nounzip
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
