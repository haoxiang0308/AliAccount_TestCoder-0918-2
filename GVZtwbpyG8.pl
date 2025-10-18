#!/usr/bin/perl
# Error statistics generated from log file: test_log.log
# Generated on: Sat Oct 18 20:14:51 2025

my %error_statistics = (
    '2023-10-01 12:04:00 ERROR Failed to process reques...' => 1,
    '2023-10-01 12:05:00 EXCEPTION NullPointerException...' => 1,
    '2023-10-01 12:07:00 FAILED to send notification' => 1,
    '2023-10-01 12:08:00 ERROR Invalid user credentials' => 1,
    'Connection timeout' => 3,
    'File not found' => 1,
    'Out of memory' => 1,
);

# Print the statistics
print "Error Statistics:\n";
foreach my $error (sort { $error_statistics{$b} <=> $error_statistics{$a} } keys %error_statistics) {
    print "$error: $error_statistics{$error}\n";
}
