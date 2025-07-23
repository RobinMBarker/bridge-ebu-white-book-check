use strict;
use warnings;
use Test::More;
use WB;

# no subs
my @Apps = qw( checkacro checkdots nonascii);
plan tests => 4 + 2 * scalar @Apps;

close STDOUT;
for my $app (@Apps) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(t/data/white-book.pdf));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    close STDOUT;
    ok(!$warn, "$app did not warn");
    diag "$app: warn\n$warn" if $warn;
}

for my $app (q(checkindex)) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(t/data/white-book.pdf));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    close STDOUT;
    ok(!$warn, "$app did not warn");
    diag "$app: warn\n$warn" if $warn;
}


for my $app (q(checkseq)) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(t/data/white-book.pdf));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    close STDOUT;
    my @wrongs = ($warn =~ m(^Wrong\b)msxg);
    is(scalar @wrongs, 2, "$app did warn") or diag $warn;
}
