class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.0.6"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.6/undo-aarch64-apple-darwin.tar.gz"
      sha256 "73b966f3054bfaaa25cab782a3c30ac859ab8785775f7c8f78a0c5ebf3112f7e"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.6/undo-x86_64-apple-darwin.tar.gz"
      sha256 "477a1e5bce7784e9aa333bf9339b422c93073b9244f11d09b253e22056b34a10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.6/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba55bc51b48429d115b1d83aa4c1852dbb1f6f24807a1b21ccfb6a9aee51d521"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.0.6/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a59088b3870688ff40de42ba9387e6b01b1d38ffb9619535ca8edd0e20524b43"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
