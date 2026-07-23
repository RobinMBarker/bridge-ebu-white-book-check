use strict;
use warnings;
require File::Temp;
use File::Slurp qw(read_file);

use Test::More tests => 10;

{ 
    push @INC, -d 'blib' ? qw(blib/script) :
    do{ require Config;
        $Config::Config{installsitescript} 
    }
}

my $require_ok = eval { require q(checkurl); };

ok( $require_ok, 'checkurl script' ) or diag $@;
diag $INC{checkurl};

my $warning = qr{
    \A (    http s? : // \S+ \s+ 
            ( repeated 
            | 404 \s+ Not \s+ Found 
            | 403 \s+ Forbidden
            )
            \s+
       )+
    \z 
    }msx;

my $outputq = qr{\A
                 (\ *\d+ \s+ http s? : //\S+\n)+
                \z}msx;

close STDOUT;
{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = qw(t/data/blue-book.pdf);
    my $ok = eval { main(); 1 };
    ok($ok, 'checkurl did not die') or BAIL_OUT($@);
    close STDOUT;
    like($warn, $warning, 'checkurl - warning');
    ok( !$output, 'checkurl - no output');
}

{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    open STDOUT, '>', \my $output;
    local @ARGV = qw(-a t/data/blue-book.pdf);
    my $ok = eval { main(); 1 };
    ok($ok, 'checkurl -a - did not die') or BAIL_OUT($@);
    close STDOUT;
    like($warn, $warning, 'checkurl -a - warning');
    like( $output, $outputq, 'checkurl -a - output');
}

{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    my $file = File::Temp->new( SUFFIX => '.txt' )->filename;
    local @ARGV = (qw(-o), $file, qw(t/data/blue-book.pdf));
    my $ok = eval { main(); 1 };
    ok($ok, 'checkurl -o - did not die') or BAIL_OUT($@);
    like($warn, $warning, 'checkurl -o - warning');
    
    my $output;
    $output = read_file($file) if -e $file;
    like( $output, $outputq, 'checkurl -o - output to file');
}
