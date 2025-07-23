use strict;
use warnings;
use Pod::Usage;
use Getopt::Long qw(GetOptions :config posix_defaults);

use open ':std', ':utf8';

use WB::PDF;

GetOptions( 'h|help' => \my $help,
            'v|version' => \my $version
) or pod2usage(-input => __FILE__);

pod2usage(-verbose=>2, -input => __FILE__) if $help;
WB->show_version(__FILE__) if $version;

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

__END__//

=head1 NAME

checkdots - report mistakes in dotted number strings in PDF

=head1 USAGE

    wb checkdots -h

    wb checkdots -v

    wb checkdots file.pdf

=cut
