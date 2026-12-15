class Qprof < Formula
  desc "TUI query-performance profiler and explorer for MySQL and PostgreSQL"
  homepage "https://qprof.dev"
  version "0.1.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.1/qprof-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "ab3436daddbda4d5fc76eb10ccd1c4e7c7c9dce00360819ef27b916c0667ce0c"
    end

    on_intel do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.1/qprof-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "87e392f9f5e532e490994843e77963b8e2bb072f5d8e3da750cbd18ce82f11c4"
    end
  end

  on_linux do
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.1/qprof-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19bf05a389b9f0338fe0f53167dad285e8cc754798b409cd9c4d702b05e0754f"
    end

    on_intel do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.1/qprof-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "178909e68bd1f3e9d9fad234f8e7ef0b86a3daebf94b959aefb50a984688941a"
    end
  end

  def install
    bin.install "qprof"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qprof --version")
  end
end
