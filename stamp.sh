F=$1

# 1. make the request
openssl ts -query -data "$F" -sha256 -cert -out "$F.tsq"

# 2. get it signed
curl -s -H "Content-Type: application/timestamp-query" \
  --data-binary "@$F.tsq" https://freetsa.org/tsr -o "$F.tsr"

# 3. see the time it was stamped
openssl ts -reply -in "$F.tsr" -text
