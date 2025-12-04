#!/bin/bash

set -eu
set -o pipefail

SCRIPT_DIR=$( cd -- "$( dirname -- "$(readlink -f ${BASH_SOURCE[0]})" )" &> /dev/null && pwd )

# Add FMS
echo "CPATH=$(spack find --format '{prefix}' fms)/include_r4:\$CPATH" >> $SPACK_ROOT/bin/activate-full.sh

SPACK_ENV_VIEW="$NGMOENVS_ENVDIR/spack/.spack-env/view"
# jedi-cmake overrides ecbuild's FindNetCDF, but wants a different name for the CXX library
if [[ -f "$SPACK_ENV_VIEW/lib64/libnetcdf-cxx4.so" ]]; then
    ln -s "$SPACK_ENV_VIEW/lib64/libnetcdf-cxx4.so" "$SPACK_ENV_VIEW/lib64/libnetcdf_c++4.so"
fi
