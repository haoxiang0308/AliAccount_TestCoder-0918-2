#!/usr/bin/perl
use strict;
use warnings;

my $log_file = '/workspace/sample.log';
my $error_count = 0;

open(my $fh, '<', $log_file) or die "Could not open file '$log_file' $!";

while (my $line = <$fh>) {
    if ($line =~ /ERROR/) {
        $error_count++;
    }
}

close $fh;

print "Total number of errors: $error_count\n";

# Save the result to a file
open(my $out_fh, '>', '/workspace/error_report.txt') or die "Could not open file '/workspace/error_report.txt' $!";
print $out_fh "Total number of errors: $error_count\n";
close $out_fh;