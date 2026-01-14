class Ipatool < Formula
  desc "MODIFIED version of a Command-line tool that allows searching and downloading app packages (known as ipa files) from the iOS App Store. It fixes the 2042 error."
  homepage "https://github.com/gitevedev/ipatool"
  url "https://github.com/gitevedev/ipatool/releases/download/3.0.0-fix-2042/eve-ipatool-3.0.0.tar.gz"
  sha256 "aff50233e59e35bf788b137587c43594812289593e3d08029000486cb6312507"
  license "MIT"

  head "https://github.com/gitevedev/ipatool.git", branch: "reauth"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X github.com/gitevedev/ipatool/v2/cmd.version=#{version}")

    generate_completions_from_executable(bin/"ipatool", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ipatool --version")

    output = shell_output("#{bin}/ipatool auth info 2>&1", 1)
    assert_match "failed to get account", output
  end

end
