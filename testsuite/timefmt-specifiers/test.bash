#!/usr/bin/env bash
# -*- coding: utf-8 -*-

home=$(cd $(dirname $0) && pwd)
source ${home}/../initialize.bash

touch stamp
touch -t 202403050708.09 -h stamp .

for tz in UTC Asia/Tokyo America/New_York JST-9; do
    TZ=${tz} ${tree} -D --timefmt '%c|%x|%X|%r|%Z|%a %A %b %B %C %e %g %G %j %k %l %p %P %u %V %w %y' stamp > ${actual}/locale-${tz//\//-}
done
TZ=UTC ${tree} -D --timefmt '%Ec|%EC|%Ex|%EX|%Ey|%EY|%Od|%Oe|%OH|%OI|%Om|%OM|%OS|%Ou|%OU|%OV|%Ow|%OW|%Oy' stamp > ${actual}/modifiers
TZ=UTC ${tree} -D --timefmt '%^a|%^b|%#Z|%10Y|%-d|%_m|%0e|%4H' stamp > ${actual}/flags
TZ=UTC ${tree} -D --timefmt '%N|%Q|%f|%q|%v|%+|%Ek|%Oa|[%5]|[%6f]|%' stamp > ${actual}/non-glibc

fin
