use strict;
use WB::PDF;
use charnames ();

use open ':std', ':utf8';

my @seen;

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

while (<>) {
    for my $ch (/[^\x00-\x7F]/g) {
        $seen[ ord $ch ]++;
    }
}

for my $o ( 0 .. $#seen ) {
    next unless $seen[$o];
    my $u = chr $o;
    printf "%4d\t%s\t%#x\t%s\n",
      $seen[$o],
      $u, $o,
      ( charnames::viacode( ord $u ) // 'not defined' );
}
