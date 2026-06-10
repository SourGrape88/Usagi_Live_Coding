-- kick = pattern("x---o---.---.--.")

function rave ()
   track(
       pattern("x---o---x---.--."),
       parse_notes("C4 E4 G4"),
       "bass"
)
    
    --play("bass", 60)()
    --every_step(4, play("bass", 60))
   
	--every_step(16, sample('hihat', 0.2, 2.0, 0))
	--every(2000, arp(scale(minor, 24), random_list(5, 1, 7, 46), { 250, 250, 125 }, 'bass', 0.2, 0))
	--every(2000, arp(scale(minor, 48), random_list(6, 1, 7, 1312), {250,125,500}, 'plucked_bass', 0.2, 0))
end
