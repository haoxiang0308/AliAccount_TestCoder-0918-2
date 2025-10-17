# 日志解析脚本

## 简介
这个Perl脚本用于解析日志文件，统计其中的错误次数，并将结果保存到一个随机命名的.pl文件中。

## 功能
- 解析日志文件中的错误信息
- 统计不同类型的错误（error, exception, warning, critical, fatal, fail）
- 生成包含统计结果的Perl脚本文件
- 使用随机名称保存结果文件

## 使用方法
```bash
perl log_parser.pl <日志文件路径>
```

例如：
```bash
perl log_parser.pl sample.log
```

## 输出
- 控制台输出：显示错误统计的摘要信息
- 生成一个随机命名的.pl文件，包含完整的统计结果
- 生成的文件可以直接运行，显示统计详情

## 示例
运行示例：
```
perl log_parser.pl sample.log
```

输出：
```
错误统计已完成，结果保存到: 6XGlzB1Ju2.pl
总错误数: 9
各类型错误统计:
  critical: 1
  error: 4
  exception: 1
  fatal: 1
  warning: 2
```

生成的文件可以直接运行：
```
perl 6XGlzB1Ju2.pl
```