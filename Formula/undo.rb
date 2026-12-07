class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.1"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-aarch64-apple-darwin.tar.gz"
      sha256 "48f9e340a15aa150da0a36c6462b464ebb4c14b6263d76594541e4984ec8997b"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-x86_64-apple-darwin.tar.gz"
      sha256 "5fc6ea376fa97ea3200ae60d73bdcf711a53da949d65cec25f2b77d9cfaa381e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "faa0755229aa0461bd02de835a34ad43063ff6c2f0b7dcdb4bcc6a3e7e48c48b"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.1/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45c385665315bd2ed5378c1bdee50f80f7ceca99b9df25c523c1e805edb3a950"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
