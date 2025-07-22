package WB::PDF;
use strict;
use warnings; 
use parent q(WB);

$ENV{PATH} .= 'C:\Program Files (x86)\PDFtk Server\bin;';

sub pdftotext {
    for my $file (@ARGV) {
        if( $file =~ m{\. pdf \z}msx ) {
            $file = qq{pdftotext -raw "$file" - |};
        }
    }
}

1;

__END__
:
=head1 NAME

WB::PDF - extension to convert PDF on command line to text

=head1 USAGE 

    use WB::PDF;
    @ARGV = map {glob} @ARGV
    WB::PDF->pdftotext;

=head1 DESCRIPTION

Method C<podtotext> replaces each PDF file in <@ARGV>
with a pipe C<pdftotext -raw>, to create plain text.

=head2 SEE ALSO

    pdftk   PDF toolkit

=head1 AUTHOR

Robin Barker r.m.barker@btinternet.com

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2025 by Robin Barker

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.32.1 or,
at your option, any later version of Perl 5 you may have available.


=cut

