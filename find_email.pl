#!/usr/bin/perl
use strict;
use warnings;

# This script searches for email addresses in a given string using regular expressions.

# Regular expression pattern to match email addresses
# This is a simplified pattern; a full RFC 5322 compliant regex is much more complex.
my $email_pattern = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Example text to search within (you can modify this or read from a file/input)
my $text = "Contact us at support@example.com or sales@company.org for more info. Invalid: @invalid.com or missing-@-domain.com";

# Find all email addresses in the text
my @emails = $text =~ /($email_pattern)/g;

if (@emails) {
    print "Found email addresses:\n";
    foreach my $email (@emails) {
        print " - $email\n";
    }
} else {
    print "No email addresses found.\n";
}