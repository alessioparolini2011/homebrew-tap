class Pxray < Formula
  desc "A lightweight CLI tool to scan your code projects!"
  homepage "https://github.com/alessioparolini2011/pxray"
  version "0.8.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.8/pxray-aarch64-apple-darwin.tar.xz"
      sha256 "fd4c210cec7f167cfb8597c48be26f076458cf252b6da8efd263c065dbfd1f48"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.8/pxray-x86_64-apple-darwin.tar.xz"
      sha256 "e704d5fcfb149465195287a92ddf8b75553c13cc2966dc77e1603d7b35cddf3a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.8/pxray-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "de4be086e414c1c23a271cc45c319af3adf94fbd3432b5f8579dcce11f473cec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.8/pxray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b6af08605132b6036f01e4760dd38d2b4b22413dd6a44349698fb0698a063bc5"
    end
  end
  license "Apache-2.0"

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
      bin.install "pxray"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pxray"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pxray"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pxray"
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
