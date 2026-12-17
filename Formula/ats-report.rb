class AtsReport < Formula
  desc "Shows what an Applicant Tracking System sees in a PDF resume"
  homepage "https://github.com/jbmittet/ats_report"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-report-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "781e8540b9c34114044a5eba6c113ee461fef121ae6dd517f5393bc4d9807d40"
    end

    on_intel do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-report-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "e0b450961e38f29452659879dc74199ab45b48e227bc85a1a4c2ae71797eeafb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-report-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3313273f19aa2ae252bccfb21a427721d870a9422658a562bb4cfba1c06daeca"
    end

    on_intel do
      url "https://github.com/jbmittet/ats_report/releases/download/v0.1.0/ats-report-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac21ed91bcce0c21dc1d2d0f072f5a0faa553775e1f07f94f3e7f060c831e0cb"
    end
  end

  def install
    bin.install "ats-report"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ats-report --version")
  end
end
