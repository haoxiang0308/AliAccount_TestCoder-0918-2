#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
# Это упрощённое выражение для демонстрации
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример строки для поиска
my $text = 'Контактные данные: john.doe@example.com, jane_smith@test.org, invalid-email, admin@site.co.uk';

# Поиск и вывод найденных email
while ($text =~ /$email_regex/g) {
    print "Найден email: $&\n";
}