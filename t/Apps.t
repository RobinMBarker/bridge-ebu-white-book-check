use strict;
use warnings;
use Test::More;
use WB;

my @Apps = qw(
    checkacro
    checkdots
    checkindex
    checkseq
    nonascii
);
plan tests => scalar @Apps;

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

