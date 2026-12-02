class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.9/bnw-0.11.9-universal-apple-darwin.tar.gz"
  sha256 "c12a42efaf119a68ab0373c3abf0e0802af900f87151314dea799cc1879e5ae4"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.9/bnw-0.11.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9291972c5b1d0c53756d56654757a6c8787d0f41a1f2ee11da30cc52de0c39ab"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.9/bnw-0.11.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "152b102e6302b73b67c175fa48ba8f518ea6eec85caade48802a4f56ca80ff3c"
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
