
#!/bin/bash

THRESHOLD=${1:-3}

if [ ! -f /var/log/auth.log ]
then
    echo "Error: log file not found at /var/log/auth.log"
    exit 1
fi

grep "Failed password" /var/log/auth.log | awk '{print $9}' | sort | uniq -c |
while read count ip
do
    if [ "$count" -gt "$THRESHOLD" ]
    then
        echo "Warning: $ip failed $count times"
    fi
done
