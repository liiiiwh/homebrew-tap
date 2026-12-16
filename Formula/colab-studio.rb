class ColabStudio < Formula
  desc "Local multi-GPU AI studio powered by Google Colab and Google Drive"
  homepage "https://github.com/liiiiwh/colab-studio"
  url "https://github.com/liiiiwh/colab-studio/archive/refs/tags/v0.1.10.tar.gz"
  sha256 "06a6dd7223c5abb5a777fbda7dc0e541b9693baab9ab3288a086aaaceea43664"
  license "MIT"
  head "https://github.com/liiiiwh/colab-studio.git", branch: "main"

  depends_on :macos
  depends_on "node"
  depends_on "python@3.13"

  def install
    libexec.install %w[
      app.py
      cli.py
      colab_backend.py
      drive_state.py
      hub.py
      jobs.py
      kernel_step.py
      notebooks.py
      pi_agent.py
      pi-runtime
      requirements.txt
      runners.py
      start.py
      web
    ]

    python = formula_opt_bin("python@3.13")/"python3.13"
    system python, "-m", "venv", libexec/"venv"
    system libexec/"venv/bin/pip", "install", "--no-cache-dir", "-r", libexec/"requirements.txt"

    node_bin = formula_opt_bin("node")
    ENV.prepend_path "PATH", node_bin
    system node_bin/"npm", "--prefix", libexec/"pi-runtime",
           "ci", "--omit=dev", "--no-audit", "--no-fund"

    (bin/"mycolab").write <<~SHELL
      #!/bin/bash
      set -euo pipefail
      export COLAB_STUDIO_HOME="${COLAB_STUDIO_HOME:-$HOME/.colab-studio}"
      export PATH="#{node_bin}:#{HOMEBREW_PREFIX}/bin:/usr/local/bin:$PATH"
      exec "#{opt_libexec}/venv/bin/python" "#{opt_libexec}/cli.py" "$@"
    SHELL
    chmod 0755, bin/"mycolab"
    bin.install_symlink "mycolab" => "colab-studio"
  end

  def caveats
    <<~EOS
      Quick start:
        mycolab start      # Start Colab Studio and open the Web UI
        mycolab status     # Check service status, jobs, and active GPUs
        mycolab restart    # Restart the background service
        mycolab stop       # Stop the background service
        mycolab logs -f    # Follow service logs

      User data and keys are stored in ~/.colab-studio (override with COLAB_STUDIO_HOME).
    EOS
  end

  test do
    assert_match "colab-studio #{version}", shell_output("#{bin}/mycolab --version")
    assert_match "usage: mycolab", shell_output("#{bin}/mycolab --help")
  end
end
