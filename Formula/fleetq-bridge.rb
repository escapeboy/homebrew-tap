class FleetqBridge < Formula
  desc "Connects FleetQ cloud agents to your local AI compute"
  homepage "https://fleetq.net"
  version "0.3.0"

  on_macos do
    url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.3.0/fleetq-bridge_0.3.0_macOS_all.tar.gz"
    sha256 "0ecc35bc807aeac8d580725014d422c769d7831723cdbacfb8dbf8c6d1a84d96"
  end

  on_linux do
    on_arm do
      url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.3.0/fleetq-bridge_0.3.0_Linux_arm64.tar.gz"
      sha256 "63e115069fac9d335122b8d4ff99676beeeb63e6d17bdc975c6e57f440d3cadf"
    end
    on_intel do
      url "https://github.com/escapeboy/fleetq-bridge/releases/download/v0.3.0/fleetq-bridge_0.3.0_Linux_amd64.tar.gz"
      sha256 "65150879f4f9f754dc58ca6858314967bbd82aca7cf8c7ad78290a4e85df0abe"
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
    assert_match "0.3.0", shell_output("#{bin}/fleetq-bridge --version")
  end
end
