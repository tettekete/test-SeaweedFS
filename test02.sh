#!/usr/bin/env bash

set -e
set -x

DESCRIPTION="\
test01.sh が無事パスしたならばそれなりに大きいファイルの dvc push に
問題が無いかをテストするためのスクリプト。

予め weed-local-s3.sh を実行して SeaweedFS S3 Gateway を起動して
置く必要があります。
"

TEST_DIR='test02'

if [[ -d "${TEST_DIR}" ]]
then
	rm -rf "${TEST_DIR}"
fi

mkdir "${TEST_DIR}"

cd "${TEST_DIR}"

git init
dvc init
dvc remote add -d seaweed s3://my-bucket/dvc
dvc remote modify seaweed endpointurl http://localhost:8333
dvc remote modify --local seaweed access_key_id admin
dvc remote modify --local seaweed secret_access_key secret
dvc remote modify --local seaweed region us-east-1

git add .
git commit -m "Initial Commit"

dd if=/dev/zero of=500mb.dat bs=1M count=500

dvc add 500mb.dat
git add 500mb.dat.dvc .gitignore .dvc/config
git commit -m "test 500mb dvc with seaweedfs"
dvc push -v

# check see http://localhost:8888/buckets/my-bucket/dvc
