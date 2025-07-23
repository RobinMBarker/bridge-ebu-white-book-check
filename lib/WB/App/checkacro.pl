use strict;
use warnings;
use Pod::Usage;
use Getopt::Long qw(GetOptions :config posix_defaults);

use open ':std', ':utf8';

use WB::PDF;

GetOptions( 'h|help' => \my $help,
            'v|version' => \my $version
) or pod2usage(-input => __FILE__);

pod2usage(-verbose=>2, -input => __FILE__) if $help;
WB->show_version(__FILE__) if $version;

@ARGV = map {glob} @ARGV;
WB::PDF->pdftotext;

while (<>) { last if /^INDEX\s+\d+\s*\z/; }    # skip TOCi
die unless defined;

my %seen;
while (<>) {
    for (/[A-Z][\w&@]*[A-Z]\w*/g) {
        next if /^[AKQJT]+[0-9x]+\z/;
        my $was = $_;
        s/[^A-Za-z]*s?\z//;
        s/_[a-z]+\z//;
        die "<$was>\n" if /s\z/;
        $seen{ +lc }{$_}++;
    }
}

for my $key ( sort keys %seen ) {
    die "$key: @{[sort keys %{$seen{$key}}]}\n" if 1 < keys %{ $seen{$key} };
}

my %count;
for my $key ( sort keys %seen ) {
    for my $acro ( sort keys %{ $seen{$key} } ) {
        push @{ $count{ $seen{$key}{$acro} } }, $acro;
    }
}

for my $n ( sort { $a <=> $b } keys %count ) {
    print "$n: @{$count{$n}}\n";
}

1;

__END__

=head1 NAME

checkacro - report acronyms in PDF

=head1 USAGE

    wb checkacro -h

    wb checkacro -v

    wb checkacro file.pdf

=cut
