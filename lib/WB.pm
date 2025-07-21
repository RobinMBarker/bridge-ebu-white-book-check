package WB;

use 5.008;
use strict;
use warnings;

our $VERSION = '0.9';  

sub run {
    my $cmd = shift(@ARGV);
    my $path = 'WB/App/'.$cmd;
    do $path;
    die "$cmd not found" unless $INC{$path};
    die $@ if $@;
}

1;
__END__

=head1 NAME

WB - Perl extension for checking white-book.pdf and other PDF

=head1 AUTHOR

Robin Barker r.m.barker@btinternet.com

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2021 by Robin Barker

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.32.1 or,
at your option, any later version of Perl 5 you may have available.


=cut
