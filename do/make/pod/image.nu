#!/usr/bin/env nu

const REPO_DIR: directory = path self ../../../
const CONTAINER_DIR: directory = path self ../../../podman/pod
const CONTEXT_DIR: directory = path self ../../../target/context/pod
const CONTEXT_ATTEND_DIR: directory = path self ../../../target/context/pod/attend
const CONTEXT_ATTEND_FEDORA_DIR: directory = path self ../../../target/context/pod/attend/fedora
const ATTEND_FEDORA_DIR: directory = path self ../../../attend/fedora

# Builds a syspod podman container
def main []: nothing -> nothing {
    make_context
    #cd $CONTAINER_DIR
    #^podman build --pull --no-cache -t localhost/syspod --build-context context=($CONTEXT_DIR) .
}

def make_context []: nothing -> nothing {
    print $CONTEXT_DIR
    if ($CONTEXT_DIR | path exists) {
        rm -rf $CONTEXT_DIR
    }

    mkdir $CONTEXT_ATTEND_DIR
    cp -r $ATTEND_FEDORA_DIR $CONTEXT_ATTEND_FEDORA_DIR
}
