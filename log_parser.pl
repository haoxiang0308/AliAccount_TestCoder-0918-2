#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_name {
    my $chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    my $name = '';
    for (1..10) {
        $name .= substr($chars, int(rand(length($chars))), 1);
    }
    return $name . '.pl';
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [output_file]\n";
    print "If output_file is not provided, a random name will be generated\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open '$log_file': $!";

my $error_count = 0;
my $warning_count = 0;
my $info_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # Count different types of log entries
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

# Print results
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

# Determine output file name
my $output_file;
if (@ARGV >= 2) {
    $output_file = $ARGV[1];
} else {
    $output_file = generate_random_name();
    print "\nGenerating script with random name: $output_file\n";
}

# Create the Perl script that contains this functionality
my $script_content = <<'EOF';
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
EOF

# Write the script to the output file
open(my $out_fh, '>', $output_file) or die "Cannot create '$output_file': $!";
print $out_fh $script_content;
close($out_fh);

print "\nScript saved to: $output_file\n";
print "This script can be used to analyze other log files by running: perl $output_file <log_file>\n";

# Helper function for min
sub min {
    my ($a, $b) = @_;
    return $a < $b ? $a : $b;
}