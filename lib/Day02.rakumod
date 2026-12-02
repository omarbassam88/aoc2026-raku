unit module Day02;

# Gets the Problem input from the resources folder
sub get-input(--> Str) is export {
    %?RESOURCES<02.txt>.IO.slurp;
}

subset Program of Str where /^<[roygbv]>+/;

sub part1(Program $program --> Int) is export {
    my $pattern = 'roygbv' x 2;
    my $len = 'roygbv'.chars;

    reduce -> $dist, $ch {
        [+] 1, $dist, $pattern.substr(1 + $dist % $len).index($ch);
    }, 0, |$program.trim.comb;
}

sub part2(Program $program --> Int) is export {
    my %freq is default(0) = bag $program.comb;

    part1 [~] <r v b g y o>.map: { $_ x %freq{$_} };
}

# groovyyoyo
#
# roygbvroygbvroygbvroygbvroygbv
# ^    ^   ^    ^    ^
# rvgyo
