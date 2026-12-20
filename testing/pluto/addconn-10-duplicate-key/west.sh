/testing/guestbin/swan-prep
ipsec add --config /etc/ipsec.conf --checkconfig
# Regression for the printable -n option in both getopt ordering cases.
ipsec add -n --config /etc/ipsec.conf --checkconfig
ipsec add --config /etc/ipsec.conf -n --checkconfig
