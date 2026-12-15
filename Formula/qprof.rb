class Qprof < Formula
  desc "TUI query-performance profiler and explorer for MySQL and PostgreSQL"
  homepage "https://qprof.dev"
  version "0.1.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.0/qprof-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "523b74b3be092fc98e98a4e5ea3a1c7a5606dcdee4d54adc23499718abb17ced"
    end

    on_intel do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.0/qprof-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "30ae814c37c3986535e522345dc61d25703e0aec7e9580e1e51bbd18d66cb219"
    end
  end

  on_linux do
    depends_on "openssl@3"

    on_arm do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.0/qprof-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ac17ee3bad7520c2534378a01627550790e420af8e74239bd53a1ebd36677fc"
    end

    on_intel do
      url "https://github.com/jbmittet/qprof/releases/download/v0.1.0/qprof-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0330c98d83a7f79c24cf2f7c204f9c716e485a9f3d243feba358e509ae9234bb"
    end
  end

  def install
    bin.install "qprof"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qprof --version")
  end
end
