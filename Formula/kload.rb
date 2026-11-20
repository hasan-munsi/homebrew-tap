class Kload < Formula
  desc "Pick a Kubernetes cluster from all your kubeconfig files with the arrow keys"
  homepage "https://github.com/hasan-munsi/kload"
  url "https://github.com/hasan-munsi/kload/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"
  head "https://github.com/hasan-munsi/kload.git", branch: "main"

  depends_on "kubernetes-cli"
  uses_from_macos "zsh"

  def install
    pkgshare.install "kload.zsh"
    bin.install "bin/kload"
  end

  def caveats
    <<~EOS
      kload runs inside your shell. Add this line to ~/.zshrc, then open a new terminal:
        source "#{HOMEBREW_PREFIX}/share/kload/kload.zsh"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kload --version")

    (testpath/".kube/dev.yaml").write <<~YAML
      apiVersion: v1
      kind: Config
      current-context: dev
      clusters:
      - name: dev-cluster
        cluster:
          server: https://127.0.0.1:6443
      users:
      - name: tester
        user:
          token: test
      contexts:
      - name: dev
        context:
          cluster: dev-cluster
          user: tester
    YAML
    output = shell_output("zsh -c 'KLOAD_DIR=#{testpath}/.kube; source #{pkgshare}/kload.zsh; kload -l'")
    assert_match "dev.yaml", output
    assert_match "dev-cluster", output
  end
end
