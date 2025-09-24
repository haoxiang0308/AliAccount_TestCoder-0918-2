#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach john.doe+newsletter\@personal.net.";

# Regular expression to find email addresses
# This regex looks for:
# - One or more word characters, dots, or hyphens
# - Followed by an @ symbol
# - Followed by one or more word characters, dots, or hyphens
# - Followed by a dot and one or more word characters
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;

# Print the found email addresses
print "Found emails: @emails\n";

# Example of how to use it with input from STDIN:
# while (my $line = <STDIN>) {
#     chomp $line;
#     my @line_emails = $line =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;
#     print "Emails in line: @line_emails\n" if @line_emails;
# }