cask "agentic-crafting-table" do
  version "0.28.0"
  sha256 "3dc2fd027b00a220c45783ed9e75f42ddda567ec041f0406ffd718630b21ac04"

  url "https://github.com/pelzerim/agentic-crafting-table/releases/download/v#{version}/agentic-crafting-table-v#{version}-mac-arm64.zip"
  name "Agentic Crafting Table"
  desc "Spatial workspace for coding agents and their projects"
  homepage "https://github.com/pelzerim/agentic-crafting-table"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Agentic Crafting Table.app"

  # The build is ad-hoc signed, not notarized: without this macOS refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Agentic Crafting Table.app"]
  end

  caveats <<~EOS
    Quit the app before `brew upgrade --cask agentic-crafting-table`.
    Uninstalling keeps your workspace data.
  EOS
end
