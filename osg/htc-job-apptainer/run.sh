#!/bin/bash

echo "=== htc-job-apptainer/run.sh $(date) $(hostname)"
echo "PWD:$PWD"
echo "IP:$(curl ip.me)"
cat /etc/*release
echo '--- files'
ls -l
echo '--- envrionment'
which python3
python3 --version

echo '--- run'
python3 ./one.py

echo '--- done'

