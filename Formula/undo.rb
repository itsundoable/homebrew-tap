class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-aarch64-apple-darwin.tar.gz"
      sha256 "3ddb70b451ebc1739fad4b83889a67e8e12a2f2e9189605d22deded487c5f9a6"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-x86_64-apple-darwin.tar.gz"
      sha256 "8f88215458e075c6e38aac4a4314e3b7341f7784e47b5bfd820b3a0a986ec7e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2e89d22216fd9733eacecdd5600532bfa8686ddd5fcbf987c5ede83d9268a35"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5a09c760d67dae69f46eb3f8435792d0d98f3cb2af05cbe5484fca06e6c47392"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
