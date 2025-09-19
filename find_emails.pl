#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing potential email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. 
Invalid emails like \@invalid.com or test\@.com should not match.
Another valid one is user+tag\@domain.co.uk.";

# Regular expression to match email addresses
# This is a simplified version for demonstration
my $email_regex = qr/[\w.+%-]+\@[\w.-]+\.[a-zA-Z]{2,}/;

print "Searching for email addresses...\n";

# Find all matches
while ($text =~ /($email_regex)/g) {
    print "Found email: $1\n";
}

print "Search complete.\n";