#!/bin/bash
# setup libraries links in $HOME/Arduino

UNAME_S=$(uname -s)
if [ "$UNAME_S" = "Darwin" ]; then
    DEST=~/Library/Arduino15/libraries/
else
    DEST=~/Arduino/libraries/
fi

mkdir -p "$DEST"
ln -sf $PWD/modules/uav_electronic_ids/utm "$DEST"
ln -sf $PWD/modules/opendroneid-core-c/libopendroneid "$DEST"
ln -sf $PWD/modules/libcanard "$DEST"

ln -sf $PWD/libraries/mavlink2 "$DEST"
ln -sf $PWD/libraries/DroneCAN "$DEST"
ln -sf $PWD/libraries/DroneCAN_generated "$DEST"
