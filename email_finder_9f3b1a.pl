#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using a regular expression.

my $sample_text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: @. @..";

# Regular expression to match emails:
# [\w\.\-]+ : matches one or more word characters (letters, digits, underscore), dots, or hyphens for the local part.
# @         : matches the literal '@' symbol.
# [\w\.\-]+ : matches one or more word characters, dots, or hyphens for the domain name.
# \.        : matches the literal dot before the TLD.
# [a-zA-Z]{2,} : matches at least two letters for the top-level domain.
my @found_emails = $sample_text =~ /[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,}/g;

print "Found emails:\n";
foreach my $email (@found_emails) {
    print "  - $email\n";
}

# Optionally, you can read text from STDIN or a file argument.
# Example for reading from a file specified as the first argument:
# if (@ARGV && -r $ARGV[0]) {
#     open my $fh, '<', $ARGV[0] or die "Cannot open $ARGV[0]: $!";
#     my $text = do { local $/; <$fh> };
#     close $fh;
#     my @emails_from_file = $text =~ /[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,}/g;
#     print "\nEmails found in file $ARGV[0]:\n";
#     print map { "  - $_\n" } @emails_from_file;
# }
