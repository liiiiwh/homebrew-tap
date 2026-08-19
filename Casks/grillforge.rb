cask "grillforge" do
  version "0.2.23"
  sha256 "6f4ba6782006f8813eea91cec2892ab85a2b2b36a1debd7d2621b43b15b2b2e3"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
