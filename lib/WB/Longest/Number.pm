package WB::Longest::Number;

use strict;
use WB::Longest::Array;
our @ISA = qw(WB::Longest::Array);

sub lmsi {
    my $self = shift;
    return unless @_;
    my $l = 0;
    my @m = (0);
    my @p; 
    for my $i (1 .. $#_) {
	if( $_[$m[0]] < $_[$i] ) {
	    my $hi = $l + 1;
	    my $lo = 0;
	    while( $lo < $hi - 1) {
	         my $j = int(($lo + $hi)/2);
	         if( $_[$m[$j]] < $_[$i] ) { $lo = $j } else { $hi = $j }
	    }
	    die unless $lo == $hi - 1;
	    die unless $_[$m[$lo]] < $_[$i];
	    $p[$i] = $m[$lo];
            if( $lo == $l or $_[$i] < $_[$m[$hi]] ) {
                $m[$hi] = $i;
                $l = $hi if $l < $hi;
	    }
         }	
	 else {
             if( $_[$i] < $_[$m[0]] ) { $m[0] = $i }
         }
    }
    my $j = $m[$l];
    my @a = ($j);
    while( defined ($j = $p[$j]) ) {
       unshift @a, $j;
    }
    return @a;
}

1;

__END__

=head1 NAME

WB::Longest::Number - longest incresing subsequence for integers

=head1 USAGE

    require WB::Longest::Number 
    WB::Longest::Number->lms(8, 6, 5, 1, 9, 3, 7, 4, 2, 10)

=head1 DESCRIPTION

See F<WB::Longest::Array>

head1 LICENSE

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself, either Perl version 5.32.1 or,
at your option, any later version of Perl 5 you may have available.

=cut
