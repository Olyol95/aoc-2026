use v5.44;
use strictures 2;
use experimental 'class';

class AoC::Solution::Day3 :isa(AoC::Solution) {

    use List::Util qw(max);

    method part_1 {
        my $squares = 0;
        foreach my $y (0..$self->input->{height}) {
            foreach my $x (0..$self->input->{width}) {
                $squares += $self->_squares_at($x, $y);
            }
        }
        return $squares;
    }

    method _squares_at($x, $y) {
        my $grid = $self->input->{grid};
        return 0 unless $grid->{$x}->{$y};

        my $squares = 0;
        foreach my $dx ($x+1..$self->input->{width}) {
            my $length = $dx - $x;
            $squares++ if $grid->{$x + $length}->{$y}
                && $grid->{$x}->{$y + $length}
                && $grid->{$x + $length}->{$y + $length};
        }

        return $squares;
    }

    method part_2 {
        my $squares = 0;
        foreach my $y (0..$self->input->{height}) {
            foreach my $x (0..$self->input->{width}) {
                $squares += $self->_rot_squares_at($x, $y);
            }
        }
        return $squares;
    }

    method _rot_squares_at($x, $y) {
        my $grid = $self->input->{grid};
        return 0 unless $grid->{$x}->{$y};

        my $squares = 0;
        foreach my $dx ($x+1..$self->input->{width}) {
            my $lx = $dx - $x;
            foreach my $dy ($y..$self->input->{height}) {
                my $ly = $dy - $y;
                $squares++ if $grid->{$x + $lx}->{$y + $ly}
                    && $grid->{$x + $lx - $ly}->{$y + $ly + $lx}
                    && $grid->{$x - $ly}->{$y + $lx};
            }
        }

        return $squares;
    }

    method _parse_input {
        my %input;

        my $y = 0;
        my @rows = split(/\n/, $self->_trim($self->input));
        foreach my $row (@rows) {
            my $x = 0;
            my @chars = split(//, $row);
            foreach my $char (@chars) {
                $input{grid}->{$x}->{$y} = $char eq '#' ? 1 : 0;
                $x++;
            }
            $y++;
        }

        $input{height} = $y;
        $input{width}  = max(keys %{ $input{grid} }) + 1;

        return \%input;
    }

}

1;
