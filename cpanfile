# https://metacpan.org/pod/distribution/Module-CPANfile/lib/cpanfile.pod

requires 'perl', 'v5.44';
requires 'strictures', '2';
requires 'File::Slurp';
requires 'Getopt::Long';
requires 'Module::Load';
requires 'Pod::Usage';
requires 'Test::More';

on 'develop' => sub {
    requires 'Devel::NYTProf';
};
