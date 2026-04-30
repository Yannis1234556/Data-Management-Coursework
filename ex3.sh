#!/bin/bash


descend_sort()
{

numeric_headers=("student id" "exam mark" "coursework1" "coursework2" "coursework3" "year" "capacity")

if [ -n "$2" ]
then
        sort_type="alpha"
        for h in "${numeric_headers[@]}"; do
            if [[ "$2" == "$h" ]]; then
                sort_type="numeric"
                break
            fi
        done

        if [[ "$sort_type" == "numeric" ]]; then
            sort_cmd="sort -k1,1nr"
        else
            sort_cmd="sort -k1,1r"
        fi

        IFS=',' read -r -a headers < "$1"
        col=0

        cat "$1" \
        | awk 'BEGIN{RS="\"";ORS="\""} (NR%2==0){gsub(/\n/," ")} {print $0}' \
        > clean_csv.txt


        if [ -n "$3" ]; then
            for heading in "${headers[@]}"; do
                    col=$((col + 1))
                    if [[ "$heading" == "$2" ]]; then
                        head -n 1 clean_csv.txt 
                        tail -n +2 clean_csv.txt \
                        | awk -v col="$col" -v st="$sort_type" '
                           BEGIN { FPAT = "([^,]*)|(\"[^\"]*\")"; OFS="," }
                           {
                                gsub(/^"/,"",$col); gsub(/"$/,"",$col)
                                if (st == "numeric")
                                    print $col+0, $0
                                else
                                    print ($col), $0
                           }' \
                        | eval "$sort_cmd" \
                        | head -n "$3" \
                        | cut -d',' -f2- 
                        break
                    fi
            done
        else
            for heading in "${headers[@]}"; do
                    col=$((col + 1))
                    if [[ "$heading" == "$2" ]]; then
                        head -n 1 clean_csv.txt 
                        tail -n +2 clean_csv.txt \
                        | awk -v col="$col" -v st="$sort_type" '
                            BEGIN { FPAT = "([^,]*)|(\"[^\"]*\")"; OFS="," }
                            {
                                gsub(/^"/,"",$col); gsub(/"$/,"",$col)
                                if (st == "numeric")
                                    print $col+0, $0
                                else
                                    print ($col), $0
                            }' \
                        | eval "$sort_cmd" \
                        | cut -d',' -f2- 
                        break
                    fi
            done
        fi
else
    echo "Argument 2 - heading was empty"
fi
}


descend_sort "$1" "$2" "$3"
