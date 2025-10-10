#!/usr/bin/perl
use strict;
use warnings;

# Check for command line argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

open my $fh, '<', $filename or die "Could not open file '$filename': $!";

my %word_count;

while (my $line = <$fh>) {
    chomp $line;
    # Convert to lowercase and split into words (non-word characters as delimiters)
    for my $word (split /\W+/, lc $line) {
        # Skip empty strings that might result from the split
        next if $word eq '';
        $word_count{$word}++;
    }
}

close $fh;

# Print the results
for my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}