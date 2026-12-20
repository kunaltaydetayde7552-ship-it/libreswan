../../guestbin/swan-prep

# Run the parser tests.

ipsec algparse --tp --ikev1
ipsec algparse --tp --ikev1 --pfs
ipsec algparse --tp --ikev2
ipsec algparse --tp --ikev2 --pfs

# Run the algorithm tests; there should be no fails.

ipsec algparse --ta > /dev/null

# Regression for optarg_getopt(): short options must be safe both first and
# after a long option.  These were SIGSEGVs when optarg_index remained -1 or
# reused the preceding long option's descriptor.
ipsec algparse -2
ipsec algparse -v
ipsec algparse --ikev1 -2

# Check pluto is starting in the correct mode.

ipsec start
../../guestbin/wait-until-pluto-started
grep ^FIPS /tmp/pluto.log

# Check pluto algorithm list.

sed -n -e '/^|/d' -e '/Encryption Algorithm.*:/,/^testing/ p' /tmp/pluto.log
