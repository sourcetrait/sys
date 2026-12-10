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
  do/
    make/
      box/
        package.nu
      desk/
        iso.nu
        image.nu
      pod/
        image.nu
      srvr/
        amazon/
          image.nu
        iso.nu
        image.nu
    spawn/
      desk/
        vm.nu
        metal.nu
      pod.nu
      srvr/
        vm.nu
        metal.nu
        amazon/
          instance.nu
    start/
    stop/
    ssh/
    tty/
    export/
    import/
    delete/
```

user would then (pod):
```bash
do/make/pod/image.nu
do/spawn/pod.nu
do/start/pod.nu
do/stop/pod.nu
do/delete/pod.nu
```

or (srvr vm):
```bash
do/make/srvr/vm.nu
do/spawn/srvr/vm.nu
do/start/srvr/vm.nu
do/stop/srvr/vm.nu
do/delete/srvr/vm.nu
```
