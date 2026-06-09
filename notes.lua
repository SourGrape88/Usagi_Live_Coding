_midi_freq_table = {
	4186.01, -- MIDI NOTE 108, C8
	4434.92,
	4698.63,
	4978.03,
	5274.04,
	5587.65,
	5919.91,
	6271.93,
	6644.88,
	7040.00,
	7458.62,
	7902.13
}

major = {0,2,4,5,7,9,11}
minor = {0,1,3,5,7,8,10}

function scale(intervals, key)
	local notes = {}
	for i, v in ipairs(intervals) do table.insert(notes, v + intervals[i] + key) end
	return notes
end
