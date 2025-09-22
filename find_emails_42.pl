#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. 
You can also reach John at john.doe\@mail.net or write to feedback\@test-site.com.";

# Regular expression to match email addresses
my @emails = ($text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g);

# Print found email addresses
print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}