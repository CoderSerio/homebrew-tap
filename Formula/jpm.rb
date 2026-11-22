class Jpm < Formula
  desc "Manage Java and Spring Boot projects from the terminal"
  homepage "https://github.com/CoderSerio/java-npm"
  url "https://github.com/CoderSerio/java-npm/releases/download/v0.1.0-alpha.0/jpm-0.1.0-alpha.0-homebrew.tar.gz"
  version "0.1.0-alpha.0"
  sha256 "1ccacebea47d8a80221c32ef8ed8a2d40abdddefb749ed1c6dcc6c1d9fac5606"
  license "MIT"

  depends_on "node@22"

  def install
    libexec.install Dir["*"]
    (bin/"jpm").write_env_script libexec/"bin/jpm.js", PATH: "#{Formula["node@22"].opt_bin}:$PATH"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/jpm --version").strip
    assert_match "jpm create", shell_output("#{bin}/jpm --help")
  end
end
