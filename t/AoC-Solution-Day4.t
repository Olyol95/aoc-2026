#!/usr/bin/env perl

use v5.44;
use strictures 2;

use Test::More;

use_ok('AoC::Solution::Day4');

my @part_1 = (
    {
        input  => 'rgbrgbrgbr',
        expect => 3,
    },
    {
        input  => '?rv',
        expect => 2,
    },
    {
        input  => 'o??v???y',
        expect => 5,
    },
    {
        input  => '??bg?v??',
        expect => 4,
    },
    {
        input  => '??b?????',
        expect => 1,
    },
    {
        input  => '???',
        expect => 1,
    },
    {
        input  => join("\n", (
            'rgbrgbrgbr',
            '?rv',
            'o??v???y',
            '??bg?v??',
            '??b?????',
            '???',
        )),
        expect => 16,
    },
);

foreach my $test (@part_1) {
    my $solution = AoC::Solution::Day4->new(
        input => $test->{input},
    );
    is(
        $solution->part_1,
        $test->{expect},
        'part_1 ' . $test->{input}
    );
}

my $solution = AoC::Solution::Day4->new(
    input => 'rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r',
);

is($solution->part_2, 16, 'part_2');

done_testing();
