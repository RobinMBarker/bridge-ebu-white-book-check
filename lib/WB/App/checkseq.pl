use strict;
use warnings;
use Pod::Usage;
use Getopt::Long qw(:config posix_defaults);
use WB::PDF;

use open ':std', ':utf8';

use Getopt::Long qw(:config posix_default);

sub _warn;
sub check;
sub compact;

Getopt::Long::GetOptions(
    'level|l:i'  => \( my $level = -1 ),
    'missing|m!' => \my $missing,
    'h|help'    => \my $help,
    'v|version' => \my $version,
) or pod2usage(-input => __FILE__);

pod2usage(-verbose=>2, -input => __FILE__) if $help;
WB->show_version(__FILE__) if $version;

my $all_level = $level < 0;
$missing //= 1 if $all_level;

@ARGV = map glob, @ARGV;
WB::PDF->pdftotext;

while (<>) { last if /^INDEX\s+\d+\s*\z/ }
defined or die "No INDEX";

my $laws;
my @seen;
my @prev;

while (<>) {
    last if /^INDEX\s*\z/;
    next if m{^\d{1,2} \s+ \S+ \s+ \d{4} 
                (\s+ \p{Pd} )?
                (\s+ (DRAFT | FINAL))* 
                \s+ \d+ \s*\z}msx;      # ignore date in footer
    if (/^((\d+)(\.[A-Z\d]+)*)\s+([A-Z\x{2018}\x{201c}].*\S)\s*\z/) {
        my ( $number, $first, $heading ) = ( $1, $2, $4 );
        next
          if /^\d+(\.\d+)?\s+(IMP|MP|VP)s?\b/ or (/^\d+(\s+\S+){9,}/);
        check $number;
        next if 1 < @prev;

        # die "[@prev]\n$_" if $heading eq 'Introduction';
        if ( $heading eq 'Laws' ) {
            $laws = $number;
            push @prev, 0;
        }
        elsif ( defined $laws ) {
            _warn "Laws end";
            undef $laws;
        }
    }
    elsif (/^Law\s+(\d+)\s+[A-Z]/) {
        my $law = $1;
        _warn "Found Law $law"
          unless defined $laws and $law > $prev[1];
        print "Law $law\n" if ( $all_level or $level >= 2 );
        if ( defined $laws ) {
            @prev = ( $laws, $law );
            $seen[$law]++;
        }
    }
}
_warn "Found index" unless $prev[1] == 93;
print "Missing laws: ", ( compact( grep !$seen[$_], 1 .. 93 ) ), "\n"
  if $missing;

sub check {
    my ($list) = @_;
    if ( $list =~ /^(\d+)(\.(\d+))*\z/ ) {

        my @list = split /\./, $list;

        my @next = @prev;
        if ( @list > @prev ) {
            _warn "Long $list" if @list > @prev + 1;
            if (@next) { push @next, 1 }
            else       { @next = (0) }
        }
        else {
            splice @next, scalar @list;
            $next[-1] += 1;
        }
        if ( ( join '.', @list ) eq ( join '.', @next ) ) {
            @prev = @list;
            print "$list\n"
              if ( $all_level or $level >= scalar @list );
        }
        else {
            _warn "Wrong $list";
        }
        @prev = @list if @list > 2;
    }
    else {
        _warn "Odd '$list'";
        if ( $list =~ /^(\d+)(\.(\d+))*\.[A-Z]\z/ ) {

            my @list = split /\./, $list;

            my @next = @prev;
            if ( @list > @prev ) {
                _warn "Long $list" if @list > @prev + 1;
                if (@next) { push @next, 1 }
                else       { @next = (0) }
            }
            else {
                splice @next, scalar @list;
                if ( $next[-1] =~ /\d/ ) {
                    $next[-1] = 'A';
                }
                else {
                    $next[-1]++;    # magic string increment
                }
            }
            if ( ( join '.', @list ) eq ( join '.', @next ) ) {
                @prev = @list;
                print "$list\n"
                  if ( $all_level or $level >= scalar @list );
            }
            else {
                _warn "Wrong $list";
            }
            @prev = @list if @list > 2;
        }
    }

}

sub _warn {
    my $list = join '.', @prev;
    warn $_[0], " after $list\n$_\n";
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

checkseq - report errors in sequence of headings in White Book PDF

=head1 USAGE

    wb checkseq -h

    wb checkseq -v

    wb checkseq [--level number] [--[no]missing] file.pdf

=head1 DESCRIPTION

Supercedes C<wb checklaws>

=head2 OPTIONS

=over

=item B<-l> I<number>

=item B<--level> I<number>

Control level of heading in summary.

Default is -1: report all heading numbers.

=item B<--m>

=item B<--missing>

=item B<--nomissing>

Report missing Law numbers.

Default ON if --level omitted.

=back

=cut
