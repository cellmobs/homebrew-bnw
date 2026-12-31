class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.22/bnw-0.11.22-universal-apple-darwin.tar.gz"
  sha256 "04a96b7430845247a317a52adc25fbfecb1ee427a7cd477eb0a8ac9ac90a6d71"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.22/bnw-0.11.22-x86_64-unknown-linux-musl.tar.gz"
      sha256 "74d8a88274bb0548685e50b11d81ef57512ab2549b337273fdf284033497b7c8"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.22/bnw-0.11.22-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c6e9d60ca15c88fa41ef3eebd315e4f342b4155c0b1c5b786d3cfdebf2c0f55"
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
