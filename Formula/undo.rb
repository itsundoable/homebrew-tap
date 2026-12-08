class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.5"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.5/undo-aarch64-apple-darwin.tar.gz"
      sha256 "42661327bf1f91f6caf6e2897dbfa0f2d46f109ec31fcedc004c174b471043d9"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.5/undo-x86_64-apple-darwin.tar.gz"
      sha256 "3b772dd37f0668d6b6c75a326c4dc924670a19df912a1a28bdbc990f0b256ec6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.5/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bec40bb519847b215bf80d2f7c8ed0942e4e7d1aaf9c844436d75587488a1829"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.5/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "01379604d292ee887c0da20c19c72b2e62280ca10e172eda2e88145a08219fdd"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
