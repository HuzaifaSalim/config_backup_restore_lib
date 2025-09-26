#!/bin/bash
# Script to put project javadoc on https://eng-services/

[[ -z ${CI_PROJECT_PATH} ]] && \
    echo "Missing required CI variable \${CI_PROJECT_PATH}" && exit 1

[[ -z ${WEB_PROJECTS_URL} ]] && WEB_PROJECTS_URL=https://eng-services.canoga.com/projects
[[ -z ${WEB_PROJECTS_DIR} ]] && WEB_PROJECTS_DIR=/nfs1/srv/eng-services/html/projects

MYDIR=$(dirname $(readlink -f $0))

PROJECT_SITE_URL=${WEB_PROJECTS_URL}/${CI_PROJECT_PATH}
PROJECT_SITE_DIR=${WEB_PROJECTS_DIR}/${CI_PROJECT_PATH}

# Java docs
mvn javadoc:javadoc

mkdir -p ${PROJECT_SITE_DIR}
rsync -a ${MYDIR}/target/site/apidocs/ ${PROJECT_SITE_DIR}/apidocs/

echo "javadocs at: ${PROJECT_SITE_URL}/apidocs/"

# Protobuf doc
if [[ -f ${MYDIR}/target/generated-sources/protobuf/doc/protobuf-api.html ]]; then
    cp ${MYDIR}/target/generated-sources/protobuf/doc/protobuf-api.html ${PROJECT_SITE_DIR}/
    echo "protobuf api doc at: ${PROJECT_SITE_URL}/protobuf-api.html"
fi







