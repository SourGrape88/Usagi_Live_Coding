_sample_freqs = {
	bass = 51,
	plucked_bass = 196
}

function sample(name, vol, pitch, pan)
	return function () sfx.play_ex(name, vol, pitch, pan) end
end

function play_midi(instrument, midi_note, vol, pan)
	local base_index = midi_note % 12 + 1
	local octave = math.floor(midi_note/12)
	return function ()
		sfx.play_ex(
			instrument,
			vol,
			(_midi_freq_table[base_index] / _sample_freqs[instrument])/ 2^(8-octave),
			pan
		)
	end
end
