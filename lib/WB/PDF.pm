package WB::PDF;
use strict;
use warnings; 

$ENV{PATH} .= 'C:\Program Files (x86)\PDFtk Server\bin;';

sub pdftotext {
    for my $file (@ARGV) {
        if( $file =~ m{\. pdf \z}msx ) {
            $file = qq{pdftotext -raw "$file" - |};
        }
    }
}

1;


