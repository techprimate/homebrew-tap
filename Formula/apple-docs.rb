class AppleDocs < Formula
  desc "CLI to explore Apple Developer Documentation"
  homepage "https://github.com/techprimate/apple-docs-cli"
  version "0.1.1"
  license "FSL-1.1-MIT"
  revision 1 if version.to_s == "0.0.4"
  revision 2 if version.to_s == "0.0.5"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://packages.techprimate.com/apple-docs/bin/v0.1.1/apple-docs-darwin-arm64"
      sha256 "53611f472e70bf009dffc5b6256a25c6c02770214e107a25ad643ce21d97c7b0"
    end
    on_intel do
      url "https://packages.techprimate.com/apple-docs/bin/v0.1.1/apple-docs-darwin-amd64"
      sha256 "d873dce07940335d238d70d526b4f15995b96a6b649440637ae89b2d7feef7fc"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.techprimate.com/apple-docs/bin/v0.1.1/apple-docs-linux-arm64"
      sha256 "651a51f3fff986ca9fa26e959ca8462df6e8587a9778b2f11cc2398fb58fc4a6"
    end
    on_intel do
      url "https://packages.techprimate.com/apple-docs/bin/v0.1.1/apple-docs-linux-amd64"
      sha256 "fde83cd2f7efac8d9f4780931c9818359dd0413808859ec6e803ce6cd343acbf"
    end
  end

  def install
    ENV["TELEMETRY_DISABLED"] = "true"
    binary = Dir["apple-docs-*"].first
    bin.install binary => "apple-docs"
    (bin / "apple-docs").chmod 0755
    generate_completions_from_executable(bin / "apple-docs", "--generate-completion-script")
  end

  test do
    ENV["TELEMETRY_DISABLED"] = "true"
    assert_match version.to_s, shell_output("#{bin}/apple-docs --version")
    assert_match "apple-docs\t", shell_output("#{bin}/apple-docs agent skills list")
    assert_match "name: apple-docs", shell_output("#{bin}/apple-docs agent skills get apple-docs")
    assert_path_exists bash_completion / "apple-docs"
    assert_path_exists zsh_completion / "_apple-docs"
    assert_path_exists fish_completion / "apple-docs.fish"
  end
end
