#!/usr/bin/perl
# Error statistics generated from log file: sample.log
# Generated on: Sat Oct 18 20:14:42 2025

my %error_statistics = (
    '2023-10-01 10:01:00 ERROR Database connection fail...' => 1,
    '2023-10-01 10:03:00 ERROR Failed to process reques...' => 1,
    '2023-10-01 10:05:00 EXCEPTION NullPointerException...' => 1,
    '2023-10-01 10:06:00 ERROR Database connection fail...' => 1,
    '2023-10-01 10:08:00 FAILED to send email' => 1,
    '2023-10-01 10:10:00 Exception in thread' => 1,
    'Invalid input' => 1,
);

# Print the statistics
print "Error Statistics:\n";
foreach my $error (sort { $error_statistics{$b} <=> $error_statistics{$a} } keys %error_statistics) {
    print "$error: $error_statistics{$error}\n";
}
