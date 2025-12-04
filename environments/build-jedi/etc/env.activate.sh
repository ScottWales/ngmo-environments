#!/bin/bash
SPACK_ENV_VIEW=$SPACK_ENV/.spack-env/view

export CPATH="$SPACK_ENV_VIEW/include_r8:${CPATH:-}"
export LIBRARY_PATH="$SPACK_ENV_VIEW/lib64:$SPACK_ENV_VIEW/lib:${LIBRARY_PATH:-}"
export LD_LIBRARY_PATH="$SPACK_ENV_VIEW/lib64:$SPACK_ENV_VIEW/lib:${LD_LIBRARY_PATH:-}"
export jedi_cmake_ROOT="$SPACK_ENV_VIEW"
