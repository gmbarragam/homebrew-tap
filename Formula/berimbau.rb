class Berimbau < Formula
  desc "Sets the rhythm of a board of cards worked by coding agents"
  homepage "https://github.com/gmbarragam/berimbau"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.4.0/berimbau_darwin_arm64.tar.gz"
      sha256 "7300fe566b835cd158d55c9f55996321f80930f2829ac3365da2e2dbe09b776f"
    end
    on_intel do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.4.0/berimbau_darwin_amd64.tar.gz"
      sha256 "5039d701cff23255a63a55bf58db7a857174bc00c1de78db52534f0112bc4e4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.4.0/berimbau_linux_arm64.tar.gz"
      sha256 "0d9122f7c97ac52c9cda8530ef01d3d9038aa7e89e557a752debbf87423d79ac"
    end
    on_intel do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.4.0/berimbau_linux_amd64.tar.gz"
      sha256 "b5a86f53dfbaa780fc969ccc3c91f6fc58a29b57ced8ac019c4f1ae3ccba342a"
    end
  end

  def install
    bin.install "berimbau"
  end

  # The service runs every registered board. ~/.local/bin is where Claude Code's own
  # installer puts claude, and a service does not read the shell's PATH.
  service do
    run [opt_bin/"berimbau", "serve"]
    keep_alive true
    environment_variables PATH: "#{Dir.home}/.local/bin:#{std_service_path_env}"
    log_path var/"log/berimbau.log"
    error_log_path var/"log/berimbau.log"
  end

  test do
    assert_match "berimbau #{version} ", shell_output("#{bin}/berimbau version")
  end
end
