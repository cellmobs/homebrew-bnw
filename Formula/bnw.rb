class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.14/bnw-0.11.14-universal-apple-darwin.tar.gz"
  sha256 "3587fca9e14a1511f45ff1052e7570aed8c3e74f1ad0bb258284e2da9e247399"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.14/bnw-0.11.14-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c8f663161b96d7decdc84191b8b62c4d04352313ffb88e98ae8abced31d068cb"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.14/bnw-0.11.14-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9aa9fd1b951e92b97f7f4f0845bb253d68e8d0dea9c8405b56eb5a1070285db4"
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
