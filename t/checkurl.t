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

{
    my $warn;
    local $SIG{__WARN__} = sub { $warn .= $_[0] };
    my $file = File::Temp->new( SUFFIX => '.txt' )->filename;
    local @ARGV = (qw(-o), $file, qw(t/data/blue-book.pdf));
    my $ok = eval { main(); 1 };
    ok($ok, 'checkurl -o - did not die') or diag $@;
    like($warn, qr{\A http s? : // \S+ \s+ 
                    repeated \s+\z}msx,
                'checkurl -o - warning');
    
    my $output;
    $output = read_file($file) if -e $file;
    like( $output, qr{\A
        (\ *\d+ \s+ http s? : //\S+\n){4}
            \z}masx,
            'checkurl -o - output to file');
}
