use 5.032001;
use ExtUtils::MakeMaker;
# See lib/ExtUtils/MakeMaker.pm for details of how to influence

my @script = qw(
checkacro
checkdots
 checkindex
checklaws
checkseq
checkurl
nonascii
);
my $EXE_FILES = [ map 'script/wb-'.$_, @script ];


WriteMakefile(
    NAME              => 'WB',
    VERSION_FROM      => 'lib/WB.pm', # finds $VERSION, requires EU::MM from perl >= 5.5
    PREREQ_PM         => {}, # e.g., Module::Name => 1.1
    ABSTRACT_FROM     => 'lib/WB.pm', # retrieve abstract from module
    AUTHOR            => 'Robin Barker <r.m.barker@btinternet.com>',
    LICENSE           => 'perl',
    #Value must be from legacy list of licenses here
    #https://metacpan.org/pod/Module::Build::API
    EXE_FILES       => $EXE_FILES,
    PL_FILES        => { 'script/WB.PL' => $EXE_FILES },
);
