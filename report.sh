#! /bin/sh
# Meldten Status an API
curl -fsS --max-time 5 --retry 3 --retry-connrefused -H "Content-Type: application/json" -d "{\"status\": \"$1\"}" "$API_URL/resources/$NAME/status"
