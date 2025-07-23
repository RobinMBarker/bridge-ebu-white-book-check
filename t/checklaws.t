use strict;
use warnings;
use Test::More;
use WB;

plan tests => 2;

close STDOUT;
for my $app (qw(checklaws)) {
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = ($app, qw(--laws t/data/white-book.txt));
    my $ok = eval { WB->run; 1 };
    ok($ok, $app.' did not die');
    ok(!$warn, $app.' no warnings');
    diag $warn if $warn;
    close STDOUT;
}

