#!/usr/bin/perl
use strict;
use warnings;

# Get filename from command line argument or default to 'input.txt'
my $filename = $ARGV[0] // "input.txt";

# Open the file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!\n";

# Hash to store word counts
my %word_count;

# Read the file line by line
while (my $row = <$fh>) {
    chomp $row;
    # Convert to lowercase
    $row =~ tr/A-Z/a-z/;
    # Extract words (sequences of word characters)
    my @words = $row =~ /\w+/g;
    # Count each word
    foreach my $word (@words) {
        $word_count{$word}++;
    }
}

# Close the file handle
close $fh;

# Print the word counts, sorted alphabetically
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}