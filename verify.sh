F=$1

openssl ts -verify -data "$F" -in "$F.tsr" \
  -CAfile cacert.pem -untrusted tsa.crt
