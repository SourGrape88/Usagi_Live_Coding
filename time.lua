-- TIME.LUA ---------------------------------------------------------------

-- Measures Elapsed Time in Milliseconds
function _timer_ms()
	return math.floor(usagi.elapsed * 1000) -- Ex. usagi.elapsed = 5.273 * 1000 = 5,273 
end

Clock = {
    bpm = 120,
    beat = 0,
    step = 0, -- Subdivision/Beat Step
    bar = 0,
    next_beat_ms = 0,
    next_step_ms = 0
}

STEPS_PER_BEAT = 4 -- 1 Beat = 4 Steps (Quarter notes)

function beat_ms()
    return 60000 / Clock.bpm -- 60000 = 60 Seconds
end

function step_ms()
   return beat_ms() / STEPS_PER_BEAT
end

function pattern(str)
    return {
        str = str
    }
end

function init_clock()
    Clock.beat = 0
    Clock.step = 0
    Clock.bar = 0

    local now = _timer_ms()

    Clock.next_beat_ms = now + beat_ms()
    Clock.next_step_ms = now + step_ms()
    Clock.new_beat = false
    Clock.new_step = false
end

function update_clock()
    
    Clock.new_beat = false
    Clock.new_step = false

    local current_ms = _timer_ms()

    -- BEAT LOOP ----------------------------
    while current_ms >= Clock.next_beat_ms do

        Clock.next_beat_ms = Clock.next_beat_ms + beat_ms()

        Clock.new_beat = true

        Clock.beat = Clock.beat + 1 

        if Clock.beat % 4 == 0 then
            Clock.bar = Clock.bar + 1
        end
        
       -- Clock.next_beat_ms = 
           -- Clock.next_beat_ms + beat_ms()

    end
    
    -- STEP LOOP (For Subdivision)
    while current_ms >= Clock.next_step_ms do
        Clock.next_step_ms = Clock.next_step_ms + step_ms()

        Clock.new_step = true 
        Clock.step = Clock.step + 1
    end

end

function current_step_in_bar()
    return (Clock.step % (4 * STEPS_PER_BEAT)) + 1
end

-- Counts Elapsed time, then "Resets" after the limit has been reached
-- Allows Looping
function every(ms, lambda) -- Ex. every(500 milliseconds, instrument name) 500ms = half a second 
	if (usagi.elapsed * 1000 % ms < State.delta) then -- if (current_time * 1000 % milliseconds < State.delta then Play the Sound)
		lambda()
	end
end

function every_beat(n, lambda)
    if Clock.new_beat and Clock.beat % n == 0 then
        lambda()
    end
end

function every_step(n, lambda)
   if Clock.new_step and Clock.step % n == 0 then
       lambda()
   end 
end

function get_pattern_step(p)
    local step = current_step_in_bar()

    local char = string.sub(p.str, step, step)

    return char

end

function pattern_velocity(char)
   if char == "x" then return 1.0 end 
   if char == "o" then return 0.7 end 
   if char == "." then return 0.3 end 
   return nil
end

function track(p, note_seq, instrument)
    if not Clock.new_step then return end
    -- if type(instrument_fn) ~= "function" then return end

    local char = get_pattern_step(p)
    local velocity = pattern_velocity(char)
    if not velocity then return end

    local note = note_seq

    -- string → parse into notes
    --if type(note_seq) == "string" then
       -- note = parse_notes(note_seq)

    -- table → cycle sequence
    if type(note_seq) == "table" then
        note = next_note(note_seq)
    end

    -- safety guard (THIS prevents your crash)
    if note == nil then
        return
    end

    play(instrument, note, velocity)()
end

_schedule = {}

function schedule(wake_ms, namespace, lambda)
	if _schedule[namespace .. '.' .. wake_ms] then
		return
	else
		_schedule[namespace .. '.' .. wake_ms] = {wake_ms, lambda}
	end
end

function run_scheduled_tasks()
	for k, value in pairs(_schedule) do
		wake_ms = value[1]
		if (_timer_ms() >= wake_ms) then
			value[2]()
			_schedule[k] = nil
		end
	end
end

function cycle(ms, steps)
	return math.floor(((usagi.elapsed * 1000) / ms) % steps) + 1
end
