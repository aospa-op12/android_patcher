#!/bin/bash

ROOT="${PWD}"
REPOSITORIES=(
    'build/release'
    'frameworks/av'
    'frameworks/base'
    'packages/modules/CellBroadcastService'
    'packages/modules/CrashRecovery'
    'packages/modules/Media'
    'packages/modules/Nfc'
    'packages/modules/Wifi'
    'packages/providers/MediaProvider'
    'packages/services/Telephony'
    'system/apex'
    'system/gsid'
)

for repository in "${REPOSITORIES[@]}"; do
    cd "${ROOT}/${repository}"

    git am --keep-cr "${ROOT}/patcher/${repository}/"*.patch

    cd "${ROOT}"
done
