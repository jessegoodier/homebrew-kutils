# frozen_string_literal: true

# Kubectl get pods with color-coded status and last restart reason.
class Kgc < Formula
  desc "Kubectl get pods with color-coded status and last restart reason"
  homepage "https://github.com/jessegoodier/kutils"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgc_0.3.5_darwin_amd64.tar.gz"
      sha256 "956ec961012b78af5eadb78d1303ffc256ce68f812928cd8c8ba190813d8afa0" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgc_0.3.5_darwin_arm64.tar.gz"
      sha256 "772bf3b3b5dc3ae83266eb6100da176a3a4d9b37fdcae1b56d0c27f2d018fe9a" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgc_0.3.5_linux_amd64.tar.gz"
      sha256 "669733af4106f85a3b94426b89aa8b5a97e2c556683fc431f297ce5daf132afe" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/kgc_0.3.5_linux_arm64.tar.gz"
      sha256 "2d1a57a37880279a2c31ba5645c8b7e3e27c4b82d64805b676cdb001795e226b" # linux_arm64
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
