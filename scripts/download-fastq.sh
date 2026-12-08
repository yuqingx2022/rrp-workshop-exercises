#!/bin/bash

#when code has error, exit immediately
set -euo pipefail

#set variables
study_id="SRP255885"
fastq_r1="subset-SRR11518889_1.fastq.gz"
fastq_r2="subset-SRR11518889_2.fastq.gz"
url="https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset"
data_dir="../data/raw/fastq/${study_id}"

#change to directory that this script is in
cd "$(dirname "${BASH_SOURCE[0]}")"

#make a directory to store the fastq files from this study
#-p means parent, so if the parent directory doesn't exist, it will be created
#if dont put -p and the directory already exists, it will throw an error and stop the script
mkdir -p ${data_dir}

#print an indicator
echo "Obtaining R1 file"

#download R1 file
#-O option means to save the file with the same name as in the URL
curl -O ${url}/${fastq_r1}

#Count how many lines are in the R1 file
echo "the number of lines in the ${fastq_r1} file is:"
    #-c means send the uncompressed output to stdout, so we can pipe it to wc -l to count the number of lines. we dont want to uncoompress the file. 
    # | is pipe, it takes the output of the command on the left and sends it as input to the command on the right.
gunzip -c ${fastq_r1} | wc -l

#move to where we keep the FASTQ files
mv ${fastq_r1} ${data_dir}

#print an indicator
echo "Obtaining R2 file"

#download R2 file
#-O option means to save the file with the same name as in the URL
curl -O ${url}/${fastq_r2}
#Count how many lines are in the R2 file
echo "the number of lines in the ${fastq_r2} file is:"
  
gunzip -c ${fastq_r2} | wc -l

#move to where we keep the FASTQ files
mv ${fastq_r2} ${data_dir}