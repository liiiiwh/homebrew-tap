cask "grillforge" do
  version "0.2.13"
  sha256 "72f1d949c748cd91278272d46fb8840a477b0efe9a594e99f2a02c81ba4b910c"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
