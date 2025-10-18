#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $random_string = '';
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Initialize error count hash
my %error_count = ();

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Look for error patterns in the log line
    # Common error patterns: ERROR, Error, error, FAILED, Failed, failed, EXCEPTION, Exception, exception
    if ($line =~ /(ERROR|Error|error|FAILED|Failed|failed|EXCEPTION|Exception|exception)/i) {
        # Extract the specific error type
        if ($line =~ /(ERROR|Error|error|FAILED|Failed|failed|EXCEPTION|Exception|exception):\s*([^\n\r]*)/i) {
            my $error_type = $2;
            $error_type =~ s/^\s+|\s+$//g;  # Trim whitespace
            $error_count{$error_type}++;
        } else {
            # If no specific error type found, use the whole line or a portion as key
            my $error_key = $line;
            # Truncate to first 50 characters to avoid very long keys
            $error_key = substr($error_key, 0, 50) . "..." if length($error_key) > 50;
            $error_count{$error_key}++;
        }
    }
}

close($fh);

# Create a random filename for the output
my $output_file = generate_random_filename();

# Write the results to the output file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Error statistics generated from log file: $log_file\n";
print $out_fh "# Generated on: " . localtime() . "\n\n";
print $out_fh "my \%error_statistics = (\n";

foreach my $error (sort keys %error_count) {
    print $out_fh "    '$error' => $error_count{$error},\n";
}

print $out_fh ");\n\n";
print $out_fh "# Print the statistics\n";
print $out_fh "print \"Error Statistics:\\n\";\n";
print $out_fh "foreach my \$error (sort { \$error_statistics{\$b} <=> \$error_statistics{\$a} } keys \%error_statistics) {\n";
print $out_fh "    print \"\$error: \$error_statistics{\$error}\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Error statistics have been saved to '$output_file'\n";
print "Total unique errors found: " . scalar(keys %error_count) . "\n";

# Print summary to console
print "\nSummary of errors:\n";
foreach my $error (sort { $error_count{$b} <=> $error_count{$a} } keys %error_count) {
    print "$error: $error_count{$error}\n";
}