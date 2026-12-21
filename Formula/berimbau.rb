class Berimbau < Formula
  desc "Sets the rhythm of a board of cards worked by coding agents"
  homepage "https://github.com/gmbarragam/berimbau"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.5.0/berimbau_darwin_arm64.tar.gz"
      sha256 "8ebf7c5400d869b1e8f00354227877ba4a0c2d3e478ae87160222fedb0e9357c"
    end
    on_intel do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.5.0/berimbau_darwin_amd64.tar.gz"
      sha256 "43f26d8594e7db5f5f63ad9c3117fca4623e453aa062352bad9b5280c66d7ee3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.5.0/berimbau_linux_arm64.tar.gz"
      sha256 "684c3d03b2c224c2fa19e38ea3510a8400687e6edbc85c3cdadc4dc440ff6a47"
    end
    on_intel do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.5.0/berimbau_linux_amd64.tar.gz"
      sha256 "7b962af29d002cc2709a73bbb6c8ddb4330cbc85fd3b384a9be5d4f907cb0bff"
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
