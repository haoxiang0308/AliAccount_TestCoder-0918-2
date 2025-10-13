#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided
die "Usage: $0 <filename>\n" unless @ARGV;

my $filename = shift @ARGV;
open my $fh, '<', $filename or die "Cannot open file '$filename': $!\n";

my %word_count;
while (my $line = <$fh>) {
    chomp $line;
    # Convert to lowercase and split into words (alphanumeric characters)
    my @words = split /\W+/, lc($line);
    foreach my $word (@words) {
        # Skip empty strings
        if ($word) {
            $word_count{$word}++;
        }
    }
}

close $fh;

# Print the word counts
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}