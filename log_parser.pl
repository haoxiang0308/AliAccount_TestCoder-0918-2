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
    my ($log_file) = @_;
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing ERROR
        if ($line =~ /ERROR/) {
            $total_errors++;
            
            # Extract the specific error message (everything after "ERROR")
            if ($line =~ /ERROR\s+(.+)/) {
                my $error_msg = $1;
                $error_counts{$error_msg}++;
            } else {
                $error_counts{"Unknown Error"}++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    die "Log file '$log_file' does not exist!\n";
}

print "Parsing log file: $log_file\n";

# Parse the log file
my ($error_counts_ref, $total_errors) = parse_log_file($log_file);
my %error_counts = %$error_counts_ref;

# Generate random filename
my $random_filename = generate_random_filename();

# Write the results to the random-named file
open(my $out_fh, '>', $random_filename) or die "Could not create output file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n";
print $out_fh "\n";
print $out_fh "# Total Errors Found: $total_errors\n";
print $out_fh "\n";
print $out_fh "# Error Details:\n";

foreach my $error_msg (sort keys %error_counts) {
    print $out_fh "# $error_counts{$error_msg} occurrence(s): $error_msg\n";
}

print $out_fh "\n# End of analysis\n";

close($out_fh);

print "Log analysis completed!\n";
print "Results saved to: $random_filename\n";
print "Total errors found: $total_errors\n";

# Print a summary to console
print "\nError Summary:\n";
foreach my $error_msg (sort keys %error_counts) {
    print "$error_counts{$error_msg}: $error_msg\n";
}