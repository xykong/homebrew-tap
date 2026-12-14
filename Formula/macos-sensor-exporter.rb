class MacosSensorExporter < Formula
  desc "Prometheus exporter for macOS hardware sensors"
  homepage "https://github.com/xykong/macos-sensor-exporter"
  version "1.1.1"
  license "MIT"

  on_arm do
    url "https://github.com/xykong/macos-sensor-exporter/releases/download/v1.1.1/macos-sensor-exporter_1.1.1_Darwin_arm64.tar.gz"
    sha256 "38018a3f40fa29722a0654eaf7320974625056fd84ce3fc09f9b09d3f9219872"
  end

  on_intel do
    url "https://github.com/xykong/macos-sensor-exporter/releases/download/v1.1.1/macos-sensor-exporter_1.1.1_Darwin_x86_64.tar.gz"
    sha256 "4824d1443f6ca2c39f27b100ed80b7a6441f038db478d84426f89df5d51e3dc2"
  end

  depends_on :macos

  def install
    bin.install "macos-sensor-exporter"
  end

  def caveats
    <<~EOS
      To start the exporter:
        macos-sensor-exporter start

      To run as a service:
        brew services start macos-sensor-exporter

      To view sensor data:
        macos-sensor-exporter show
    EOS
  end

  service do
    run [opt_bin/"macos-sensor-exporter", "start"]
    keep_alive true
    log_path var/"log/macos-sensor-exporter.log"
    error_log_path var/"log/macos-sensor-exporter.log"
    working_dir var
  end
end
