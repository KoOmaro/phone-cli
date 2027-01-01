class PhoneCli < Formula
  desc "Unified zero-LLM-key CLI and MCP server for iPhone and Android"
  homepage "https://github.com/lusor-ai/phone-cli"
  version "0.7.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lusor-ai/phone-cli/releases/download/v#{version}/phone-cli-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "39e19e5e8d54aead929c18f72618d0ba44f02a2b641154b1c77e71fb407b1b6e"
    else
      url "https://github.com/lusor-ai/phone-cli/releases/download/v#{version}/phone-cli-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e6eb93b5f0a4100921563b7a74586b5c2267f2196a28e4c469a57b99564502a6"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/lusor-ai/phone-cli/releases/download/v#{version}/phone-cli-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4630f0c0940a48583db5d000ae26c9b333824a7f2266f2bd938cc9e2abe4d69a"
  end

  def install
    bin.install "phone"
    bin.install_symlink "phone" => "phone-cli"
    (bin/"android-engine").install "android-engine/classes.dex" if File.file?("android-engine/classes.dex")
  end

  test do
    assert_match "phone-cli #{version}", shell_output("#{bin}/phone --version")
  end
end
