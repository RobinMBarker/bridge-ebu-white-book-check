package WB::Longest::String;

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
	if( $_[$m[0]] lt $_[$i] ) {
	    my $hi = $l + 1;
	    my $lo = 0;
	    while( $lo < $hi - 1) {
	         my $j = int(($lo + $hi)/2);
	         if( $_[$m[$j]] lt $_[$i] ) { $lo = $j } else { $hi = $j }
	    }
	    die unless $lo == $hi - 1;
	    die unless $_[$m[$lo]] lt $_[$i];
	    $p[$i] = $m[$lo];
            if( $lo == $l or $_[$i] lt $_[$m[$hi]] ) {
                $m[$hi] = $i;
                $l = $hi if $l < $hi;
	    }
         }	
	 else {
             if( $_[$i] lt $_[$m[0]] ) { $m[0] = $i }
         }
    }
    my $j = $m[$l];
    my @a = ($j);
    while( defined ($j = $p[$j]) ) {
       unshift @a, $j;
    }
    return @a;
}

sub lmsi0 {
    my $self = shift;
    return unless @_;
    my $l = 0;
    my @m = (0);
    my @p; 
    for my $i (1 .. $#_) {
	if( $_[$m[0]] lt $_[$i] ) {
	    my $hi = $l + 1;
	    my $lo = 0;
	    while( $lo < $hi - 1) {
	         my $j = int(($lo + $hi)/2);
	         if( $_[$m[$j]] lt $_[$i] ) { $lo = $j } else { $hi = $j }
	    }
	    die unless $lo == $hi - 1;
	    die unless $_[$m[$lo]] lt $_[$i];
	    $p[$i] = $m[$lo];
            if( $lo == $l or $_[$i] lt $_[$m[$hi]] ) {
                $m[$hi] = $i;
                $l = $hi if $l < $hi;
	    }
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
The algorithm outlined below solves the longest increasing subsequence
problem efficiently, using only arrays and binary searching. It processes 
the sequence elements in order, maintaining the longest increasing 
subsequence found so far. Denote the sequence values as X[1], X[2], etc. 
Then, after processing X[i], the algorithm will have stored values in 
two arrays:

M[j] — stores the position k of the smallest value X[k] such that there 
is an increasing subsequence of length j ending at X[k] on the range 
k = i (note we have j = k = i here, because j represents the length of
the increasing subsequence, and k represents the position of its 
termination. Obviously, we can never have an increasing subsequence of
length 13 ending at position 11. k = i by definition).

P[k] — stores the position of the predecessor of X[k] in the longest 
increasing subsequence ending at X[k].

In addition the algorithm stores a variable L representing the length 
of the longest increasing subsequence found so far.

Note that, at any point in the algorithm, the sequence
X[M[1]], X[M[2]], ..., X[M[L]]
is nondecreasing. For, if there is an increasing subsequence of length 
i ending at X[M[i]], then there is also a subsequence of length i-1 
ending at a smaller value: namely the one ending at X[P[M[i]]]. Thus, 
we may do binary searches in this sequence in logarithmic time.

The algorithm, then, proceeds as follows.
 L = 0
 for i = 1, 2, ... n:
    binary search for the largest positive j <= L
      such that X[M[j]] < X[i] (or set j = 0 if no such value exists)
    P[i] = M[j]
    if j == L or X[i] < X[M[j+1]]:
       M[j+1] = i
       L = max(L, j+1)

The result of this is the length of the longest sequence in L. The 
actual longest sequence can be found by backtracking through the P array: 
the last item of the longest sequence is in X[M[L]], the second-to-last 
item is in X[P[M[L]]], etc. Thus, the sequence has the form
..., X[P[P[M[L]]]], X[P[M[L]]], X[M[L]].

