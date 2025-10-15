#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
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

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Hash to store error counts
my %error_counts = ();

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Look for error patterns (case insensitive)
    if ($line =~ /error|exception|critical|fatal|warning/i) {
        # Extract the specific error type
        if ($line =~ /(error|exception|critical|fatal|warning)/i) {
            my $error_type = lc($1);
            $error_counts{$error_type}++;
        }
    }
}

close($fh);

# Print results
print "Error statistics for log file: $log_file\n";
print "=" x 50 . "\n";
for my $error_type (sort keys %error_counts) {
    print ucfirst($error_type) . " count: $error_counts{$error_type}\n";
}

# Calculate total errors
my $total_errors = 0;
$total_errors += $_ for values %error_counts;
print "\nTotal errors found: $total_errors\n";

# Generate a random filename for the saved script
my $random_filename = generate_random_filename();

# Write the script to the random filename
open(my $output_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";

print $output_fh <<'SCRIPT_CONTENT';
#!/usr/bin/perl
use strict;
use warnings;

# This is a generated log parsing script
# It analyzes log files for error occurrences

sub parse_log_file {
    my ($log_file) = @_;
    
    # Hash to store error counts
    my %error_counts = ();
    
    # Open and read the log file
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for error patterns (case insensitive)
        if ($line =~ /error|exception|critical|fatal|warning/i) {
            # Extract the specific error type
            if ($line =~ /(error|exception|critical|fatal|warning)/i) {
                my $error_type = lc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file_path>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Get error counts
my %error_counts = parse_log_file($log_file);

# Print results
print "Error statistics for log file: $log_file\n";
print "=" x 50 . "\n";
for my $error_type (sort keys %error_counts) {
    print ucfirst($error_type) . " count: $error_counts{$error_type}\n";
}

# Calculate total errors
my $total_errors = 0;
$total_errors += $_ for values %error_counts;
print "\nTotal errors found: $total_errors\n";
SCRIPT_CONTENT

close($output_fh);

print "\nGenerated script saved to: $random_filename\n";