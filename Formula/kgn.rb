# frozen_string_literal: true

# Kubernetes node CPU, memory, GPU, and health viewer.
class Kgn < Formula
  desc "Kubernetes node CPU, memory, GPU, and health viewer"
  homepage "https://github.com/jessegoodier/kutils"
  # Kept explicit so the kutils release workflow can update version and checksums.
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgn_0.3.4_darwin_amd64.tar.gz"
      sha256 "c5e7625e90942b1342e5342718096a3d2717654c248da8b174f73143f99d590d" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgn_0.3.4_darwin_arm64.tar.gz"
      sha256 "eefe06d6a7e555a9c3a354faa52e658e86aaaaa621107a12f265f0c8a43e5b0a" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgn_0.3.4_linux_amd64.tar.gz"
      sha256 "4014a2764ae3e3cc55d6c7b9287d66f67b3d89bcac890ed79ac0c402c481edbc" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgn_0.3.4_linux_arm64.tar.gz"
      sha256 "79c59b87dbb8efe0c5a6f36070438a26ac916764b823be11e4e6f7acdc42da0b" # linux_arm64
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
