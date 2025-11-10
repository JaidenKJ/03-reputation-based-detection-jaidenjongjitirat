#!/bin/sh

UA="pleasenoban"
FETCH=100

# If the call is made on the current date before the list is updated, 
# it will result in an empty reponse from the API. So to be safe I set
# the date in the API call to yesterday

# To get current date, just remove -d yesterday
#CURRENT_DATE=$( date '+%F' )

YESTERDAY=$( date -d yesterday '+%F' ) 
#ISC_URL="https://isc.sans.edu/api/recentdomains/2025-11-07/0/$FETCH?json"
ISC_URL="https://isc.sans.edu/api/recentdomains/$YESTERDAY/0/$FETCH?json"

echo " "
#echo "Updating reputation.list on:" $CURRENT_DATE
echo "Getting yesterdays list:" $YESTERDAY 
echo " "

echo "-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~"
curl $ISC_URL | jq -c -r '.[]|select(.type="unknown") | "\(.ip),1,70"' | grep -v null >> reputation.list # >> to append not override
#curl $ISC_URL | jq '.[] | {address: .ip, score: .score, domain: .domainname} | select(.address != null) | select(.score > 5)' | jq 'sort_by(.score)' | grep -v null >> recents.list
echo "-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~-~"

echo " "
echo "Last 10 lines of reputation.list:"
echo " "
tail reputation.list
echo " "
