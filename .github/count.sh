cd "$1/asm"
functions=$(grep -rhoE '^ +// \*\* addr: 0x[0-9a-f]+, size: 0x[0-9a-f]+' obtainium | LC_ALL=C sort -u)
echo "RESULT files $(find . -type f | wc -l), functions of the app itself $(echo "$functions" | wc -l) $(echo "$functions" | md5sum)"
