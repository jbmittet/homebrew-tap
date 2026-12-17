class AtsInspector < Formula
  desc "Shows what an Applicant Tracking System sees in a PDF resume"
  homepage "https://github.com/jbmittet/ats_report"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-inspector-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "202cad5b2c61365f38d5c22deffa542f7efdc452137d95dbbfe218676b2297d2"
    end

    on_intel do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-inspector-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "79ec7380178e1f70afcc1559a65e491dac995dcd461011a6b72561f76076dbc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-inspector-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f328f5cba4bb1d8732466a5e63f582941499f8a85b0bd82a088c3f60363c760"
    end

    on_intel do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-inspector-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d877c11063be2a09eb38f758edef03dc7552f4dcd7d4f19dc6975c67750ac91"
    end
  end

  def install
    bin.install "ats-inspector"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ats-inspector --version")
  end
end
