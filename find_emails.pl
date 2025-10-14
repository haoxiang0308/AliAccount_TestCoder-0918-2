#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@shop.org for more information. You can also reach admin\@test.net.";

# Regular expression to find email addresses
# This regex looks for:
# - A sequence of word characters, dots, or hyphens
# - Followed by an '@' symbol
# - Followed by a sequence of word characters or hyphens
# - Followed by a dot and another sequence of word characters or hyphens
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)/g;

print "Found emails: @emails\n";

# Save the found emails to a file
my $filename = "emails_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $filename) or die "Could not open file '$filename' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close $fh;

print "Emails saved to '$filename'\n";
