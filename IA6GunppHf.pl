#!/usr/bin/perl
use strict;
use warnings;

# This script counts errors in a log file
sub count_errors_in_log {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        } elsif ($line =~ /info|INFO|Info/i) {
            $info_count++;
        }
    }
    
    close($fh);
    
    print "Log file analysis results:\n";
    print "Errors found: $error_count\n";
    print "Warnings found: $warning_count\n";
    print "Info messages found: $info_count\n";
    
    if (@error_lines > 0) {
        print "\nFirst few error lines:\n";
        for my $i (0..min(4, $#error_lines)) {
            print "$error_lines[$i]\n";
        }
        if (@error_lines > 5) {
            print "... and " . (@error_lines - 5) . " more error lines\n";
        }
    }
}

# Helper function for min
sub min {
    my ($a, $b) = @_;
    return $a < $b ? $a : $b;
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

count_errors_in_log($ARGV[0]);
