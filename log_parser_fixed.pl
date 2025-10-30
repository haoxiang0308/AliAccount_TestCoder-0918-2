#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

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

# 生成随机文件名
sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return $random_name . '.pl';
}

# 主程序
if (@ARGV == 0) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
count_errors_in_log($log_file);

# 保存脚本到随机命名的文件
my $random_filename = generate_random_filename();
my $script_content = <<'EOF';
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
EOF

# 写入随机命名的文件
open(my $out_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";
print $out_fh $script_content;
close($out_fh);

print "\n脚本已保存到随机命名的文件: $random_filename\n";