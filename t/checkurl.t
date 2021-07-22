use strict;
use Test::More tests => 1;
use File::Temp ();
use Text::CSV 2 qw(csv);

BEGIN { 
    push @INC, -d 'blib' ? qw(blib/script) :
    do{ require Config;
        $Config::Config{installsitescript} 
    }
}

my $require_ok = eval { require q(checkurl); };

ok( $require_ok, 'checkurl script' );
diag $INC{checkurl};

