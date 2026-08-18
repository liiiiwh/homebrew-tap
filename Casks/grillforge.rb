cask "grillforge" do
  version "0.2.17"
  sha256 "3da917ef4b452d0cea83d57acf7df9ea98ced02eda4b9e729cfc14bc975a9d56"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
