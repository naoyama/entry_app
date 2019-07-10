#!/bin/sh

echo $0
echo `dirname $0`
echo `basename $0`
echo `pwd`
echo $(cd $(dirname $0) && pwd)

DIR=`pwd`
DIR_NAME=`echo ${DIR} | awk -F "/" '{ print $NF }'`
echo ${DIR_NAME}

DC_FILE="docker-compose.development.yml"

echo ${DC_FILE}
echo $@

GIT_LOG=`git log --merges -n 1　l | head -n1`
echo ${GIT_LOG}
echo ${GIT_LOG} > 1_rails/log/git_log.txt

git branch --contains | head -n1
git branch --contains | head -n1 > 1_rails/log/git_branch.txt


docker-compose -f ${DC_FILE} $@
