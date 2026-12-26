class Feather < Formula
  desc "Drive headless Chromium for screenshots, scripts and tests"
  homepage "https://github.com/yungibly/feather"
  url "https://github.com/yungibly/feather/releases/download/v0.3.0/feather-cdp-0.3.0.tgz"
  version "0.3.0"
  sha256 "022d27a733f2c017472f45b8f5f1a05c7c5eb299e3a30f893335b27358257a8d"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    cli = libexec/"bin/feather.js"
    inreplace cli, "#!/usr/bin/env node", "#!#{Formula["node"].opt_bin}/node"
    cli.chmod 0755
    bin.install_symlink cli => "feather"
  end

  def caveats
    <<~EOS
      Local captures use installed Chrome or Chromium by default.
      Add --shell to use Chrome Headless Shell, including Playwright's cached copy.
      If discovery fails, set FEATHER_CHROMIUM or FEATHER_CHROMIUM_SHELL to the executable.
      Run feather guide for usage examples.
    EOS
  end

  test do
    assert_equal "feather #{version}\n", shell_output("#{bin}/feather --version")
    assert_match "feather batch", shell_output("#{bin}/feather guide")
  end
end
