
sub functionAgent {
    my $r = qr/\%(\w+)/;
    if (m/$r/) {
        s/$r/(w, $1(w))/g;
        print;
    } else {
        print;
    }
}

sub createAgents {
    my $r = qr/(?<!\w)(False|True|Dummy|Eraser|None)(?!\()/;
    if (m/$r/) {
        s/$r/$1()/g;
        print;
    } else {
        print;
    }
}


sub changeDups {
    my $r = qr/DupRef/;
    if (m/$r/) {
        s/$r/Dup/g;
        print;
        $did = 1;
    } else {
        print;
    }
}

&changeDups;
