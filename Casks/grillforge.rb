cask "grillforge" do
  version "0.2.31"
  sha256 "4cd2cfff6aa0e55b5801d6f85bd89d0123a0bf48fbf24268376151949812634c"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
