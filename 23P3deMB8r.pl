my $log_file = $ARGV[0];
my $error_count = 0;
open(my $fh, "<", $log_file) or die "Cannot open $log_file: $!";
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /^\[ERROR\]/) {
        $error_count++;
    }
}
close($fh);
print "Total ERROR entries found: $error_count\n";
