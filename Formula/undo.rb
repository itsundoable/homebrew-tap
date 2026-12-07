class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-aarch64-apple-darwin.tar.gz"
      sha256 "f4dff44e6060d7dd4801f3d7a2196b795d8f7df03d4c4265ccd5104fb4432ff8"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-x86_64-apple-darwin.tar.gz"
      sha256 "69e28fe9395f7a2802e15a2cbd8f67bd2b6cad44329929c47a4dc7fecb9f1e59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ab9868f1cbfd8987d1f1fd33aeaca842af73e574b34b2a7a9fb8eb48f228e30"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.1.2/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "99ec9f1f9e1952174ea65128722a5443c880af3b98272332ab164c58305795cd"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
