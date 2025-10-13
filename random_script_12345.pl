#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at admin\@example.com or support\@my-domain.org for assistance. You can also reach out to user.name+tag\@sub.domain.co.uk.";

# Regular expression to find email addresses
# This regex looks for:
# - One or more word characters, dots, or hyphens before the @
# - The @ symbol
# - One or more word characters or hyphens for the domain name
# - A dot followed by one or more word characters or hyphens for the TLD
# The parentheses create a capturing group, which only returns the part inside the ()
# To capture the whole email, we remove the parentheses from the TLD part and include it in the match
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print " - $email\n";
}
