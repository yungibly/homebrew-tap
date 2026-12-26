class Feather < Formula
  desc "Drive headless Chromium for screenshots, scripts and tests"
  homepage "https://github.com/yungibly/feather"
  url "https://github.com/yungibly/feather/releases/download/v0.5.0/feather-cdp-0.5.0.tgz"
  version "0.5.0"
  sha256 "2093f767d65a0cb7adf5be767d530666ede3336e28ffa60349e7ca24179e23ca"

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
