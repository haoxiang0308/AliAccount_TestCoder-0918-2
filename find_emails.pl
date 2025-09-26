#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: \@. Also valid: admin\@sub.domain.co.uk";

# Find all email addresses using a regular expression
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)+/g;

# Print the found emails
print "Found emails: " . join(", ", @emails) . "\n";

# Write the found emails to a file with a random name
my $random_filename = "emails_found_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found emails: " . join(", ", @emails) . "\n";
close $fh;

print "Emails saved to file: $random_filename\n";