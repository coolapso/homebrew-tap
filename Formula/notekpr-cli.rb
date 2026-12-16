# The CLI on Homebrew: `brew install coolapso/tap/notekpr-cli`. Made for each
# release from packaging/homebrew in https://github.com/coolapso/notekpr:
# change it there, not here.
class NotekprCli < Formula
  desc "Command-line client for notekpr, end-to-end encrypted Markdown notes"
  homepage "https://notekpr.md"
  # macOS's, on Apple Silicon only (below); Linux has its own.
  url "https://github.com/coolapso/notekpr/releases/download/v1.4.2/notekpr-cli_darwin_arm64.tar.gz"
  version "1.4.2"
  sha256 "68316376220aadd3f826069ae7effab0b3f3631554479694950afc6d15e26be5"
  license "AGPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    on_intel do
      url "https://github.com/coolapso/notekpr/releases/download/v1.4.2/notekpr-cli_linux_amd64.tar.gz"
      sha256 "8e250844485aecf5adfcd98e91e229fc73e2a45ae1011cdf813584cf9113a787"
    end
    on_arm do
      url "https://github.com/coolapso/notekpr/releases/download/v1.4.2/notekpr-cli_linux_arm64.tar.gz"
      sha256 "aa1baafeeaf995a6db3c8b83d2de9a620811d2dae68ce2ff9aae43b3701fce02"
    end
  end

  def install
    bin.install "notekpr"
    bash_completion.install "completions/notekpr.bash" => "notekpr"
    zsh_completion.install "completions/_notekpr"
    fish_completion.install "completions/notekpr.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notekpr --version")
  end
end
