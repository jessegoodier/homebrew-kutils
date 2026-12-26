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
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/ksd_0.3.4_darwin_amd64.tar.gz"
      sha256 "9d2fe6c42f6bf0d5d38b56c479a72c4425cb94c6efccf206e3224ae5640a9edd" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/ksd_0.3.4_darwin_arm64.tar.gz"
      sha256 "feffed7f2f9b6a832b35f9d30afc44c83d33eda1c01d2c8ba851fe3f8ff3d5e6" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/ksd_0.3.4_linux_amd64.tar.gz"
      sha256 "99fc8e9c002fb96178cae339c190f36b65c391c531ea393922be4f80141586c6" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/ksd_0.3.4_linux_arm64.tar.gz"
      sha256 "a0c84027c33f1597c1ac5543bb76032fc3d449a4a8ccc1fca12dedbae6004d8c" # linux_arm64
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
