#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file, $error_pattern) = @_;
    my %error_counts = ();
    my $total_errors = 0;
    my @full_error_lines = (); # Store complete error lines for detailed analysis
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines matching the error pattern (default is ERROR)
        if ($line =~ /$error_pattern/i) {
            $total_errors++;
            push @full_error_lines, $line;
            
            # Extract the specific error message (everything after the error indicator)
            if ($line =~ /$error_pattern\s+(.+)/i) {
                my $error_msg = $1;
                $error_counts{$error_msg}++;
            } else {
                $error_counts{"Unknown $error_pattern Pattern"}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors, \@full_error_lines);
}

# Function to write results to file
sub write_results_to_file {
    my ($filename, $log_file, $error_counts_ref, $total_errors, $full_error_lines_ref, $pattern) = @_;
    
    my %error_counts = %$error_counts_ref;
    my @full_error_lines = @$full_error_lines_ref;
    
    open(my $out_fh, '>', $filename) or die "Could not create output file '$filename': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# Log Analysis Results\n";
    print $out_fh "# Generated from log file: $log_file\n";
    print $out_fh "# Search Pattern: $pattern\n";
    print $out_fh "\n";
    print $out_fh "# Total Errors Found: $total_errors\n";
    print $out_fh "\n";
    print $out_fh "# Error Details:\n";

    foreach my $error_msg (sort keys %error_counts) {
        print $out_fh "# $error_counts{$error_msg} occurrence(s): $error_msg\n";
    }

    print $out_fh "\n# Full Error Lines:\n";
    for my $i (0..$#full_error_lines) {
        print $out_fh "# Line " . ($i+1) . ": $full_error_lines[$i]\n";
    }

    print $out_fh "\n# End of analysis\n";
    close($out_fh);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [error_pattern]\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    print "Example with custom pattern: $0 /path/to/your/logfile.log CRITICAL\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || "ERROR";  # Default to "ERROR" if no pattern provided

# Check if the log file exists
unless (-e $log_file) {
    die "Log file '$log_file' does not exist!\n";
}

print "Parsing log file: $log_file\n";
print "Searching for pattern: $error_pattern\n";

# Parse the log file
my ($error_counts_ref, $total_errors, $full_error_lines_ref) = parse_log_file($log_file, $error_pattern);

# Generate random filename
my $random_filename = generate_random_filename();

# Write the results to the random-named file
write_results_to_file($random_filename, $log_file, $error_counts_ref, $total_errors, $full_error_lines_ref, $error_pattern);

print "Log analysis completed!\n";
print "Results saved to: $random_filename\n";
print "Total errors found: $total_errors\n";

# Print a summary to console
print "\nError Summary:\n";
foreach my $error_msg (sort keys %$error_counts_ref) {
    print "$error_counts_ref->{$error_msg}: $error_msg\n";
}

print "\nFull error lines found:\n";
for my $line (@$full_error_lines_ref) {
    print "  $line\n";
}