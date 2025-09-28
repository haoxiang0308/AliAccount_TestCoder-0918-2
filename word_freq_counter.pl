#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided
die "Usage: $0 <filename>\n" unless @ARGV;

my $filename = shift @ARGV;

# Open the file for reading
open my $fh, '<', $filename or die "Cannot open file '$filename': $!\n";

my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # Words are defined as sequences of alphanumeric characters
    for my $word (split /\W+/, lc $line) {
        next if $word eq ''; # Skip empty strings
        $word_count{$word}++;
    }
}

close $fh;

# Print the word counts
for my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}
