# frozen_string_literal: true

# Kubernetes node CPU, memory, GPU, and health viewer.
class Kgn < Formula
  desc "Kubernetes node CPU, memory, GPU, and health viewer"
  homepage "https://github.com/jessegoodier/kutils"
  # Kept explicit so the kutils release workflow can update version and checksums.
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgn_0.3.5_darwin_amd64.tar.gz"
      sha256 "d48a6c0ee0b6e1e9622a4f9f2f9ffa46899cf942cb7949999783f02b70ac8259" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgn_0.3.5_darwin_arm64.tar.gz"
      sha256 "f2465e455c7cccc0d6fa7b190ba3055b7e45c2ee2f6c2bad68d79223a89e8f0d" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgn_0.3.5_linux_amd64.tar.gz"
      sha256 "5a10238b0aa7f218714e636bae1acbeec897e634a133bb37ff9a853d6ee0f14e" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgn_0.3.5_linux_arm64.tar.gz"
      sha256 "c6a7b1609160135dbc445100aa7694ac37c04fbeb97703b587db3e1e01753c6b" # linux_arm64
    end
  end

  def install
    bin.install "kgn"
    generate_completions_from_executable(bin/"kgn", "--completions", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kgn --version")
  end
end
