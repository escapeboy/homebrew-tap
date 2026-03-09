class FleetqBridge < Formula
  desc "Connects FleetQ cloud agents to your local AI compute"
  homepage "https://fleetq.net"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.2.0/fleetq-bridge_0.2.0_macOS_arm64.tar.gz"
      sha256 "a03605b6949135b1d928713c05b10892cbd55b670ae2856d1bea7992ecb4b9e4"
    end
    on_intel do
      url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.2.0/fleetq-bridge_0.2.0_macOS_amd64.tar.gz"
      sha256 "0f366ffd0d2026ce5e103283cf68cdfea7872680e700041dd22a2a7ae80c020f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.2.0/fleetq-bridge_0.2.0_Linux_arm64.tar.gz"
      sha256 "bbaa60697ecf9beac562781da0a9e8133785cd17facb2e174d14b1c35f44ca6a"
    end
    on_intel do
      url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.2.0/fleetq-bridge_0.2.0_Linux_amd64.tar.gz"
      sha256 "8c912c5c47beb7ee880cce25301892bdc902eba0041ba7a641065fe9ea3db0d8"
    end
  end

  def install
    bin.install "fleetq-bridge"
  end

  service do
    run [opt_bin/"fleetq-bridge", "daemon"]
    keep_alive true
    log_path var/"log/fleetq-bridge.log"
    error_log_path var/"log/fleetq-bridge.log"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/fleetq-bridge --version")
  end
end
