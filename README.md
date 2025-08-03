# WB version 1.00

WB (White Book) distibution provides scripts for checking the 
structure/layout for the EBU White Book PDF (white-book.pdf) 
and other PDF files.

The package provides 

* checkurl script 
* wb command: with subcommands
    - checkacro
    - checkdots
    - checkindex
    - checklaws (deprecated)
    - checkseq
    - nonascii

## INSTALLATION

To install this module type the following:

```bash
    perl Makefile.PL
    make
    make test
    make install
```

## DEPENDENCIES

Expects input and output as UTF8.
To set console output encoding in PowerShell:

>    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8

checkurl and the wb subcommands require PDFtk - the PDF toolkit
https://www.pdflabs.com/tools/pdftk-the-pdf-toolkit/

## DEPRECATIONS

checklaws was superceeded by checkseq in 2013.

checklaws --prefix relates to layout which only existed in 2013,
and the --prefix option does not result in anything useful.

## REPOSITORY

### git notes

This git respository has notes.  They can fetched:

    git fetch origin refs/notes/*:refs/notes/*

Or can clone with:

    git clone --mirror

## COPYRIGHT AND LICENCE

Copyright (C) 2013, 2025 by Robin Barker

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.32.1 or,
at your option, any later version of Perl 5 you may have available.


