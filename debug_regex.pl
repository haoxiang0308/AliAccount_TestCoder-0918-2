#!/usr/bin/perl
use strict;
use warnings;

my $text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: \@. Also valid: admin\@sub.domain.co.uk";

print "Text: $text\n";

# Debug the match step by step
my $regex = qr/([\w][\w\.\-]*)@([\w\-]+(\.[\w\-]+)+)/;
my @matches = $text =~ /$regex/g;

print "Raw matches (in list context): " . join(" | ", @matches) . "\n";

# The full match is implicitly captured, but list context returns captured groups.
# Let's get the full match using global match in scalar context and a while loop
my @full_emails;
while ($text =~ /$regex/g) {
    push @full_emails, "${1}\@${2}"; # Reconstruct the full email from captured groups
}

print "Reconstructed emails: " . join(", ", @full_emails) . "\n";

# Final script using the loop method
my @emails = ();
while ($text =~ /([\w][\w\.\-]*)@([\w\-]+(\.[\w\-]+)+)/g) {
    push @emails, "${1}\@${2}";
}

print "Final found emails: " . join(", ", @emails) . "\n";

my $random_filename = "emails_found_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found emails: " . join(", ", @emails) . "\n";
close $fh;

print "Emails saved to file: $random_filename\n";