class Jpm < Formula
  desc "Manage Java and Spring Boot projects from the terminal"
  homepage "https://github.com/CoderSerio/java-npm"
  url "https://github.com/CoderSerio/java-npm/releases/download/v0.1.0-alpha.3/jpm-0.1.0-alpha.3-homebrew.tar.gz"
  version "0.1.0-alpha.3"
  sha256 "880656be0efd9daf130a5f0bf29050b133e34a1f5905233c7ad39366c14dabc6"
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
