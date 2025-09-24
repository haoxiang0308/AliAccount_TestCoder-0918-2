#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. Invalid: \@. Also try admin\@sub.domain.co.uk";

# Регулярное выражение для поиска email
my @emails = $text =~ /\b[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+\b/g;

# Вывод найденных email
print "Found emails: @emails\n";

# Генерация случайного имени файла
my $random_name = "email_results_" . int(rand(10000)) . ".txt";

# Сохранение результатов в файл со случайным именем
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";
print $fh "Found emails: @emails\n";
close $fh;

print "Results saved to $random_name\n";