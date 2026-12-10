# frozen_string_literal: true

# Kubernetes node CPU, memory, GPU, and health viewer.
class Kgn < Formula
  desc "Kubernetes node CPU, memory, GPU, and health viewer"
  homepage "https://github.com/jessegoodier/kutils"
  # Kept explicit so the kutils release workflow can update version and checksums.
  version "0.3.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgn_#{version}_darwin_amd64.tar.gz"
      sha256 "00cb191e05057fb6ad50b5ae385489e8d1a983d377513848ec8cc729abddcb8b" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgn_#{version}_darwin_arm64.tar.gz"
      sha256 "1f546a24422179bf873aa36d9c8a0920b6fdf8a4713256aeec209cf022b17c87" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgn_#{version}_linux_amd64.tar.gz"
      sha256 "5838149b4035130f8e758a535ae8f3fb34c2bbcf2b75134b0b041a9ee0da9ba4" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgn_#{version}_linux_arm64.tar.gz"
      sha256 "b78a82315b5fc45bab68d7fff6e874497209dcf8fe007a0baedd707cfab3de23" # linux_arm64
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
