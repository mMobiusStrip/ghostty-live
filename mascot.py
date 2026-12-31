#!/usr/bin/env python3
"""Writes mascot.txt next to this script.
Every body part has a slightly different colour; shaders/mascot.glsl finds the parts by it."""
import os
RENK={'#':(217,119,87),'L':(209,119,87),'R':(217,111,87),'A':(217,119,79),'B':(209,111,87),'G':(20,18,43)}
# 29 columns x 9 rows, one character per cell
govde="   "+"#"*23+"   "
goz  ="   "+"####GG###########GG####"+"   "
kol  ="LLL"+"#"*23+"RRR"
bacak="   "+"  AA  BB       AA  BB  "+"   "
SEKIL=(govde,govde,goz,goz,kol,kol,govde,bacak,bacak)
assert all(len(x)==29 for x in SEKIL)
out=[''.join(' ' if h==' ' else '\x1b[38;2;%d;%d;%dm█\x1b[0m'%RENK[h] for h in s) for s in SEKIL]
open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'mascot.txt'),'w').write('\n'.join(out)+'\n')
