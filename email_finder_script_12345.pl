#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Example text with email addresses
my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @invalid.com, Valid: user.name+tag@domain.co.uk';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# You can also search in a file by uncommenting the following code:
# open(my $fh, '<', 'input.txt') or die "Could not open file: $!";
# my $content = do { local $/; <$fh> };
# close($fh);
# my @file_emails = $content =~ /$email_regex/g;
# print "\nEmails found in file:\n";
# foreach my $email (@file_emails) {
#     print "- $email\n";
# }