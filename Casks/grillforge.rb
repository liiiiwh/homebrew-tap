cask "grillforge" do
  version "0.2.16"
  sha256 "b6fbe63af80a64b1edce1eccfb8f6280cfe4ca7e436e7c6ccc4615f8a311d8f8"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
