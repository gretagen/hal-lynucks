return {
  name    = "lynucks-hal-headers",
  version = "7.4.0",
  summary = "Prepared 7.4.0-hal kernel tree for out-of-tree module builds",
  url     = "lynucks-hal-headers-7.4.0.tar.gz",
  sha256  = "774861a4c04064e061ce3f50d7a57271acd669424b1381ef6148fdffe102bc23",
  deps    = { "glibc" },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/usr/src/linux-headers-7.4.0-hal/Makefile"
      .. " && test -f " .. p.install_root .. "/usr/src/linux-headers-7.4.0-hal/.config")
  end,
}
