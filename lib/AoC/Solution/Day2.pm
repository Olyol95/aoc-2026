use v5.44;
use strictures 2;
use experimental 'class';

class AoC::Solution::Day2 :isa(AoC::Solution) {

    field %index;

    ADJUST {
        my $idx = 0;
        foreach my $waypoint (split(//, 'oygbvr')) {
            $index{$waypoint} = ++$idx;
        }
    }

    method part_1 {
        return $self->_distance($self->input);
    }

    method part_2 {
        my @waypoints = sort {
            $index{$b} <=> $index{$a}
        } @{ $self->input };
        return $self->_distance(\@waypoints);
    }

    method _distance($waypoints) {
        my $pos = 0;
        foreach my $waypoint (@$waypoints) {
            my $diff = $index{$waypoint} - ($pos % 6);
            $pos += $diff > 0
                ? $diff
                : 6 + $diff;
        }
        return $pos;
    }

    method _parse_input {
        my $input = $self->input =~ s/\s//gr;
        return [ split(//, $input) ];
    }

}

1;
