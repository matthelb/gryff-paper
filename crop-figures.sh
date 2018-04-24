#!/bin/bash
for f in `ls -1 -I *-crop.pdf -I *.pptx figs/`; do
  pdfcrop figs/${f%.*}.pdf
done
