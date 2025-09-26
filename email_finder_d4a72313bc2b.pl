#!/usr/bin/perl
use strict;
use warnings;

# Пример текста с email-адресами
my $text = "Contact us at support\@example.com or sales\@company.org for more info. Invalid: @.com, Valid: user.name+tag\@domain.co.uk";

# Используем while для поиска всех email-адресов
my @emails;
while ($text =~ /([\w\.\-]+@[\w\-]+(\.[\w\-]+)+)/g) {
    push @emails, $1; # $1 содержит первое совпадение скобочной группы
}

print "Found emails: @emails\n";
