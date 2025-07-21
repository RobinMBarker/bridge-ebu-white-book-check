use strict;
use warnings;

use Test::More tests => 6;
use WB;

{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    my $ok = eval { warn "you have been warned"; 1 };
    ok($ok, 'warn did not die');
    like($warn, qr/warn/, 'warn did warn')
}


{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    local @ARGV = qw(warnings);
    my $ok = eval { WB->run; 1 };
    ok($ok, 'warn did not die');
    like($warn, qr/warn/, 'warn did warn')
}

{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    local @ARGV = qw(checkindextest --see t/data/white-book.pdf);
    my $ok = eval { WB->run; 1 };
    ok($ok, 'checkindextest did not die');
    ok($warn, 'checkindextest did warn');
    diag $warn;
}







