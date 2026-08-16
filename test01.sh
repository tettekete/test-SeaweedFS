#!/usr/bin/env bash

set -e
set -x

DESCRIPTION="\
まずこれで問題が起こるようでは何か設定がおかしい、という簡単かつ基本的な
git + dvc リポジトリ & SeaweedFS S3 Gateway のユースケーステスト。

予め weed-local-s3.sh を実行して SeaweedFS S3 Gateway を起動して
置く必要があります。
"

TEST_DIR='test01'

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

echo "hello seaweed dvc" > sample.txt
dvc add sample.txt
git add sample.txt.dvc .gitignore .dvc/config
git commit -m "test dvc with seaweedfs"
dvc push -v
