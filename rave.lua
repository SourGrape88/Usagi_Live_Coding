function rave ()
	every(500, sample('kick', 0.4, 1, 0))
	every(1000, sample('kick', math.random(2), math.random(1.0) + 0.5, math.random() - 0.5))
	every(125, sample('hihat', 0.2, 2.0, 0))
	every(2000, arpeggiate({36,37,36,39,36,41}, {250,250,125}, 'plucked_bass', 1, 0))
end
