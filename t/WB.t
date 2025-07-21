# Before 'make install' is performed this script should be runnable with
# 'make test'. After 'make install' it should work as 'perl WB.t'

#########################

# change 'tests => 1' to 'tests => last_test_to_print';

use strict;
use warnings;

use Test::More;

my @mods = map q{WB::}.$_,  q(PDF), 
            map q{Longest::}.$_, qw(Array Number String); 
plan tests => 1 + @mods;
use_ok('WB');
for my $mod (@mods) { use_ok($mod) }

