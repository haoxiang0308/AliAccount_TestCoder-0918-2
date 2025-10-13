#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = "Contact us at support\@example.com or sales\@company.org for more info. You can also reach john.doe+newsletter\@personal-site.net.";

# Regular expression to find emails
my @emails = $text =~ /[\w\.\-]+\@[\w\.\-]+\.\w+/g;

# Print found emails
if (@emails) {
    print "Found the following email addresses:\n";
    foreach my $email (@emails) {
        print " - $email\n";
    }
} else {
    print "No email addresses found.\n";
}
