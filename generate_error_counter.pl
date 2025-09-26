#!/usr/bin/perl
use strict;
use warnings;

# Define input log file and output script pattern
my $log_file = '/workspace/error.log';
my $output_pattern = '/workspace/' . int(rand(100000)) . '.pl';

# Count errors in the log file
open my $fh, '<', $log_file or die "Cannot open log file $log_file: $!";
my $count = 0;
while (<$fh>) {
    $count++ if /ERROR/;
}
close $fh;

# Create the new Perl script with the count embedded
open my $out_fh, '>', $output_pattern or die "Cannot create output file $output_pattern: $!";
print $out_fh <<EOF;
#!/usr/bin/perl
use strict;
use warnings;

# This script was generated to report the number of errors found in a log file.
# The log file was found to contain $count error(s).

my \$error_count = $count;
print 'Total errors found in the log: ' . \$error_count . "\\n";
EOF

close $out_fh;

print "Generated error counting script: $output_pattern\n";
print "The script will report $count errors when run.\n";