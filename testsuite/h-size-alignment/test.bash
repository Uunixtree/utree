#!/usr/bin/env bash
# -*- coding: utf-8 -*-

home=$(cd $(dirname $0) && pwd)
source ${home}/../initialize.bash

mkdir -p data
head -c 512 /dev/zero > data/small.txt
head -c 4096 /dev/zero > data/mid.txt
head -c 1022976 /dev/zero > data/below-edge.txt
head -c 1024000 /dev/zero > data/edge.txt
head -c 1047552 /dev/zero > data/above-edge.txt
head -c 2097152 /dev/zero > data/mega.txt

${tree} -sh data > ${actual}/sh
${tree} -s --si data > ${actual}/si

fin
