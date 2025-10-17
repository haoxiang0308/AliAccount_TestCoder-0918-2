#!/usr/bin/perl
use strict;
use warnings;

# This is an auto-generated script for log parsing
# It counts errors, warnings, and critical issues in a log file

sub count_log_issues {
    my ($log_file) = @_;
    
    if (!$log_file) {
        print "Usage: perl $0 <log_file_path>\n";
        exit 1;
    }
    
    if (!-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        exit 1;
    }
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
        }
        if ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        }
        if ($line =~ /critical|CRITICAL|Critical/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    print "Log file analysis results:\n";
    print "--------------------------\n";
    print "File: $log_file\n";
    print "Errors found: $error_count\n";
    print "Warnings found: $warning_count\n";
    print "Critical issues found: $critical_count\n";
    print "Total issues found: " . ($error_count + $warning_count + $critical_count) . "\n";
    
    return ($error_count, $warning_count, $critical_count);
}

# Main execution
my $log_file = $ARGV[0];
count_log_issues($log_file);
