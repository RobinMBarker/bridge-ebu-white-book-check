use strict;

use open ':std', ':utf8';

use WB::PDF;

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

while (<>) {
    for my $dot (/\d+(?:\.\d+){2,}/g) {
        my @d = split /\./, $dot;
        die $dot if @d < 3;
        print "\n****\t$dot\n$_"
          if @d > 4
          or $d[0] > 8
          or ( $d[0] < 8  and ( $d[1] == 0 or $d[1] > 9 ) )
          or ( $d[0] == 8 and $d[1] > 93 )
          or $d[2] == 0
          or $d[2] > 19    # Allow '8.12.15'
          or ( @d == 4 and ( $d[3] == 0 or $d[3] > 11 ) );
    }
}

