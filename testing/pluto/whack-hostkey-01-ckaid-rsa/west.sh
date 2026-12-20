/testing/guestbin/swan-prep --nokeys
rm -f /tmp/newhostkey.txt
ckaid=$(ipsec newhostkey --keytype rsa 2>&1 | grep "showhostkey" | sed "s/^.*ckaid //")
# sanitizing brought to you by id-sanitize.sed
ipsec showhostkey --list
ipsec showhostkey --dump
## Regression: short options must resolve their own descriptor when first or
## after a long option (the latter previously reused stale long-option state).
ipsec showhostkey -l
ipsec showhostkey --dump -l
ipsec showhostkey --left --ckaid "${ckaid}"
ipsec showhostkey --left --pubkey --ckaid "${ckaid}"
ipsec showhostkey --ipseckey --ckaid "${ckaid}"
ipsec showhostkey --ipseckey --pubkey --ckaid "${ckaid}"
# see description.txt for why they are different
ipsec showhostkey --pem --ckaid "${ckaid}"
ipsec showhostkey --pem --ckaid "${ckaid}" | openssl pkey -inform PEM -pubin
