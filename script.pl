
sub createAgents {
    my $r = qr/(?<!\w)(False|True|Dummy|Eraser|None)(?!\()/;
    if (m/$r/) {
        s/$r/$1()/g;
        print;
    } else {
        print;
    }
}

&createAgents;
