#!/usr/bin/env perl

use v5.44;
use strictures 2;

use Test::More;

use_ok('AoC::Solution::Day5');

my $solution = AoC::Solution::Day5->new(
    input => '[9] [*9] [/2] [1->9] [oct] [bksp]',
);

is($solution->part_1, 4268, 'part_1');

is($solution->part_2, 35332647, 'part_2');

done_testing();
