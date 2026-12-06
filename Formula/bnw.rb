class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.12/bnw-0.11.12-universal-apple-darwin.tar.gz"
  sha256 "b24d9cb3c3c7d1043a984f650111df5d901be1b34243e9efecbd24c5b3e02e64"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.12/bnw-0.11.12-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f388bcd818e58c784a949a369cfa3d4e1d70be8bc0e7d725b68b166fc2c9516"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.12/bnw-0.11.12-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf75f6b8b141726e795832e29fe21cc0b57bdbb016c59de7d20534cc1c89c708"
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
