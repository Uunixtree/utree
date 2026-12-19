#!/usr/bin/env bash
# -*- coding: utf-8 -*-

home=$(cd $(dirname $0) && pwd)
source ${home}/../initialize.bash

mkdir -p binx bootx usrx
touch bootx/{a,b,c}

${tree} --infofile ${home}/_info > ${actual}/stdout



printf '%s/bootx/a\n\tabsolute pattern comment\n' "${fixture}" > abs_info
${tree} --infofile abs_info ${fixture} > ${actual}/absolute

mkdir -p nested/inner
printf 'deep\n\tfrom nested/.info\n' > nested/.info
touch nested/deep nested/other nested/inner/leaf
printf 'bootx/a\n\trelative pattern comment\nnested/deep\n\tshadowed by nested/.info\nnested/other\n\tfrom the infofile\nnested/inner/leaf\n\tnested relative pattern\n' > rel_info
${tree} --infofile rel_info > ${actual}/relative
${tree} --infofile rel_info . > ${actual}/relative-dot
${tree} --infofile rel_info nested > ${actual}/relative-subdir

fin
