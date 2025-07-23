use strict;
use warnings;

use Test::More;
use WB;

plan tests => 3;

close STDOUT;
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




