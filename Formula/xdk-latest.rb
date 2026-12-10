class XdkLatest < Formula
  desc "Ecstasy Development Kit (XDK) - A revolutionary programming language and runtime"
  homepage "https://github.com/xtclang/xvm/"
  url "https://github.com/xtclang/xvm/releases/download/xdk-snapshots/xdk-0.5.1-SNAPSHOT.zip"
  version "0.5.1-SNAPSHOT.20261210214426"
  sha256 "93a87a7741e9bfbcb79c45bf701397916215b1788a7004e08084557144307e8e"
  license "Apache-2.0"
  depends_on "openjdk@25"
  conflicts_with "xtclang/xvm/xdk", because: "both install the xec, xcc and xtc commands"
  
  def install
    libexec.install Dir["*"]
    
    # Install Unix launchers (xec = Ecstasy runner, xcc = Ecstasy compiler, xtc = unified tool)
    %w[xec xcc xtc].each do |cmd|
      (bin/cmd).write_env_script(libexec/"bin"/cmd, JAVA_HOME: Formula["openjdk@25"].opt_prefix)
    end
  end
  
  test do
    # xec without a module prints its usage and exits 1
    assert_match "Ecstasy runner", shell_output("#{bin}/xec 2>&1", 1)

    # xcc reports the XDK's version: 0.5.0 for a release, 0.5.1+SNAPSHOT for the snapshot 0.5.1-SNAPSHOT.<time>
    assert_match "xdk version #{version.major_minor_patch}", shell_output("#{bin}/xcc --version 2>&1")

    # xtc reports the runtime's version
    assert_match "Ecstasy", shell_output("#{bin}/xtc --version 2>&1")
  end
end
