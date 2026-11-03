#!/bin/bash

ROOT="${PWD}"
REPOSITORIES=(
    'art'
    'bionic'
    'build/release'
    'development'
    'external/aac'
    'external/avb'
    'external/exfatprogs'
    'external/freetype'
    'external/hplip'
    'external/libcupsfilters'
    'external/libhevc'
    'external/libjxl'
    'external/libopenapv'
    'external/libpng'
    'external/libppd'
    'external/tremolo'
    'external/wpa_supplicant_8'
    'frameworks/av'
    'frameworks/base'
    'frameworks/native'
    'frameworks/opt/telephony'
    'hardware/interfaces'
    'hardware/nxp/nfc'
    'hardware/nxp/secure_element'
    'hardware/st/nfc'
    'packages/apps/Car/Settings'
    'packages/apps/Contacts'
    'packages/apps/ContactsPicker'
    'packages/apps/ManagedProvisioning'
    'packages/apps/Settings'
    'packages/apps/TV'
    'packages/apps/TvSettings'
    'packages/modules/adb'
    'packages/modules/Bluetooth'
    'packages/modules/IntentResolver'
    'packages/modules/NeuralNetworks'
    'packages/modules/Nfc'
    'packages/modules/Profiling'
    'packages/modules/Telephony'
    'packages/modules/Uwb'
    'packages/modules/Wifi'
    'packages/providers/ContactsProvider'
    'packages/providers/DownloadProvider'
    'packages/providers/MediaProvider'
    'packages/providers/TelephonyProvider'
    'packages/services/BuiltInPrintService'
    'packages/services/Iwlan'
    'packages/services/Mms'
    'packages/services/Telecomm'
    'packages/services/Telephony'
    'system/core'
    'system/fs/fs_mgr'
    'system/gsid'
    'system/libfmq'
    'system/libufdt'
    'trusty/user/base'
)

for repository in "${REPOSITORIES[@]}"; do
    cd "${ROOT}/${repository}"

    git am --keep-cr "${ROOT}/patcher/${repository}/"*.patch

    cd "${ROOT}"
done
