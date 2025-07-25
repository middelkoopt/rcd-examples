#!/bin/bash

echo "=== htc-job-one/run.sh $(date)"
echo "PWD:$PWD"

echo '--- files'
ls -l

echo '--- envrionment'
which python3
python3 --version

echo '--- run'
python3 ./one.py

echo '--- done'
