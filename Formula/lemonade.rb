class Lemonade < Formula
  desc "Remote utility tool (copy, paste, open browser) over TCP"
  homepage "https://github.com/lemonade-command/lemonade"
  url "https://github.com/lemonade-command/lemonade/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "d1161db5e2273f9529369f7f2c14a870fe68fa8763737df38f80f92295c3c667"
  license "MIT"
  head "https://github.com/lemonade-command/lemonade.git", branch: "master"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/lemonade-command/lemonade/lemon.Version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags: ldflags)
  end

  service do
    run [opt_bin/"lemonade", "server"]
    keep_alive true
    log_path var/"log/lemonade.log"
    error_log_path var/"log/lemonade.log"
  end

  test do
    assert_match "Usage: lemonade", shell_output("#{bin}/lemonade --help 2>&1", 2)
    assert_match version.to_s, shell_output("#{bin}/lemonade --help 2>&1", 2)
  end
end
