#!/usr/bin/perl
use strict;
use warnings;

# 从日志文件统计错误的函数
sub count_errors_in_log {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return (0, 0, 0);
    }
    
    # 检查是否有读取权限
    unless (-r $log_file) {
        print "错误: 没有权限读取文件 '$log_file'!\n";
        return (0, 0, 0);
    }
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 统计不同类型的错误
        if ($line =~ /(?i)(error|exception|fail)/) {
            $error_count++;
        } 
        elsif ($line =~ /(?i)(warning|warn)/) {
            $warning_count++;
        }
        elsif ($line =~ /(?i)(critical|fatal)/) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $critical_count);
}

# 使用示例
if (@ARGV >= 1) {
    my ($errors, $warnings, $criticals) = count_errors_in_log($ARGV[0]);
    print "统计结果:\n";
    print "错误 (Error/Exception/Fail): $errors\n";
    print "警告 (Warning): $warnings\n";
    print "严重错误 (Critical/Fatal): $criticals\n";
} else {
    print "用法: $0 <日志文件路径>\n";
}

