#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主程序
print "日志文件错误统计脚本\n";
print "此脚本将解析日志文件并统计错误次数\n\n";

# 检查是否提供了日志文件参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 检查是否有读取权限
unless (-r $log_file) {
    print "错误: 没有权限读取文件 '$log_file'!\n";
    exit 1;
}

print "正在解析日志文件: $log_file\n";

# 统计错误数量
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# 打开并读取日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # 统计不同类型的错误
    if ($line =~ /(?i)(error|exception|fail)/) {
        $error_count++;
        push @error_lines, $line;
    } 
    elsif ($line =~ /(?i)(warning|warn)/) {
        $warning_count++;
    }
    elsif ($line =~ /(?i)(critical|fatal)/) {
        $critical_count++;
    }
}

close($fh);

print "\n统计结果:\n";
print "错误 (Error/Exception/Fail): $error_count\n";
print "警告 (Warning): $warning_count\n";
print "严重错误 (Critical/Fatal): $critical_count\n";

# 生成随机命名的输出文件
my $output_file = generate_random_name();
print "\n生成包含统计逻辑的Perl脚本: $output_file\n";

# 创建包含统计逻辑的输出文件
open(my $out_fh, '>', $output_file) or die "无法创建文件 '$output_file': $!";

print $out_fh <<'EOF';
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

EOF

close($out_fh);

print "脚本已保存到: $output_file\n";
print "\n您可以使用以下命令运行生成的脚本:\n";
print "perl $output_file <日志文件路径>\n";