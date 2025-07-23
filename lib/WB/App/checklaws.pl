use strict;
use warnings;
use Pod::Usage;
use Getopt::Long qw(GetOptions :config posix_defaults);
use WB::PDF;

use open ':std', ':utf8';

sub _warn;
sub check;
sub compact;

GetOptions( 
    'laws', \my $force, 
    'prefix=s', \my $prefix 
    , 
    'h|help' => \my $help,
    'v|version' => \my $version
) or pod2usage(-input => __FILE__);

pod2usage(-verbose=>2, -input => __FILE__) if $help;
WB->show_version(__FILE__) if $version;

pod2usage(  -verbose    => 1, 
            -input      => __FILE__,
            -message    => <<'USESEQ') unless $force;
checklaws was reimplemented as checkseq in 2013
use checklaws --laws to force running checklaws
USESEQ

pod2usage(  -verbose    => 1, 
            -input      => __FILE__,
           '-exitval'   => 'NOEXT',
            -message    => <<'PREFIX') if defined $prefix;
--prefix relates to alternative layout of the
Laws section of the White Book in 2013 (only)
PREFIX

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

while (<>) { last if /^index\s+\d+\s*\z/i }
defined or die;

my $laws;
while (<>) {
    if (/^(\d+)\s+Laws\s*\z/) { $laws = $1; last }
}
defined or die;

my @prev = ( $laws, 0 );
my @seen;

while (<>) {
    last if /^index/i;
    if (/^Law\s+(\d+)\s+[A-Z]/) {
        my $law = $1;
        _warn "Found Law $law" unless $law > $prev[1];
        @prev = ( $prev[0], $law );
        $seen[$law]++;
    }
    elsif (/^($laws\.[A-Z\d.]*)\s+[A-Z\x{2018}\x{201c}]/) {
        my ( $number, $heading ) = ( $1, $2 );
        _warn "Missing $prefix" if $prefix;
        check $number;
        if ( @prev == 1 ) {
            if ( $heading eq 'Laws' ) {
            }
            else {
                _warn "Laws end";
            }
        }
    }
    elsif (/^\d+(\.[A-Z\d]+)+\s+[A-Z\x91]/) {
        warn "****\n$_****\n\n" unless /^0\.\d+\s+(IMP|MP|VP)s?\b/;
    }
    elsif ( $prefix and /^$prefix([A-Z]\d.]+)\s+[A-Z][^A-Z]/ ) {
        my $suffix = $1;
        check $suffix, 1;
    }
}
_warn "Found index" unless $prev[1] == 93;
print "Missing laws: ", ( compact( grep !$seen[$_], 1 .. 93 ) ), "\n";

sub check {
    my ( $list, $prefixed ) = @_;
    my $l = $prefixed ? $prefix . $list : $list;
    _warn "Odd '$list'"
      unless $list =~ /^(\d+)(\.(\d+))*\z/;

    my @list = split /\./, $list;
    unshift @list, $prev[0] if $prefixed;

    my @next = @prev;
    if ( @list > @prev ) {
        _warn "Long $l" if @list > @prev + 1;
        push @next, 1;
    }
    else {
        splice @next, scalar @list;
        $next[-1] += 1;
    }
    if ( ( join '.', @list ) eq ( join '.', @next ) ) {
    }
    else {
        _warn "Wrong $l";
    }
    @prev = @list;
}

sub _warn {
    my $list = join '.', @prev;
    $list =~ s/^\d*\./$prefix/ if $laws and $prefix;
    print $_[0], " after $list\n$_\n";
}

sub group {
    my @list  = ();
    my @block = ();
    for my $i (@_) {
        if ( @block and $i > $block[-1] + 1 ) {
            push @list, [@block];
            @block = ($i);
        }
        else {
            push @block, $i;
        }
    }
    push @list, [@block] if @block;
    return @list;
}

sub compact {
    return join ", ", map { @$_ > 2 ? "$_->[0]-$_->[-1]" : @$_ } ( group @_ );
}

1;

__END__

=head1 NAME

checklaws - report errors in sequence of Laws in White Book PDF

=head1 USAGE

    wb checklaws -h

    wb checklaws -v

    wb checklaws --laws [--prefix string] file.pdf

=head1 DESCRIPTION

=head2 DEPRECATED

This script was a precursor to C<wb checkseq> which checks 
the sequence of all sections.

C<checklaws> was reimplemented as C<checkseq> in 2013.

=head2 OPTIONS

=over

=item B<--laws>

Force C<wb checklaws> to run.

use C<wb checklaws --laws> to force running C<checklaws>

=item B<--prefix> I<string>

Set initial prefix of numbering in Laws section.

This option relates to alternative layout of the
Laws section of the White Book in 2013 (only)

=back

=cut
