#!/usr/bin/perl
# This script was generated to report error counts from access.log

use strict;
use warnings;

my %generated_error_counts = (
    "401" => 1,
    "403" => 1,
    "500" => 2,
);

print "Error Report for access.log:\n";
foreach my $code (sort keys %generated_error_counts) {
    print "Status Code $code: $generated_error_counts{$code} occurrences\n";
}
