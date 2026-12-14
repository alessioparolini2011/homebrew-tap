class Pxray < Formula
  desc "A lightweight CLI tool to scan your code projects!"
  homepage "https://github.com/alessioparolini2011/pxray"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.6.1/pxray-aarch64-apple-darwin.tar.xz"
      sha256 "08821cd920e1d6cfa228dbab2253abef9932a633ab2cd31adda66f12eef2f730"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.6.1/pxray-x86_64-apple-darwin.tar.xz"
      sha256 "8f653bba5732966d5b7e42ece52ce3c15bff782c53b3f8f1487d7ce6bfa0825e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.6.1/pxray-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a72565479cc74ab3e833f41cb61fe615c6781e86c5b1b8470c307641310ec27f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alessioparolini2011/pxray/releases/download/v0.6.1/pxray-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "99e4b899032d7171c5394a9145cdba2956f722060970a6251d749496f2a4b5df"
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
