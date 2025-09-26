#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given string using a regular expression.

my $text = 'Please contact us at support@example.com or sales@example.org for more information. Invalid emails like @.com or user..name@domain.com should not match.';

# Regular expression to match email addresses
# This is a simplified version; a full RFC 5322 compliant regex is much more complex.
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

my @found_emails = $text =~ /$email_regex/g;

print "Found emails:\n";
foreach my $email (@found_emails) {
    print " - $email\n";
}
