#!/bin/bash

#usage: find_perfect_matches.sh <query file> <subjectfile> <output file>
#1
#params
query="$1"
subject="$2"
out="$3"

#run a BLAST of a query file against a subject file
tblastn  -query "$query" -subject "$subject" -outfmt '6 qseqid sseqid pident length qlen qstart qend sstart send evalue bitscore' -seg yes -max_hsps 1 |   awk -F'\t' 'BEGIN{OFS="\t"}{p=$3+0; al=$4+0; ql=$5+0; if (ql>0 && p>=30 && (al/ql)>=0.9) print $0}' > "$out"
#($3+0)==100 → 100% identity. +0 forces numeric compare even if BLAST prints “100.00”.
#$4==$13 :ffull-length hit: alignment length equals the query length.
#$5==0 :no mismatches.
#$6==0 :no gap openings.


#Print the number of perfect matches to stdout (just the integer)

wc -l < "$out"


#In outfmt 6, the std 12 fields are:
#$1 qseqid
#$2 sseqid
#$3 pident (percent identity)
#$4 length (alignment length)
#$5 mismatch
#$6 gapopen
#$7 qstart
#$8 qend
#$9 sstart
#$10 send
#$11 evalue
#$12 bitscore

#add new commit for revert