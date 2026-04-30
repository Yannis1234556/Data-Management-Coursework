#!/bin/bash


write_file()
{

header=$(head -n 1 "$1")

if [ -n "$2" ]
then
   if [ -e "$2" ]; then
       awk 'BEGIN{FS=OFS=","} {for(i=1;i<=NF;i++){gsub(/\n/," ",$i)} print $0}' "$1" \
       | sort \
       | uniq > "temp.csv"
       tail -n +2 "temp.csv" > "$2"
   else
       touch "$2"
       awk 'BEGIN{FS=OFS=","} {for(i=1;i<=NF;i++){gsub(/\n/," ",$i)} print $0}' "$1" \
       | sort \
       | uniq > "temp.csv"
       tail -n +2 "temp.csv" > "$2"
   fi

	first_line=$(head -n 1 "$2")
	if [ "$first_line" != "$header" ]; then
    	{ echo "$header"; cat "$2"; } > headertemp.csv
		mv headertemp.csv "$2"
	fi

else
   touch "temp1.csv"
   awk 'BEGIN{FS=OFS=","} {for(i=1;i<=NF;i++){gsub(/\n/," ",$i)} print $0}' "$1" \
   | sort \
   | uniq > "temp1.csv"
   tail -n +2 "temp1.csv" > "temp.csv"
   mv "temp.csv" "$1"

	first_line=$(head -n 1 "$1")
	if [ "$first_line" != "$header" ]; then
    	{ echo "$header"; cat "$1"; } > headertemp.csv
		mv headertemp.csv "$1"
	fi
fi
}

write_file "$1" "$2"
