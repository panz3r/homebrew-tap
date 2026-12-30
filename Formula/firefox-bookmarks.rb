class FirefoxBookmarks < Formula
  desc "Convert Firefox bookmark backup files directly to HTML format"
  homepage "https://github.com/panz3r/firefox-bookmarks"
  url "https://github.com/panz3r/firefox-bookmarks/archive/refs/tags/v1.0.8.tar.gz"
  sha256 "d93313c90b9cb08e04af9303f1b42e1ce15ae76ed2c9f1bb2521836ab4f7c612"
  license "MIT"
  head "https://github.com/panz3r/firefox-bookmarks.git", branch: "main"

  depends_on "go" => :build

  deny_network_access! [:postinstall]

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    if OS.mac?
      <<~MAC
        This binary is unsigned. You may need to authorize it in
        System Settings > Privacy & Security, or run:
          xattr -d com.apple.quarantine #{bin}/firefox-bookmarks
      MAC
    end
  end

  test do
    assert_match "firefox-bookmarks [-o OUTPUT_FILE] input_file", shell_output("#{bin}/firefox-bookmarks -help")
  end
end
