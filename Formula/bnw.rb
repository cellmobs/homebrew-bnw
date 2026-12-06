class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.13/bnw-0.11.13-universal-apple-darwin.tar.gz"
  sha256 "7e079298b599820df69632b822fb2141568fd83cc04b6ae6bd70752d8089acfc"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.13/bnw-0.11.13-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e02eedb62c8ee0401a0b8488b825d597e705dba58a0fa61077bda29ee7dd9fc9"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.13/bnw-0.11.13-aarch64-unknown-linux-musl.tar.gz"
      sha256 "87eb4f4eb2af7455d599a872476e71564a1730395c26f745e47201ee16179b5e"
    end
  end

  def install
    bin.install "bnw"
  end

  # `brew services start bnw` runs the node for the default data directory (~/.bnw).
  # `bnw service install` does the same without Homebrew; use one or the other.
  service do
    run [opt_bin/"bnw", "node", "start"]
    keep_alive crashed: true
    environment_variables RUST_LOG: "info"
    log_path var/"log/bnw.log"
    error_log_path var/"log/bnw.log"
  end

  def caveats
    <<~EOS
      Get started with:
        bnw setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bnw --version")
  end
end
