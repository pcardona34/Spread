#!/bin/bash

asc="${1}"

if  [ -z "${asc}" ];then
	exit 1
fi

cd $HOME/Documents || exit  1
if [ -f report.pdf ];then
    rm -f report.pdf
fi

enscript -p - ${asc} | ps2pdf - report.pdf

if [ -f ./report.pdf ];then
	gopen ./report.pdf
fi

rm -f ${asc}
