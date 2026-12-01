unit module Day01;

# Gets the Problem input from the resources folder
sub get-input(--> Str) is export {
    %?RESOURCES<01.txt>.IO.slurp;
}

#= Find the product of the least frequent ids
sub part1(Str $input --> Int) is export {
    [*] $input.words.Bag.sort(*.value).tail(3)>>.key;
}

#= Find the product of three most frequent ids
sub part2(Str $input --> Int) is export {
    [*] $input.words.Bag.sort(*.value).head(3)>>.key;
}
