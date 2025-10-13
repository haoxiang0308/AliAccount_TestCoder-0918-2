#!/usr/bin/perl
use strict;
use warnings;

# Define the log file path
my $log_file = '/workspace/error.log';

# Initialize a counter for errors
my $error_count = 0;

# Open the log file for reading
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

# Read the file line by line
while (my $line = <$fh>) {
    chomp $line;
    # Check if the line contains the word 'ERROR'
    if ($line =~ /\[ERROR\]/) {
        $error_count++;
    }
}

# Close the file handle
close($fh);

# Print the final count
print "Total errors found: $error_count\n";