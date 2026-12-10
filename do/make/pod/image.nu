#!/usr/bin/env nu

const CONTAINER_DIR: directory = path self ../../../podman/pod
const ATTEND_FEDORA_DIR: directory = path self ../../../attend/fedora
const FS_FEDORA_DIR: directory = path self ../../../fs/fedora
const SYSBOX_DIR: directory = path self ../../../sysbox
const CONTEXT_DIR: directory = path self ../../../target/context/pod
const CONTEXT_ATTEND_DIR: directory = path self ../../../target/context/pod/attend
const CONTEXT_FS_DIR: directory = path self ../../../target/context/pod/attend/fs
const CONTEXT_OPT_DIR: directory = path self ../../../target/context/pod/attend/opt
const CONTEXT_ATTEND_FEDORA_DIR: directory = path self ../../../target/context/pod/attend/fedora
const CONTEXT_FS_FEDORA_DIR: directory = path self ../../../target/context/pod/attend/fs/fedora
const CONTEXT_OPT_SYSBOX_DIR: directory = path self ../../../target/context/pod/attend/opt/sysbox

# Builds a syspod podman container
def main []: nothing -> nothing {
    make_context
    cd $CONTAINER_DIR
    ^podman build --pull --no-cache -t localhost/syspod --build-context context=($CONTEXT_DIR) --squash .
}

def make_context []: nothing -> nothing {
    if ($CONTEXT_DIR | path exists) {
        rm -rf $CONTEXT_DIR
    }

    mkdir $CONTEXT_ATTEND_DIR
    mkdir $CONTEXT_FS_DIR
    mkdir $CONTEXT_OPT_DIR
    
    cp -r $ATTEND_FEDORA_DIR $CONTEXT_ATTEND_FEDORA_DIR
    cp -r $FS_FEDORA_DIR $CONTEXT_FS_FEDORA_DIR
    cp -r $SYSBOX_DIR $CONTEXT_OPT_SYSBOX_DIR
}
