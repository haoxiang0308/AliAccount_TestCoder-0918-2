#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];
my %word_count;

# Open and read the file
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

while (my $line = <$fh>) {
    chomp $line;
    # Split line into words based on whitespace
    my @words = split /\s+/, $line;

    for my $word (@words) {
        # Basic sanitization: remove leading/trailing non-word characters
        $word =~ s/^\W+|\W+$//g;
        # Convert to lowercase for case-insensitive counting
        $word = lc($word);
        # Only count non-empty words
        if ($word) {
            $word_count{$word}++;
        }
    }
}

close($fh);

# Print the word counts
for my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}