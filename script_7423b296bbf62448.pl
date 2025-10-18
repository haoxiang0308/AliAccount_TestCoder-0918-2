#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text to search for emails (you can replace this with reading from a file)
my $text = 'Contact us at support@example.com or sales@company.org for more information. Also reach out to admin@test-site.co.uk';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Optionally, save the found emails to a file
if (@emails) {
    open(my $fh, '>', 'found_emails.txt') or die "Could not open file 'found_emails.txt' $!";
    foreach my $email (@emails) {
        print $fh "$email\n";
    }
    close($fh);
    print "\nEmail addresses saved to found_emails.txt\n";
} else {
    print "\nNo email addresses found.\n";
}