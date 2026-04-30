#!/bin/bash
download_file()
{

if [ -n "$2" ]
then
	if [ -e "$2" ]; then
		curl -s "$1" \
		| awk 'BEGIN{RS="\"";ORS="\""} (NR%2==0){gsub(/\n/," ")} {print $0}' \
		> "$2"
	else
		touch "$2"
		curl -s "$1" \
		| awk 'BEGIN{RS="\"";ORS="\""} (NR%2==0){gsub(/\n/," ")} {print $0}' \
		> "$2"
	fi

	sed '$d' "$2" > "$2.tmp" && mv "$2.tmp" "$2"

else
	curl -s "$1" \
	| awk 'BEGIN{RS="\"";ORS="\""} (NR%2==0){gsub(/\n/," ")} {print $0}' \
	| head -n 10
fi
}

download_file "$1" "$2"
