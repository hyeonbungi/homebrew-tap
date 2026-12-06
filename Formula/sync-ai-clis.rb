class SyncAiClis < Formula
  desc "Detect, install, and keep up to date multiple AI coding CLIs (Claude Code, Codex, Gemini, Kiro, Antigravity) with one command"
  homepage "https://github.com/hyeonbungi/sync-ai-clis"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hyeonbungi/sync-ai-clis/releases/download/v0.5.0/sync-ai-clis-aarch64-apple-darwin.tar.gz"
      sha256 "eefb528e7eb1bf355c2cb7f3a861d5b5c0665969e884504dc05fdea1c1d362da"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyeonbungi/sync-ai-clis/releases/download/v0.5.0/sync-ai-clis-x86_64-apple-darwin.tar.gz"
      sha256 "7a8eced462f680773595c3bfccdf076d6d77f5e5883d0c67d0fd24868f4e63dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hyeonbungi/sync-ai-clis/releases/download/v0.5.0/sync-ai-clis-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f80ff865c46c285a26ef5d6e36c46d6ea5d3abd29bc9e333aa23cd4435681cd3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hyeonbungi/sync-ai-clis/releases/download/v0.5.0/sync-ai-clis-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2b8bd0804c0763b1bd32afd80240b7d67e445ebe24e183cf8a0e1875b0c86e5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "sync-ai-clis"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sync-ai-clis"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sync-ai-clis"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sync-ai-clis"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
