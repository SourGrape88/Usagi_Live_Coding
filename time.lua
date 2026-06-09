function _timer_ms()
	return math.floor(usagi.elapsed * 1000)
end

function every(ms, lambda)
	if (usagi.elapsed * 1000 % ms < State.delta) then
		lambda()
	end
end

_schedule = {}

function schedule(wake_ms, lambda)
	if _schedule[wake_ms] then
		return
	else
		_schedule[wake_ms] = lambda
	end
end

function run_scheduled_tasks()
	for wake_ms, lambda in pairs(_schedule) do
		if (_timer_ms() >= wake_ms) then
			lambda()
			_schedule[wake_ms] = nil
		end
	end
end

function cycle(ms, steps)
	return math.floor(((usagi.elapsed * 1000) / ms) % steps) + 1
end
