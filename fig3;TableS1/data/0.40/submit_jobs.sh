#!/bin/bash

for folder in */; do
  job_name=$(basename "$folder")

  cd "$folder"
  chmod +x ramd*.lsf
  find . -name "*.lsf" -print0 | parallel -0 -I {} gpusub -J "$job_name" {}

  cd ..
done
