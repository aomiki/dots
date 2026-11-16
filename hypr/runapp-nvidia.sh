#!/bin/bash

runapp -e __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/10_nvidia.json -e VK_DRIVER_FILES=/usr/share/vulkan/icd.d/nvidia_icd.json -e LIBVA_DRIVER_NAME=nvidia -e __NV_PRIME_RENDER_OFFLOAD=1 -e __VK_LAYER_NV_optimus=NVIDIA_only -e __GLX_VENDOR_LIBRARY_NAME=nvidia "$@"
