class Krach < Formula
  desc "Live coding audio system — Python synths, composable patterns, instant feedback"
  homepage "https://krach.io"
  version "0.1.1"
  license "GPL-2.0-or-later"

  if Hardware::CPU.arm?
    url "https://files.pythonhosted.org/packages/6b/16/2cd26ebcaf30bf7ce7a7a93c32b7595519ba3935c675e741090dc52a678c/krach-0.1.1-py3-none-macosx_14_0_arm64.whl"
    sha256 "d5234747dc2658249ac217c79fdf9acb07bc0733a60ce2281f50ca322dd7d2c7"
  else
    url "https://files.pythonhosted.org/packages/20/c8/969cc93ab8db5c6ecc3abc25f99a6409737c27523691feec14964966ac02/krach-0.1.1-py3-none-manylinux_2_35_x86_64.whl"
    sha256 "2e32101533dc4db00350dd9b48611fa21ea5c36370dfb47b925e757f4a97607d"
  end

  depends_on "python@3.13"

  def install
    # Install the wheel into a virtualenv
    venv = libexec/"venv"
    system Formula["python@3.13"].opt_bin/"python3.13", "-m", "venv", venv
    system venv/"bin/pip", "install", cached_download, "--no-deps"
    system venv/"bin/pip", "install", "ipython>=8"

    # Link the krach entry point
    (bin/"krach").write_env_script venv/"bin/krach",
      DYLD_LIBRARY_PATH: venv/"lib/python3.13/site-packages/krach/_lib"
  end

  test do
    assert_match "krach", shell_output("#{bin}/krach --version")
  end
end
