-- MUSIC.LUA -----------------------------------------------------

-- Used to Transpose MIDI Notes
_midi_freq_table = {
	4186.01, -- MIDI NOTE 108, C8
	4434.92, -- C#8
	4698.63, -- D8
	4978.03, -- D#8
	5274.04, -- E8
	5587.65, -- F8
	5919.91, -- F#8
	6271.93, -- G8
	6644.88, -- G#8
	7040.00, -- A8
	7458.62, -- A#8
	7902.13  -- B8
}

NOTE_NAMES = {
    C = 0,
    ["C#"] = 1,
    D = 2,
    ["D#"] = 3,
    E = 4,
    F = 5,
    ["F#"] = 6,
    G = 7,
    ["G#"] = 8,
    A = 9,
    ["A#"] = 10,
    B = 11
}

CHORDS = {
    maj = {0,4,7},
    min = {0,3,7},
    maj7 = {0,4,7,11},
    min7 = {0,3,7,10}
}

major = { 0, 2, 4, 5, 7, 9, 11 }
minor = { 0, 1, 3, 5, 7, 8, 10 }

_note_cache = {}

function notes(str)
    
    if _note_cache[str] then
        return _note_cache[str]
    end
    local seq = {}

    for token in string.gmatch(str, "%S+") do
        local note_name = string.match(token, "[A-G]#?")
        local octave = tonumber(string.match(token, "%d+"))
        
        if note_name and octave then
            table.insert(
                seq,
                NOTE_NAMES[note_name] + ((octave + 1) * 12)
            )
        end
    end

    seq.index = 0

    if #seq == 1 then
        return seq[1]
    end
    
    _note_cache[str] = seq

    return seq 
end

function next_note(seq)
    
    if type(seq) ~= "table" or #seq == 0 then
        return nil
    end

    seq.index = seq.index + 1

    if seq.index > #seq then
        seq.index = 1
    end

   -- print(note_seq.index)
    return seq[seq.index]

end

function chord(root, quality)
   local root_note = parse_notes(root)

   local notes = {}

    for _, interval in ipairs(CHORDS[quality]) do
        table.insert(
            notes,
            root_note + interval
        )
    end

    return notes

end

function scale(intervals, key) -- Ex. scale(intervals = interval pattern, key = root note)
	local notes = {}
	for i, v in ipairs(intervals) do table.insert(notes, v + key) end
	return notes
end

function arp(note_list, order_list, duration_list, instrument_name, vol, pan)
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
				instrument_name,
				play(
					instrument_name,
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
