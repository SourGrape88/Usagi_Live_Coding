function rave ()
	every(500, sample('kick', 1, 1, 0))
	every(125, sample('hihat', 0.2, 2.0, 0))
	every(2000, arpeggiate({36,37,36,39,36,41}, {250,250,125}, 'bass', 1, 0))
	every(2000, arpeggiate(scale(major, 60), {250,125,500}, 'plucked_bass', 1, 0))
end
