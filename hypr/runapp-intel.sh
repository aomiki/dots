#!/bin/bash

runapp -e __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json -e VK_DRIVER_FILES=/usr/share/vulkan/icd.d/intel_icd.json -e LIBVA_DRIVER_NAME=iHD -e __GLX_VENDOR_LIBRARY_NAME=mesa "$@"
