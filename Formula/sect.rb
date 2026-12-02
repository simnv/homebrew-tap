class Sect < Formula
  desc "Cisco-style `section` filter for text, JSON, YAML, TOML and XML"
  homepage "https://github.com/simnv/sect"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/simnv/sect/releases/download/v0.2.0/sect-cli-aarch64-apple-darwin.tar.xz"
      sha256 "0b8aabee3821c2524d6c1f9b40382e1d97e0727a2bd30da280ff9451338a1f49"
    end
    if Hardware::CPU.intel?
      url "https://github.com/simnv/sect/releases/download/v0.2.0/sect-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ee0e5f69b4a844610de2eaa221d319841a44d552389f1b70a0fce853f109d00d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/simnv/sect/releases/download/v0.2.0/sect-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "dcf42376880ba6a507e224a580ebf6c2c9b92ac2397f70672ee4b5aa03871c4f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/simnv/sect/releases/download/v0.2.0/sect-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "5405475c63eb4ff668d01b0311ac2c70016e6aed36cc262fd2191b263c42bf2a"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "sect", "section"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sect", "section"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sect", "section"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sect", "section"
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
