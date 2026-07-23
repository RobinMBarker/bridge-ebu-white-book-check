package WB;

use 5.008;
use strict;
use warnings;

our $VERSION = '1.010';  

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

=head1 HISTORY

Started in 2013, as individual scripts.

=over 

=item init

2016-07-24  Robin Barker

Added six scripts (not checkurl), and a test.

=item 0.01

2021-07-22  Robin Barker

Add bin/checkurl, bin/wb

Moved six script to C<wb> subcommands

=item 0.12 (checkurl)

2022-12-12  Robin Barker

Add VERSION to bin/checkurl

Fix quoting in pdftk command

=item 0.03 (checkurl)

2022-12-12  Robin Barker

Add checkurl -a

=item 0.04 (checkurl)
   
2022-12-12  Robin Barker

Add checkurl --out

Test checkurl

=item 0.05 (checkurl)

2022-12-12  Robin Barker

Fix/test checkurl -out

=item 0.10 (checkurl)

2023-07-13  Robin Barker

Add checkurl -h, -v.

Add POD to checkurl (for -h)

=item 0.11 (checkurl)

2024-07-29  Robin Barker

Use BAIL_OUT in tests when checkurl does not run

=item 0.90 (WB)

2025-07-21  Robin Barker

Preprocess PDF with pdftotext for wb subcommands

Test wb subcommands, and fix test data

Ignore footer in checkseq

=item 1.000

2025-07-24  Robin Barker

Fix README, add POD, add standard options

Reorganise tests to fix 'subroutine redefinded'

Add file suffixes .md or .pl

checkindex: remove --full, redo --tags, fix 'see'

=item 1.010

2026-07-23  Robin Barker

checkseq: allow for hyphen/dash 
between date and DRAFT/FINAL in footer

checkurl: allow '403 Forbidden' in tests

=back

=head1 AUTHOR

Robin Barker r.m.barker@btinternet.com

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2025 by Robin Barker

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.32.1 or,
at your option, any later version of Perl 5 you may have available.


=cut
