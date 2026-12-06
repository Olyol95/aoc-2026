#!/usr/bin/env perl

use v5.44;
use strictures 2;

use Test::More;

use_ok('AoC::Solution::Day2');

my @part_1 = (
    {
        input  => 'obbvb',
        expect => 16,
    },
    {
        input  => 'roygbv',
        expect => 11,
    },
    {
        input  => 'vbgyor',
        expect => 30,
    },
    {
        input  => 'vvvvvv',
        expect => 35,
    },
);

foreach my $test (@part_1) {
    my $solution = AoC::Solution::Day2->new(
        input => $test->{input},
    );
    is(
        $solution->part_1,
        $test->{expect},
        'part_1 ' . $test->{input}
    );
}

my @part_2 = (
    {
        input  => 'rybryb',
        expect => 32,
    },
    {
        input  => 'vrvbvg',
        expect => 33,
    },
    {
        input  => 'groovyyoyo',
        expect => 55,
    },
    {
        input  => 'roygbvroygbvroygbv',
        expect => 103,
    },
);

foreach my $test (@part_2) {
    my $solution = AoC::Solution::Day2->new(
        input => $test->{input},
    );
    is(
        $solution->part_2,
        $test->{expect},
        'part_2 ' . $test->{input}
    );
}

done_testing();
