use v5.44;
use strictures 2;
use experimental 'class';

class AoC::Solution::Day4 :isa(AoC::Solution) {

    method part_1 {
        my $total = 0;
        foreach my $barcode (@{ $self->input }) {
            $total += $self->_min_instructions($barcode);
        }
        return $total;
    }

    method part_2 {
        my $barcode = join('', @{ $self->input });
        return $self->_min_instructions($barcode);
    }

    method _min_instructions($barcode) {
        my @chars = split(//, $barcode);
        LENGTH: foreach my $length (1..length($barcode)) {
            my %seen;
            foreach my $idx (0..scalar(@chars)-1) {
                my $char = $chars[$idx];
                next if $char eq '?';

                my $position = $idx % $length;
                if ($seen{$position}) {
                    next LENGTH if $seen{$position} ne $char;
                }

                $seen{$position} = $char;
            }
            return $length;
        }
    }

}

1;
