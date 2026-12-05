unit module Day05;

# Gets the Problem input from the resources folder
sub get-input(--> Str) is export {
    '[*6] [4] [oct] [7] [bksp] [*9] [1->9] [/2] [0->9]';
}

sub get-next-value(Str $btn, Int $value --> Int) {
            given $btn {
                when / '[' (\d+) ']' / { "$value$0".Int; }
                when / '[*' (\d+) ']' / { $value * $0;  }
                when / '[/' (\d+) ']' / { ($value / $0).floor; }
                when / '[' (\d+) '->' (\d+) ']' / { $value.Str.subst($0, $1, :g).Int; }
                when '[oct]' { $value.Int.base(8).Int; }
                when '[bksp]' {
                    $value.chars == 1 ?? 0 !! $value.substr(0, $value.chars - 1).Int;
                }
            }
}

#= Find the product of the least frequent ids
sub part1(Str $input --> Int) is export {
    [+] unique ($input.trim.words xx 3).flat.combinations(1 .. 3).map: -> @comb {
        (0, |@comb).reduce: -> $value, $btn { get-next-value($btn, $value); }
    }
}

#= Find the product of three most frequent ids
sub part2(Str $input --> Int) is export {
    my @buttons = $input.words;
    my %numbers is SetHash[Int] = |@buttons.map: { get-next-value($_, 0); };
    my %last is SetHash[Int];

    until %last == %numbers {
        %last = |%numbers.keys;

        for %last.keys X @buttons -> ($n, $btn) {
            my $next = get-next-value($btn, $n.Int);
            %numbers.set($next) if $next < 10000;
        }
    }

    [+] %numbers.keys;
}
