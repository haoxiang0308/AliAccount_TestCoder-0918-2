#!/usr/bin/perl
# 错误统计结果
# 从日志文件: /workspace/sample.log

my $total_errors = 9;
my %error_count = (
    'critical' => 1,
    'error' => 4,
    'exception' => 1,
    'fatal' => 1,
    'warning' => 2,
);

# 打印统计结果
print "日志文件: /workspace/sample.log\n";
print "总错误数: $total_errors\n";
print "错误类型统计:\n";
foreach my $type (sort keys %error_count) {
    print "  $type: $error_count{$type}\n";
}
