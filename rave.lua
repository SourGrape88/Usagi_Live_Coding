function rave ()
	every(500, sample('kick', 1, 1, 0))
	every(125, sample('hihat', 0.2, 2.0, 0))
	every(2000, arp(scale(major, 24), random_list(5, 1, 7, 46), { 250, 250, 125 }, 'bass', 1, 0))
	every(2000, arp(scale(major, 48), random_list(6, 1, 7, 1312), {250,125,500}, 'plucked_bass', 1, 0))
end
