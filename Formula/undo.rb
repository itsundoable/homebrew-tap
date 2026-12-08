class Undo < Formula
  desc "Savepoints and undo for your whole app: code, database and env files"
  homepage "https://undoable.pages.dev"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.2.0/undo-aarch64-apple-darwin.tar.gz"
      sha256 "7867b4578c039b9c782aac305fd2b2e0ee299db6abf6ad889f8cab0300a5284e"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.2.0/undo-x86_64-apple-darwin.tar.gz"
      sha256 "108e717518a7c75066efd56da60450ea430ea93c6238a85cd1234270bcaa1425"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.2.0/undo-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26d6200a7d01c7cd408c0cdc0ed052bc5d7434fef0ab711cf38bfbc80f7d205d"
    end
    on_intel do
      url "https://github.com/itsundoable/undo-cli/releases/download/v0.2.0/undo-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eef1d5fb29311cbf2552d84d4570dfae4ecf31fcaf0da025c7904f797dc68609"
    end
  end

  def install
    bin.install "undo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/undo --version")
  end
end
