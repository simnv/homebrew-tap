class Sect < Formula
  desc "Cisco-style `section` filter for text, JSON, YAML, TOML and XML"
  homepage "https://github.com/simnv/sect"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/simnv/sect/releases/download/v0.2.1/sect-cli-aarch64-apple-darwin.tar.xz"
      sha256 "dcb64cbc19fb616dde70940daa95242e45ff10c9cfc72f9949b021900b354a54"
    end
    if Hardware::CPU.intel?
      url "https://github.com/simnv/sect/releases/download/v0.2.1/sect-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a73b39660180fba715d93ebfc50f22ef0d21bcf06183999f9a857407c6eec70f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/simnv/sect/releases/download/v0.2.1/sect-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2c74b9be0a81d0184c0c72249ebf9311a2aae5fb4a30dba45b95ed5084ada312"
    end
    if Hardware::CPU.intel?
      url "https://github.com/simnv/sect/releases/download/v0.2.1/sect-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "db473d7aaca53bada9842d977dcac478f691759b34e97f295e09e2910becba1a"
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
