#!/bin/sh
cd "$(dirname "$0")"
awk '/<!--PART:[abc]-->/{ f=$0; sub(/.*PART:/,"",f); sub(/-->.*/,"",f); while((getline l < (f ".html"))>0) print l; next } {print}' shell.html > ../xjapan.html
echo built; wc -c ../xjapan.html
