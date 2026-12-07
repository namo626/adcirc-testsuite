#!/bin/bash

#...Maximum Error
err=0.05

#...Path to the executables
adcirc_path=$1

#...Path to case
case="adcirc_quarterannular-2d-parallel-DG"

#...Current home location
TESTHOME=$(pwd)

#...Run the test using python
python3 $TESTHOME/test_runner/test_runner.py \
    --bin $adcirc_path \
    --tolerance $err \
    --test-root $TESTHOME \
    --test-yaml $TESTHOME/test_list_internal.yaml \
    --test $case
