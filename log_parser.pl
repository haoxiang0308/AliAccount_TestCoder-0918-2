#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    $random_string .= $chars[rand @chars] for 1..$length;
    return $random_string . ".pl";
}

# Main script
my $log_file = $ARGV[0];
if (!$log_file) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Count errors in the log file
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;

open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Check for different types of error indicators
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

# Print the results
print "Log file analysis results:\n";
print "--------------------------\n";
print "File: $log_file\n";
print "Errors found: $error_count\n";
print "Warnings found: $warning_count\n";
print "Critical issues found: $critical_count\n";
print "Total issues found: " . ($error_count + $warning_count + $critical_count) . "\n";

# Generate a random filename for the script
my $random_filename = generate_random_filename();

# Create a new script with the analysis logic
open(my $out_fh, '>', $random_filename) or die "Cannot create file '$random_filename': $!";

print $out_fh <<'SCRIPT_EOF';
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
SCRIPT_EOF

close($out_fh);

print "\nA new script has been created: $random_filename\n";
print "This script can be used to analyze log files in the future.\n";

# Make the new script executable
chmod 0755, $random_filename;