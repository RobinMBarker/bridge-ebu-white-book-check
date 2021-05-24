use strict;
use warnings;
use File::Copy qw(copy);

for (@ARGV) {
    my $src = $_;
    $src =~ s{script/wb-}{bin/} or die $_;    
    copy $src, $_ or die "copy($src,$_)";
}
