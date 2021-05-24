use strict;
use Test::More tests=>3;

require_ok 'WB::Longest::Number';

is_deeply([WB::Longest::Number->lms(8, 6, 5, 1, 9, 3, 7, 4, 2, 10)],  
[1, 3, 4, 10]);

is_deeply([WB::Longest::Number->lms(3, 10, 6, 1, 5, 7, 8, 2, 4, 9)],  
[1, 5, 7, 8, 9]);

__END__
print "@{[Longest::Number->lms(8, 6, 5, 1, 9, 3, 7, 4, 2, 10)]}\n";  
# 1, 3, 4, 10

print "@{[Longest::Number->lms(3, 10, 6, 1, 5, 7, 8, 2, 4, 9)]}\n";  
# 1, 5, 7, 8, 9

