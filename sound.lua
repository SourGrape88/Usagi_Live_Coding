-- SOUND.LUA -------------------------------------------------------------------

_sample_freqs = {
	bass = 51,
	plucked_bass = 196
}

function sample(name, vol, pitch, pan)
    vol = vol or 1 
    pitch = pitch or 1 
    pan = pan or 0 

	return function (velocity)
        
        velocity = velocity or 1

        sfx.play_ex(name, vol * velocity, pitch, pan) end
end

function play(name, notes, vol, pan)
   
    --print(note_seq.index)
    -- print("PLAY:", name, notes)
    vol = vol or 1
    pan = pan or 0
    
    if notes == nil then
        return function() end
    end

    -- CHORD / MULTI-NOTE
    if type(notes) == "table" then
        return function()
            for _, n in ipairs(notes) do
                play(name, n, vol, pan)()
            end
        end
    end

    -- SINGLE NOTE
    return function()
        local base_index = notes % 12 + 1
        local octave = math.floor(notes / 12)

        sfx.play_ex(
            name,
            vol,
            (_midi_freq_table[base_index] / _sample_freqs[name]) / 2^(8 - octave),
            pan
        )
    end
end
