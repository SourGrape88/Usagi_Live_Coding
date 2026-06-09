function _timer_ms()
	return math.floor(usagi.elapsed * 1000)
end

function every(ms, lambda)
	if (usagi.elapsed * 1000 % ms < State.delta) then
		lambda()
	end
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
