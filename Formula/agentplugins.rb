class Agentplugins < Formula
  desc "Universal installer and lifecycle manager for Agent Plugins 1.0"
  homepage "https://github.com/777genius/universal-agent-plugins"
  version "0.1.123"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.123/agentplugins_0.1.123_darwin_arm64", using: :nounzip
      sha256 "1629bc3acf59433273cfc8b9ed6262a20d16005e5b3399574c555f9b70932f8a"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.123/agentplugins_0.1.123_darwin_amd64", using: :nounzip
      sha256 "ad3981dc654d4a9fbd4524fd25ec5a9b9dc7144728320ffe41184e7e4a864f38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.123/agentplugins_0.1.123_linux_arm64", using: :nounzip
      sha256 "cbb24cad3ae849fe5cada634fd0282f24ba8b5675da6c6bf57a3e74a7cad2efc"
    else
      url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.123/agentplugins_0.1.123_linux_amd64", using: :nounzip
      sha256 "e7b10f879f96c1e2c8e48b316607438fed7bd782da0e2022a06662360f7fa859"
    end
  end


  resource "third-party-notices" do
    url "https://github.com/777genius/universal-agent-plugins/releases/download/agentplugins-v0.1.123/THIRD_PARTY_NOTICES.txt", using: :nounzip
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
