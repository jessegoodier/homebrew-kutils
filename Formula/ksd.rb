# frozen_string_literal: true

# Decode Kubernetes Secrets: kubectl get secret -oyaml with decoded values.
class Ksd < Formula
  desc "Decode Kubernetes Secrets: kubectl get secret -oyaml with decoded values"
  homepage "https://github.com/jessegoodier/kutils"
  # version and sha256 values are placeholders until the first kutils release that
  # ships ksd; the kutils release workflow rewrites them automatically.
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/ksd_0.3.5_darwin_amd64.tar.gz"
      sha256 "4aa3bf0062a6869d0d0363865854656f3dc5a325e8c2880379815e0092e3d5d7" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/ksd_0.3.5_darwin_arm64.tar.gz"
      sha256 "a6f46f8c3acadd35574d4c96c59573d5347dacc7b4b746ab2fb60c12b3a37c5b" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/ksd_0.3.5_linux_amd64.tar.gz"
      sha256 "74e156a9d00401be96b40ae06134c82301f7f042c14359448b010c97a9ac0386" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.5/ksd_0.3.5_linux_arm64.tar.gz"
      sha256 "ee3ee848e6c5fa0502ffbe65d89b3edccf6c2b72d813e827d9e345b0aa7fac07" # linux_arm64
    end
  end

  def install
    bin.install "ksd"
    generate_completions_from_executable(bin/"ksd", "--completions", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ksd --version")
  end
end
