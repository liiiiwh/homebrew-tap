cask "grillforge" do
  version "0.2.21"
  sha256 "4fb7799d5faa9d6eb8bb2d0d53e485e48409d90bec0809802d1d34fb4fd64c25"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
