use strict;
use Getopt::Long qw(GetOptions);
use Pod::Usage;

use charnames           ();
use WB::Longest::String ();
use WB::PDF;

use open ':std', ':utf8';

GetOptions (
    '-commas!', \my $show_commas,
    '-example!',    \my $show_examples,
    '-see!',    \my $show_sees,
    '-tags!',   \my $show_tags,
    '-tree!',   \my $show_tree, 
    '-all',     \my $show_all,
    'h|help' => \my $help,
    'v|version' =>  \my $version,
) or pod2usage(-input => __FILE__);

pod2usage(-verbose=>2, -input => __FILE__) if $help;
WB->show_version(__FILE__) if $version;

if ($show_all) {
    $show_commas   //= 1;
    $show_examples //= 1;
    $show_sees     //= 1;
    $show_tags     //= 1;
    $show_tree     //= 1;
}

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

while (<>) { last if /^INDEX\s*\z/ }

my @item;
while (<>) {
    last if /\N{MIDDLE DOT}/;
    next unless /\S/;
    if (
           /^\s*(\d+(,\s+\d+)*)?(see\s.*)?\s*\z/
        or /^\s*:/    # hack - "Multi 2D" replaces D by \n
        or ( @item and $item[-1] =~ /\bsee\s+\z/ )
      )
    {
        $item[-1] =~ s/\n/ $_/;
    }
    else {
        push @item, $_;
    }
}
warn "Missing {MIDDLE DOT}\n$item[-1]" unless defined;

my %see;
my @tag;
my %list;
print "\n** EXAMPLE **\n" if $show_examples;
for my $item (@item) {
    local $_ = $item;    # replaces C<my $_>
    if (s/\.\s+(see\s+\S.*\S)\s*\z//) {
        $see{$1}++;
    }
    elsif (s/((,\s+\d+)+)((,\s+(see\s+\S.*\S))?)\s*\z//) {
        my $refs     = $1;
        my $is_see   = $3;
        my $see_text = $5;
        $see{$see_text}++ if $is_see;
        if ( $show_examples and /\bexamples?\b/ ) {
            die $item unless s/\b(example)(s?)\z/$1/;
            my $plural = $2;
            my $count  = ( $refs =~ tr/,// );
            die $item unless $count;
            print $item if !!$plural == ( $count == 1 );
        }
    }
    else { s/\s*\z// }

    s/^Law\s+(\d+)/sprintf "Law%3d", $1/e;
    my $tag = $_;
    push @tag, $tag;
    s/s\z// if $show_tags;
    push @{ $list{ +lc }{$tag} }, $item;
}

if ($show_sees) {
    print "\n**  SEE   **\n";
    print "$_\n" for sort keys %see;
}

if ($show_commas) {
    print "\n** COMMAS **\n";
    for my $tag (@tag) {
        local $_ = $tag;    # replaces C<my $_>
        s/\bpsyches?,\s+deviations?\s+(or|and)\s+misbids?\b//;
        print $tag, "\n" if /\s-\s/ or /\x96/ or /,/;
    }
}

if ( $show_tags ) {
    print "\n**  TAGS  **\n";
    for my $hash ( sort grep { 1 < keys %{ $list{$_} } } keys %list ) {
        print "\n";
        print sort map { @$_ } values %{ $list{$hash} };
    }
}

print "\n**  TREE  **\n" if $show_tree;
my $clashes;
tree( "", 0, $#tag, \my %branch );

print "\n****\n" if $clashes;
clash( "", \%branch );

sub tree {
    my ( $level, $lo, $hi, $branch ) = @_;
    my @index = map { $lo + $_ }
      WB::Longest::String->lmsi0( map { lc } @tag[ $lo .. $hi ] );
    if ( $lo < $index[0] ) { die $item[ $index[0] ]; }
    push @index, $hi + 1;

    my %seen_tags;
    for my $i ( 0 .. $#index - 1 ) {
        print $level, $item[ $index[$i] ] if $show_tree;

        local $_ = $item[ $index[$i] ];    # replaces C<my $_>
        s/s?\s*\z//;
        if ( $seen_tags{ +lc }++ ) {
            push @{ $branch->{clashes} }, $_;
            $clashes++;
        }

        if ( $index[ $i + 1 ] > $index[$i] + 1 ) {
            tree(
                $level . "\t",
                $index[$i] + 1,
                $index[ $i + 1 ] - 1,
                $branch->{branches}->{ $index[$i] }
            );
        }
    }
}

sub clash {
    my ( $string, $branch ) = @_;
    if ( $branch->{clashes} ) {
        for my $tag ( @{ $branch->{clashes} } ) {
            print $string, $tag, "\n";
        }
    }
    if ( $branch->{branches} ) {
        for my $tag ( sort keys %{ $branch->{branches} } ) {
            clash( $string . $tag . " :: ", $branch->{branches}->{$tag} );
        }
    }
}

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

while (<>) {
    for my $dot (/\d+(?:\.\d+){2,}/g) {
        my @d = split /\./, $dot;
        die $dot if @d < 3;
        print "\n****\t$dot\n$_"
          if @d > 4
          or $d[0] > 8
          or ( $d[0] < 8  and ( $d[1] == 0 or $d[1] > 9 ) )
          or ( $d[0] == 8 and $d[1] > 93 )
          or $d[2] == 0
          or $d[2] > 19    # Allow '8.12.15'
          or ( @d == 4 and ( $d[3] == 0 or $d[3] > 11 ) );
    }
}

__END__

=head1 NAME

checkindex - report index in White Book PDF

=head1 USAGE

    wb checkindex -h

    wb checkindex -v

    wb checkdots [--[no]commas] [--[no]example] [--[no]see]
                 [--[no]tags] [--[no]tree] [--all] file.pdf

=head1 OPTIONS

=over

=item B<-h> B<--help>

Show manual page

=item B<-v> B<--version>

Report package version

=item B<--all>

Show all: default other options to ON.

=item B<--commas>|B<--nocommas>

Show commas: report index entries with embedded punctuation

=item B<--example>|B<--noexample>

Show examples: report index entries with "example"

=item B<--see>|B<--nosee>

Show see: report index enties which refer to other entries, 
using "see".

=item B<--tags>|B<--notags>

Show tags: report repeated second-level entries, 
with singular and plurals counted as the same.

=item B<--tree>|B<--notree>

Show tree: show entire index as a tree

=back
