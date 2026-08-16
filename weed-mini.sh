#!/usr/bin/env bash

set -e
set -x

AWS_ACCESS_KEY_ID=admin \
AWS_SECRET_ACCESS_KEY=secret \
S3_BUCKET=my-bucket \
weed mini "-dir=${HOME}/data/seaweedfs"
