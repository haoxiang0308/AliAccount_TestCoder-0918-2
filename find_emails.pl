#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe@university.edu for more info.';

# Regular expression to match emails
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}