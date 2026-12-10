class Ffturbo < Formula
  desc "Fast video re-encoding and cutting engine for Apple Silicon"
  homepage "https://github.com/davidondrej/ffturbo"
  url "https://github.com/davidondrej/ffturbo.git",
      tag:      "v0.2.0",
      revision: "8cb21d08d47eb2dee2cdf2e557cef39c6c123f05"
  license "MIT"
  head "https://github.com/davidondrej/ffturbo.git", branch: "main"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on :macos
  depends_on "x264"

  def install
    system "make",
           "CXX=#{ENV.cxx}",
           "FFMPEG_PREFIX=#{Formula["ffmpeg"].opt_prefix}",
           "X264_PREFIX=#{Formula["x264"].opt_prefix}"
    bin.install "ffturbo"
    pkgshare.install ".agents/skills" => "skills"
  end

  test do
    assert_match "ffturbo #{version}", shell_output("#{bin}/ffturbo --version")
  end
end
