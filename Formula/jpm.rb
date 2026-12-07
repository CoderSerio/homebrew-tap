class Jpm < Formula
  desc "Manage Java and Spring Boot projects from the terminal"
  homepage "https://github.com/CoderSerio/java-npm"
  url "https://github.com/CoderSerio/java-npm/releases/download/v0.1.0-alpha.4/jpm-0.1.0-alpha.4-homebrew.tar.gz"
  version "0.1.0-alpha.4"
  sha256 "2494a1c2f6022d4e9f206077768f5a9a1e21f5b5046c3eaa46c9ae8082c8425a"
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
