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

major = { 0, 2, 4, 5, 7, 9, 11 }
minor = { 0, 1, 3, 5, 7, 8, 10 }

function scale(intervals, key)
	local notes = {}
	for i, v in ipairs(intervals) do table.insert(notes, v + intervals[i] + key) end
	return notes
end

function arp(note_list, order_list, duration_list, instrument, vol, pan)
	return function ()
		duration_length = #duration_list
		local acc = 0
		if not order_list then
			order_list = {}
			for i in pairs(note_list) do
				table.insert(order_list, i)
			end
		end
		for i, note_index in pairs(order_list) do
			local duration_ms = duration_list[(i % duration_length) + 1]
			local start_ms = _timer_ms()
			local wake_ms = duration_ms * ((start_ms / duration_ms) + 1) + acc
			acc = acc + duration_ms
			schedule(
				wake_ms,
				instrument,
				play_midi(
					instrument,
					note_list[note_index],
					vol,
					pan
				)
			)
		end
	end
end

function random_list(count, min, max, seed)
	if seed then math.randomseed(seed) end
	local list = {}
	for i = 0, count do table.insert(list, math.random(min, max)) end
	math.randomseed(os.time())
	return list
end
