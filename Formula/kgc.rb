# frozen_string_literal: true

# Kubectl get pods with color-coded status and last restart reason.
class Kgc < Formula
  desc "Kubectl get pods with color-coded status and last restart reason"
  homepage "https://github.com/jessegoodier/kutils"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgc_0.3.4_darwin_amd64.tar.gz"
      sha256 "675db8680bb65b7c2687d79b7bf64f74b31bd0463445db055083b5cd056560fa" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgc_0.3.4_darwin_arm64.tar.gz"
      sha256 "6967e645acb55c142779344a05d8bb53fcec7437e8e1cebdaac80ead5d4f0f5f" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgc_0.3.4_linux_amd64.tar.gz"
      sha256 "be2c6d0662bb1ce466d8414b0a83956d3be75fbf4a53b83cead9943a4e40ff43" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgc_0.3.4_linux_arm64.tar.gz"
      sha256 "253473a59e29061caba128087476a909a0ff78d0515134e59a5829301308f73e" # linux_arm64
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
