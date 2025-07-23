use strict;
use warnings;
use Pod::Usage;
use Getopt::Long qw(GetOptions :config posix_defaults);
use WB::PDF;

use charnames ();
use open ':std', ':utf8';

GetOptions( 'h|help' => \my $help,
            'v|version' => \my $version
) or pod2usage(-input => __FILE__);

pod2usage(-verbose=>2, -input => __FILE__) if $help;
WB->show_version(__FILE__) if $version;

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

my @seen;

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

1;

__END__

=head1 NAME

nonascii - report nonascii code points in PDF file

=head1 USAGE

    wb nonascii -h

    wb nonascii -v

    wb nonascii file.pdf

=cut
