class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.24/bnw-0.11.24-universal-apple-darwin.tar.gz"
  sha256 "30193e6c280c4b7a0ad30af210a988c18ea195493d56e8f35f2c7ed4b143f0e8"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.24/bnw-0.11.24-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da9ee8db3d6041a744d1e6ed48fc1f8ae5387f1d3ae351b0f38ec8aad9871ffd"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.24/bnw-0.11.24-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa1b82c97c3f41aeef9b951a4638a0a1815cfa35ffde63610ea1f69083ef6c4c"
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
