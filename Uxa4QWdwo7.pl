#!/usr/bin/perl
use strict;
use warnings;

# 统计错误的脚本
sub count_errors_in_log {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取文件
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含错误关键字（不区分大小写）
        if ($line =~ /error|exception|critical|fatal|failed/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # 输出结果
    print "在日志文件 '$log_file' 中找到 $error_count 个错误\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $i (0..$#error_lines) {
            printf "%d. %s\n", ($i+1), $error_lines[$i];
        }
    }
}

# 主程序
if (@ARGV == 0) {
    print "用法: perl $0 <日志文件路径>\n";
    print "示例: perl $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
count_errors_in_log($log_file);
