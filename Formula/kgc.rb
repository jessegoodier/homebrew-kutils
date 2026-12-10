# frozen_string_literal: true

# Kubectl get pods with color-coded status and last restart reason.
class Kgc < Formula
  desc "Kubectl get pods with color-coded status and last restart reason"
  homepage "https://github.com/jessegoodier/kutils"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgc_#{version}_darwin_amd64.tar.gz"
      sha256 "02d9c3792ef462d62355e8b0c773187d5233bff209efc4e37bf1ef8aaee1727d" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgc_#{version}_darwin_arm64.tar.gz"
      sha256 "fb2d6add7e7396dc51bb2d9f5d65b3e1d8c5672ddb12c72a6fea09739b6c7a1e" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgc_#{version}_linux_amd64.tar.gz"
      sha256 "e7159426c410e0c474e0e605981cea5776d2947abc08a94cf475202c39da3d9c" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v#{version}/kgc_#{version}_linux_arm64.tar.gz"
      sha256 "a01451391a24d5d5f7a96594f20279de3dde7d1c350ef6878b6675901053056f" # linux_arm64
    end
  end

  def install
    bin.install "kgc"
    generate_completions_from_executable(bin/"kgc", "--completions", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kgc --version")
  end
end
