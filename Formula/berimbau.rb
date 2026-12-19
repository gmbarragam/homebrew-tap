class Berimbau < Formula
  desc "Sets the rhythm of a board of cards worked by coding agents"
  homepage "https://github.com/gmbarragam/berimbau"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.3.0/berimbau_darwin_arm64.tar.gz"
      sha256 "fbcdc4bdc614e42712d07ac795873bc2a9f37f8b0342aae9a431c61ed930d24a"
    end
    on_intel do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.3.0/berimbau_darwin_amd64.tar.gz"
      sha256 "b8dbdf64f1329567321869db44c4cb3531eca6fed24a4c45aeac04bac3a7b965"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.3.0/berimbau_linux_arm64.tar.gz"
      sha256 "078d9ff93ba5f0054490e96a469beb015f1a045d386a244c1bdd5cee30895902"
    end
    on_intel do
      url "https://github.com/gmbarragam/berimbau/releases/download/v0.3.0/berimbau_linux_amd64.tar.gz"
      sha256 "b322822f9513ddf5937e51d9688a09df6c6a9df6f076adbcd16f32b4231c1a5d"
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
