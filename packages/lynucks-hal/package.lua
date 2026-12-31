return {
  name    = "lynucks-hal",
  version = "7.4.0",
  summary = "Lynucks 7.4.0-hal system kernel (modules and initramfs included)",
  url     = "lynucks-hal-7.4.0.tar.gz",
  sha256  = "ef189db9a369eeeb294db72fa15fa742b6cb9e2f36050a5a5c3ef073c243a245",
  deps    = {  },
  archive = { strip = 1 },
  test    = function(p)
    p:run("test -f " .. p.install_root .. "/boot/vmlinuz-7.4.0-hal"
      .. " && test -s " .. p.install_root .. "/boot/initramfs-7.4.0-hal.img"
      .. " && test -f " .. p.install_root .. "/boot/config-7.4.0-hal"
      .. " && test -d " .. p.install_root .. "/lib/modules/7.4.0-hal/kernel"
      .. " && test -f " .. p.install_root .. "/usr/share/zeta/hooks/lynucks-hal-boot.hook")
  end,
}
