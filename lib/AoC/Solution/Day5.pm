use v5.44;
use strictures 2;
use experimental 'class';

class AoC::Solution::Day5 :isa(AoC::Solution) {

    use List::Util qw(sum);

    method part_1 {
        my %seen;
        $self->_resolve(0, \%seen, 3);
        return sum keys %seen;
    }

    method part_2 {
        my %seen;
        $self->_resolve(0, \%seen);
        return sum keys %seen;
    }

    method _resolve($value, $seen, $max_depth=0, $depth=1) {
        foreach my $operation (@{ $self->input }) {
            my $result = $operation->($value);

            next if $result == $value;

            if ($max_depth) {
                $seen->{$result} = 1;
                next unless $depth < $max_depth;
            }
            else {
                next if $seen->{$result};
                $seen->{$result} = 1;
            }

            $self->_resolve($result, $seen, $max_depth, $depth + 1);
        }
    }

    method _parse_input {
        my @operations;
        foreach my $string (split(/\s+/, $self->input)) {
            if ($string =~ /\[(\d+)\]/) {
                my $number = $1;
                push @operations, sub($value) {
                    $self->_append($value, $number);
                }
            }
            elsif ($string =~ /\[\*(\d+)\]/) {
                my $number = $1;
                push @operations, sub($value) {
                    $self->_multiply($value, $number);
                }
            }
            elsif ($string =~ /\[\/(\d+)\]/) {
                my $number = $1;
                push @operations, sub($value) {
                    $self->_divide($value, $number);
                }
            }
            elsif ($string =~ /\[(\d+)->(\d+)\]/) {
                my ($from, $to) = ($1, $2);
                push @operations, sub($value) {
                    $self->_replace($value, $from, $to);
                }
            }
            elsif ($string =~ /\[oct\]/) {
                push @operations, sub($value) {
                    $self->_to_octal($value);
                }
            }
            elsif ($string =~ /\[bksp\]/) {
                push @operations, sub($value) {
                    $self->_backspace($value);
                }
            }
        }
        return \@operations;
    }

    method _append($value, $number) {
        unless ($value) {
            return $number;
        }
        return $self->_truncate(
            $value,
            $value . $number
        );
    }

    method _multiply($value, $number) {
        return $self->_truncate(
            $value,
            $value * $number
        );
    }

    method _divide($value, $number) {
        return int($value / $number);
    }

    method _replace($value, $from, $to) {
        return $self->_truncate(
            $value,
            $value =~ s/$from/$to/rg
        );
    }

    method _to_octal($value) {
        return $self->_truncate(
            $value,
            sprintf('%o', $value)
        );
    }

    method _backspace($value) {
        return length $value > 1
            ? substr($value, 0, -1)
            : 0;
    }

    method _truncate($value, $result) {
        return length($result) <= 4
            ? $result
            : $value;
    }

}

1;
