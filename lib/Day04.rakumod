unit module Day04;

# Gets the Problem input from the resources folder
sub get-input(--> Str) is export {
    %?RESOURCES<04.txt>.IO.slurp;
}

sub barcode-min-cost(Str $input --> Int) {
    my $barcode = $input.trim.comb;
    for (1..$barcode.elems) -> $size {
        return $size if all (^$size).map: -> $offset {
            ($barcode[$offset, $offset + $size ... *] (-) <?>).elems <= 1;
        }
    }
}

sub part1(Str $input --> Int) is export {
    [+] $input.lines.map: &barcode-min-cost;
}

sub part2(Str $input --> Int) is export {
    barcode-min-cost $input.lines.join('');
}
