function arpeggiate (note_list, duration_list, instrument, vol, pan)
	return function ()
		duration_length = #duration_list
		local acc = 0
		for i, note in pairs(note_list) do
			local duration_ms = duration_list[(i % duration_length) + 1]
			local start_ms = _timer_ms()
			local wake_ms = duration_ms * ((start_ms / duration_ms) + 1) + acc
			acc = acc + duration_ms
			schedule(
				wake_ms,
				instrument,
				play_midi(
					instrument,
					note_list[i],
					vol,
					pan
				)
			)
		end
	end
end
