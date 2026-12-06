use v5.44;
use strictures 2;
use experimental 'class';

class AoC::Solution {

    field $input :param :reader;

    ADJUST {
        $input = $self->_parse_input;
    }

    method part_1 {
        return "Not implemented";
    }

    method part_2 {
        return "Not implemented";
    }

    method _parse_input {
        return [ split(/\n/, $self->_trim($input)) ];
    }

    method _trim($value) {
        return $value =~ s/[\t ]//gr;
    }
}

1;
