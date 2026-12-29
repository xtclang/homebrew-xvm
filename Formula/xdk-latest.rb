class XdkLatest < Formula
  desc "Ecstasy Development Kit (XDK) - A revolutionary programming language and runtime"
  homepage "https://github.com/xtclang/xvm/"
  url "https://github.com/xtclang/xvm/releases/download/xdk-snapshots/xdk-0.5.2-SNAPSHOT.zip"
  version "0.5.2-SNAPSHOT.20261229230250"
  sha256 "885da6bc6f57b83e51ea8b426f8ad9ec118162f34ada3b1661aa9d2efce7342c"
  license "Apache-2.0"
  depends_on "openjdk@25"
  conflicts_with "xtclang/xvm/xdk", because: "both install the xtc command"
  
  def install
    libexec.install Dir["*"]
    
    # Install the Unix launcher
    (bin/"xtc").write_env_script(libexec/"bin/xtc", JAVA_HOME: Formula["openjdk@25"].opt_prefix)
  end
  
  test do
    # xtc run without a module prints its usage and exits 1
    assert_match "Ecstasy runner", shell_output("#{bin}/xtc run 2>&1", 1)

    # xtc reports the XDK's version: 0.5.0 for a release, 0.5.1+SNAPSHOT for the snapshot 0.5.1-SNAPSHOT.<time>
    assert_match "xdk version #{version.major_minor_patch}", shell_output("#{bin}/xtc --version 2>&1")
  end
end
