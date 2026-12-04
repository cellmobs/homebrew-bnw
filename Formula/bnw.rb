class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.10/bnw-0.11.10-universal-apple-darwin.tar.gz"
  sha256 "2cb200375514c0b8baa14abe121f7fd5c79d1a84e03bee539a09d67d9e916499"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.10/bnw-0.11.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2e6cc3dad10e291490bcd4d1495e33b19e87de3481d907aa8963bc7214fa8b8"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.10/bnw-0.11.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bdf5b43ed0cd8855dcbab7420cc4665590ce623fbc09493aea472c43a8cb1280"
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
