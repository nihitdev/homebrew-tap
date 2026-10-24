class Yoo < Formula
  desc "Local CLI for project, Git, and development environment information"
  homepage "https://github.com/nihitdev/yo-cli"
  version "1.1.3"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/nihitdev/yo-cli/releases/download/v1.1.3/yoo-v1.1.3-macos-aarch64.tar.gz"
      sha256 "eb2fb86a2b13c84e7109d2a37a9956be7bbf8b035a490260e41cf97c98148df6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nihitdev/yo-cli/releases/download/v1.1.3/yoo-v1.1.3-linux-x86_64.tar.gz"
      sha256 "0b950a31c71086a76f5520a2f44bfec49a9f2226b0e86dbab579b7b1ec92f1f9"
    end
  end

  def install
    bin.install "yoo"
    generate_completions_from_executable(bin/"yoo", "completions", shells: [:bash, :zsh, :fish], shell_parameter_format: :arg)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yoo --version")
  end
end
