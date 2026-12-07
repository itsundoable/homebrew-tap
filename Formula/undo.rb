class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.3"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.3/undo-aarch64-apple-darwin.tar.gz"
      sha256 "1cd54f00157e68ada2f3a79eb76bcf470f9f16e1f23d5e123924309504e2227a"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.3/undo-x86_64-apple-darwin.tar.gz"
      sha256 "0e79ce82420d43ce07f67870d8a9111eefc289950571cb2d1c5442ed48f90b05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.3/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "45abb4d31886143187029d70941bcea0e84fddc66b071a349301ac16e92460c8"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.3/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "749a2ea47154fd7579675ff344b6929d1f548864eaedd6ea1084cd145acb643a"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
