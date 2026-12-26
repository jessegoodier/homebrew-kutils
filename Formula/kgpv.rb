# frozen_string_literal: true

# List Kubernetes PersistentVolumes with PVCs, pods, zones, and sizes.
class Kgpv < Formula
  desc "List Kubernetes PersistentVolumes with PVCs, pods, zones, and sizes"
  homepage "https://github.com/jessegoodier/kutils"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgpv_0.3.5_darwin_amd64.tar.gz"
      sha256 "9e2a4e04bf42e32192b7c08e7f35ee544cf1830b2b5eefbda34a7ac816948f10" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgpv_0.3.5_darwin_arm64.tar.gz"
      sha256 "9d82d17e573025a32fd9a73dee1bc0713d54b198e111c07619f225f631d2ad30" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgpv_0.3.5_linux_amd64.tar.gz"
      sha256 "7b5e5c2af9c96f971f1e7e6bacd2bbf8dfd8f1b287ec8af627cc4223f73aeac1" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgpv_0.3.5_linux_arm64.tar.gz"
      sha256 "f3585c5f31381814ac3c7ea35dd8785b8a74210322c692f5eb05fb5066d1d7b1" # linux_arm64
    end
  end

  def install
    bin.install "kgpv"
    generate_completions_from_executable(bin/"kgpv", "--completions", shells: [:bash, :zsh])
  end

  def caveats
    <<~EOS
      If you use oh-my-zsh, the kubectl plugin may define a conflicting alias.
      To check: alias | grep kgpv

      To unalias for your current session:
        unalias kgpv

      To make it permanent, add this to your ~/.zshrc:
        echo "unalias kgpv" >> ~/.zshrc
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kgpv --version")
  end
end
