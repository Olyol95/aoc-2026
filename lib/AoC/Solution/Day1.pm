use v5.44;
use strictures 2;
use experimental 'class';

class AoC::Solution::Day1 :isa(AoC::Solution) {

    use List::Util qw(product);

    field %counts;

    ADJUST {
        foreach my $id (@{ $self->input }) {
            next unless $id;
            $counts{$id}++;
        }
    }

    method part_1 {
        my @sorted = sort {
            $counts{$b} <=> $counts{$a}
        } keys %counts;
        return product @sorted[0..2];
    }

    method part_2 {
        my @sorted = sort {
            $counts{$a} <=> $counts{$b}
        } keys %counts;
        return product @sorted[0..2];
    }

}

1;
