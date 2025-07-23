use strict;
use warnings;
require File::Temp;
use File::Slurp qw(read_file);

use Test::More;
use WB;

my @Apps = qw(
    checkacro
    checkdots
    checkindex
    checkseq
    nonascii
);
plan tests => 4 + @Apps;

close STDOUT;
for my $app (@Apps) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(t/data/white-book.pdf));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    close STDOUT;
    diag "$app: warn\n$warn" if $warn;
}

for my $app (qw(checklaws)) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(--laws t/data/white-book.txt));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    close STDOUT;
}

for my $app (qw(checkseq)) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(t/data/white-book.txt));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    ok(!$warn, $app.' no warnings');
    diag $warn if $warn;
    close STDOUT;
    unlike( $output, qr{^Wrong}ms, $app. " not Wrong");
}




