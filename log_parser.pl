#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 主程序
print "日志错误统计脚本生成器\n";

# 检查是否提供了日志文件路径
if (@ARGV < 1) {
    print "用法: $0 <log_file_path> [error_pattern]\n";
    print "示例: $0 /path/to/logfile.log\n";
    print "      $0 /path/to/logfile.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|Failed';  # 默认错误模式

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件进行读取
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误数量
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

print "在日志文件 '$log_file' 中找到 $error_count 个错误匹配项\n";

# 生成随机文件名
my $random_filename = generate_random_filename();
print "生成的随机文件名: $random_filename\n";

# 创建包含错误统计的脚本
open(my $output_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";

print $output_fh <<EOF;
#!/usr/bin/perl
use strict;
use warnings;

# 这是一个自动生成的Perl脚本，用于显示日志错误统计结果

print "日志错误统计结果\\n";
print "=" x 30 . "\\n";
print "日志文件: $log_file\\n";
print "错误模式: $error_pattern\\n";
print "错误总数: $error_count\\n";
print "=" x 30 . "\\n";

if ($error_count > 0) {
    print "错误详情:\\n";
    my \@error_lines = (
EOF

# 添加错误行到脚本中
foreach my $line (@error_lines) {
    # 转义引号和反斜杠，以便在Perl字符串中正确显示
    $line =~ s/\\/\\\\/g;
    $line =~ s/"/\\"/g;
    print $output_fh "        \"$line\",\n";
}

print $output_fh <<EOF;
    );
    
    for my \$i (0 .. \$#error_lines) {
        print sprintf("%3d: %s\\n", \$i+1, \$error_lines[\$i]);
    }
} else {
    print "没有发现错误。\\n";
}

print "\\n脚本生成时间: " . localtime() . "\\n";
EOF

close($output_fh);

# 设置生成的脚本为可执行
chmod 0755, $random_filename;

print "统计结果已保存到文件: $random_filename\n";
print "可以使用 'perl $random_filename' 命令运行生成的脚本查看详细结果\n";