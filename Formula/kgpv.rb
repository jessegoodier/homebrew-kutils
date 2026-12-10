# frozen_string_literal: true

# List Kubernetes PersistentVolumes with PVCs, pods, zones, and sizes.
class Kgpv < Formula
  desc "List Kubernetes PersistentVolumes with PVCs, pods, zones, and sizes"
  homepage "https://github.com/jessegoodier/kutils"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgpv_#{version}_darwin_amd64.tar.gz"
      sha256 "a7d99a9e1a96b4e9684687dcbe0b907bc2102b8c03b541bb7188f192bb288d59" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgpv_#{version}_darwin_arm64.tar.gz"
      sha256 "71a4c9819bcd7fa0524ba755eb46ba077c8c74eefeb0ce5239dcdfe92538b16f" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgpv_#{version}_linux_amd64.tar.gz"
      sha256 "0918774b5e39a0ee09da0525bbc6f71c53a551e5dd76cdae60219f2e2ac67cce" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgpv_#{version}_linux_arm64.tar.gz"
      sha256 "96ec5af8cdaabd34888a8c2e56c16a619e1c28d22c426a000ad030d2916023a9" # linux_arm64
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
