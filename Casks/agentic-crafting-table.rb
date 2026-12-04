cask "agentic-crafting-table" do
  version "0.29.0"
  sha256 "a8a2234ab5591fc916f2be61a120cb326fa4726835c6e55c7be1a6ac8e678ef1"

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
