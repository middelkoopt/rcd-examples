#!/bin/bash
set -e
condor_submit job.submit
condor_q
