paths="$PATH"
count=0

while [ -n "$paths" ]; do
    dir="${paths%%:*}"
    if [[ "$paths" == *:* ]]; then
        paths="${paths#*:}"
    else
        paths=""
    fi

    if [ -n "$dir" ] && [ -d "$dir" ]; then
        count=$((count + 1))

        if [ "$count" -le 2 ]; then
            ls "$dir"
        else
            ls -ld "$dir"
        fi
    fi
done
