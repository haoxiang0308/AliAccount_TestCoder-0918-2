#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Regular expression to match email addresses
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}