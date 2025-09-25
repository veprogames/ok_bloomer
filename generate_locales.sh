#!/bin/sh

xgettext -j -L lua -kS -kPS:1,2 -kcore.translate:1c,2 -kcore.translate_n:1c,2,3 -d ok_bloomer -o locale/ok_bloomer.pot *.lua

msgmerge -U locale/ok_bloomer.de.po locale/ok_bloomer.pot
