#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = 'Please contact us at support@example.com or sales@company.org for more information. Invalid: @. Also valid: admin@sub.domain.co.uk';

# Find all email addresses using regex
# The outer parentheses define what is captured by =~ in list context.
# The inner group (?:...) is non-capturing, so only the full match is returned in list context with /g.
my @emails = $text =~ /([\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+)/g;

# Print the results
print "Found emails: @emails\n";

# Exit successfully
exit 0;