package WB;

use 5.008;
use strict;
use warnings;

our $VERSION = '1.00';  

sub run {
    my $cmd = shift(@ARGV);
    my $path = 'WB/App/' . $cmd . '.pl';
    do $path;
    die "$cmd not found" unless $INC{$path};
    die $@ if $@;
}

sub show_version {
    my($pack, $file) = @_;
    $file //= $0;
    print $file . 
            ": package " . $pack . 
            ": version ". $pack->VERSION . "\n\n";
    exit;
}

1;
        
__END__

=head1 NAME

WB - Perl extension for checking white-book.pdf and other PDF

=head1 USAGE 

    checkurl [options] file.pdf
    wb checkacro [options] white-book.pdf
    wb checkdots [options] white-book.pdf
    wb checkindex [options] white-book.pdf
    wb checklaws [options] white-book.pdf
    wb checkseq  [options] white-book.pdf
    wb nonascii  [options] white-book.pdf

=head1 DESCRIPTION

The package provides C<checkurl> script and
the C<wb> command: with subcommands
C<checkacro>, C<checkdots>, C<checkindex>,
C<checklaws> (deprecated), C<checkseq>, and
C<nonascii>.

=head1 DEPENDENCIES

=head2 UTF8

Expects input and output as UTF8.

To set console output encoding in PowerShell:

    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8

=head2 PDFtK

C<checkurl> requires PDFtk C<pdftk> to decompress PDF.

C<wb> subcommands require PDFtk C<pdftotext> 
to convert PDF input to text.

=head1 AUTHOR

Robin Barker r.m.barker@btinternet.com

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2025 by Robin Barker

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.32.1 or,
at your option, any later version of Perl 5 you may have available.


=cut
