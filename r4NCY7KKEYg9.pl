#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses in a string using regex
sub find_emails {
    my $text = shift;
    my @emails;
    
    # Regular expression to match email addresses
    # This pattern looks for: username@domain.tld
    while ($text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g) {
        push @emails, $1;
    }
    
    return @emails;
}

# Example usage
my $sample_text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@university.edu';

my @found_emails = find_emails($sample_text);

print "Found " . scalar(@found_emails) . " email addresses:\n";
foreach my $email (@found_emails) {
    print "- $email\n";
}

# If you want to search in a file instead, uncomment the following code:
=begin comment
if (@ARGV) {
    my $filename = $ARGV[0];
    open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";
    my $content = do { local $/; <$fh> };
    close($fh);
    
    my @file_emails = find_emails($content);
    print "Emails found in file '$filename':\n";
    foreach my $email (@file_emails) {
        print "- $email\n";
    }
} else {
    print "Usage: $0 <filename> (to search in a file)\n";
}
=end comment