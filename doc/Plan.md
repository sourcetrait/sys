# PLAN: SourceTrait Sys

## Layout
```
sys/
  fs/ - os filesystem skeleton
    core - fedora filesystem skeleton
    desk - fedora cosmic spin filesystem skeleton
    pod - fedora podman container filesystem skeleton
    srvr - fedora (server) filesystem skeleton
  tool/ - attended installation tools
  box/ - sysbox (optzst)
  make/
    iso/
      desk.nu - makes a fedora cosmic spin iso
      srvr.nu - makes a fedora (server) iso
    pod.nu
    pkg/
      box.nu - makes the sysbox optzst
    vm/
      desk.nu - makes a fedora cosmic spin vm
      srvr.nu - makes a fedora (server) vm
    metal/
      srvr.nu - makes a fedora (server) over pxe / ipxe
    cloud/
      srvr.nu - makes a fedora (server) over a cloud provider
```
