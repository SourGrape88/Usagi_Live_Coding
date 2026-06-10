--notes = parse_notes("C4 A5 G4")

function test_track1 ()
   track(
       pattern("x-x-o---x--x.--."),
       notes("C4 E4 G4 B4 D5 F5 A5"),
       "plucked_bass"
    )
end
