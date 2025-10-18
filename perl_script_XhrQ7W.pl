#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример текста для поиска
my $text = "Контактные email: john.doe@example.com, jane_smith@test.org и invalid@.com";

# Поиск и вывод найденных email-адресов
my @emails = $text =~ /($email_regex)/g;
print "Найденные email-адреса:\n";
foreach my $email (@emails) {
    print "$email\n";
}