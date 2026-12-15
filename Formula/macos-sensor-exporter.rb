class MacosSensorExporter < Formula
  desc "Prometheus exporter for macOS hardware sensors"
  homepage "https://github.com/xykong/macos-sensor-exporter"
  version "2.0.0"
  license "MIT"

  on_arm do
    url "https://github.com/xykong/macos-sensor-exporter/releases/download/v2.0.0/macos-sensor-exporter_2.0.0_Darwin_arm64.tar.gz"
    sha256 "af35395d99c905fe9b8d463a51a8566b33af50c9efc50b728f58c66bb742ab5a"
  end

  on_intel do
    url "https://github.com/xykong/macos-sensor-exporter/releases/download/v2.0.0/macos-sensor-exporter_2.0.0_Darwin_x86_64.tar.gz"
    sha256 "60617b2b0dc96972a4c46a1dcde8071976f033a6ed36bcbdb3d43b8acc5aab75"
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
