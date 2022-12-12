use strict;
use Test::More tests => 7;

BEGIN { 
    push @INC, -d 'blib' ? qw(blib/script) :
    do{ require Config;
        $Config::Config{installsitescript} 
    }
}

my $require_ok = eval { require q(checkurl); };

ok( $require_ok, 'checkurl script' ) or diag $@;
diag $INC{checkurl};

close STDOUT;
{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = qw(t/data/blue-book.pdf);
    my $ok = eval { main(); 1 };
    ok($ok, 'checkurl did not die') or diag $@;
    close STDOUT;
    like($warn, qr{\A http s? : // \S+ \s+ 
                    repeated \s+\z}msx,
                'checkurl - warning');
    ok( !$output, 'checkurl - no output');
}

{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = qw(-a t/data/blue-book.pdf);
    my $ok = eval { main(); 1 };
    ok($ok, 'checkurl -a - did not die') or diag $@;
    close STDOUT;
    like($warn, qr{\A http s? : // \S+ \s+ 
                    repeated \s+\z}msx,
                'checkurl -a - warning');
    like( $output, qr{\A
        (\ *\d+ \s+ http s? : //\S+\n){4}
            \z}masx,
            'checkurl -a - output');
}
