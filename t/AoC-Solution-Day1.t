#!/usr/bin/env perl

use v5.44;
use strictures 2;

use Test::More;

use_ok('AoC::Solution::Day1');

my $solution = AoC::Solution::Day1->new(
    input => join("\n", q(
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
    )),
);

is($solution->part_1, 186276, 'part_1');
is($solution->part_2, 193050, 'part_2');

done_testing();
