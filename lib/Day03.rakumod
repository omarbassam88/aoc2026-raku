unit module Day03;

# Gets the Problem input from the resources folder
sub get-input(--> Str) is export {
    %?RESOURCES<03.txt>.IO.slurp;
}

sub is-tree(@grid, Int $row, Int $col --> Bool) {
    @grid[$row][$col] ~~ '#';
}

sub part1(Str $input --> Int) is export {
    my @grid = $input.trim.lines.map(*.comb);
    my ($width, $height) = @grid[0].elems, @grid.elems;

    0, |(^$height X ^$width).grep({ is-tree(@grid, |$_)})
    ==> reduce -> $count, ($y1, $x1) {
        $count +
        (($x1^..^$width)
         ==> grep(-> $x2 {
             my $y2 = $y1 + $x2 - $x1;
             is-tree(@grid, $y1, $x2) &&
             is-tree(@grid, $y2, $x1) &&
             is-tree(@grid, $y2, $x2)
         })
         ==> elems());
    };
}

sub part2(Str $input --> Int) is export {
    my @grid = $input.trim.lines.map(*.comb);
    my ($width, $height) = @grid[0].elems, @grid.elems;

    ((0, set()), |(^$height X ^$width).grep({ is-tree(@grid, |$_)})
     ==> reduce -> ($count, $corners), ($y1, Int $x1) {
         $count +
         (($y1..^$height X $x1..^$width)
          ==> grep({ is-tree(@grid, |$_) && $_ !eq ($y1, $x1)})
          ==> grep -> ($y2, $x2) {
              my ($dy, $dx) = $y2 - $y1, $x2 - $x1;

              (($y1 + $dx, $x1 - $dy).Str !(elem) $corners)
              && is-tree(@grid, $y1 + $dx, $x1 - $dy)
              && is-tree(@grid, $y2 + $dx, $x2 - $dy);
          }
         ).elems, $corners (|) set(($y1, $x1).Str);
     }
    ).first;
}
