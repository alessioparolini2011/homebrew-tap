class Pxray < Formula
  desc "A lightweight CLI tool to scan your code projects!"
  homepage "https://github.com/alessioparolini2011/pxray"
  version "0.8.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.7/pxray-aarch64-apple-darwin.tar.xz"
      sha256 "ad0817dd6db17b0db46b132d11444145da9857b863142574345bb2a0eb89b236"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.7/pxray-x86_64-apple-darwin.tar.xz"
      sha256 "c0582447ad5d6c3d467f0fc713633a4a768b595813b35f660f32ea367407dc33"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.7/pxray-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e78fdd9be2df8ee25d2187393598d65afed711bea734d75b23e4c53580b66214"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.8.7/pxray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2b2b6bfa1db8e922fc1ba5d4c0be00e36860e0b717dd901da5911289b1f8e2ba"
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
