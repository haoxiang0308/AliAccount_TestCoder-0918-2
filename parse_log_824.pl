#!/usr/bin/perl
use strict;
use warnings;

my $log_file = "/workspace/access.log";
my $error_count = 0;

open my $fh, "<", $log_file or die "Cannot open $log_file: $!";
while (my $line = <$fh>) {
    if ($line =~ /\[error\]/) {
        $error_count++;
    }
}
close $fh;

print "Total errors found: $error_count\n";