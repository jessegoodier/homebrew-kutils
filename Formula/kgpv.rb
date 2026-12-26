# frozen_string_literal: true

# List Kubernetes PersistentVolumes with PVCs, pods, zones, and sizes.
class Kgpv < Formula
  desc "List Kubernetes PersistentVolumes with PVCs, pods, zones, and sizes"
  homepage "https://github.com/jessegoodier/kutils"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgpv_0.3.4_darwin_amd64.tar.gz"
      sha256 "251b356a0ebfc68131cfebb62104602272b96784e7c2d716c5ea4412a08f4b59" # darwin_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgpv_0.3.4_darwin_arm64.tar.gz"
      sha256 "c7f2a647b69afec69613c676413511cd90ed8ff8ab3df2e086562a089e7c3cff" # darwin_arm64
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgpv_0.3.4_linux_amd64.tar.gz"
      sha256 "169640056f1b1a240c782f4a38d1a4328ae31ab5d6e1d232eb9c0b5be18f997c" # linux_amd64
    end
    on_arm do
      url "https://github.com/jessegoodier/kutils/releases/download/v0.3.4/kgpv_0.3.4_linux_arm64.tar.gz"
      sha256 "00f9c632ea0ff5f227af7d4a2f652b4bc816d13ad883472f25e72b94184c8fcf" # linux_arm64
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
