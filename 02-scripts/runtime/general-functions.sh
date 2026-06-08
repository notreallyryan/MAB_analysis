#!/bin/bash
#
# General functions for use throughout the MAB analysis

source ./02-scripts/runtime/path-config.sh

#######################################
# Performs a lookup in a metadata table: given a value in one column, returns 
#   the corresponding value from another column.
# Arguments:
#   lookup column name, a string
#   return column name, a string
#   lookup value, a string
# Outputs:
#   value from return column associated with value in lookup column
#######################################
general_conversion() {
    local lookup_col="$1"
    local return_col="$2"
    local lookup_val="$3"

    awk -F',' \
        -v lookup_col="$lookup_col" \
        -v return_col="$return_col" \
        -v target="$lookup_val" \
    '
    NR == 1 {
        for (i = 1; i <= NF; i++){
            if ($i == lookup_col) lookup_idx = i
            if ($i == return_col) return_idx = i
        }
    }

    NR > 1 && $lookup_idx == target {
        print $return_idx
        exit
    }
    ' "$repo_sample_names"
} 

#######################################
# Counts number of valid lines in a txt file - ignores blanks if they exist
# Arguments:
#   txt file, a path
# Outputs:
#   number of filled lines
#######################################
count_lines() {
    awk '
        /^[[:space:]]*$/ { next }
        { count++ }
        END { print count }
    ' "$1"
}