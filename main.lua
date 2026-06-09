require 'time'
require 'notes'
require 'samples'
require 'arpeggiator'
require 'rave'

function _config()
	return { name = "Live Coding", game_id = "com.usagiengine.LIVECODING" }
end

function _init()
	State = { delta = 25 }
end

function _update(dt)
	State.delta = dt * 1000
	rave()
	run_scheduled_tasks()
end

function _draw(dt)
	gfx.clear(gfx.COLOR_BLACK)
	--gfx.text(_note_names[scale.minor[cycle(250,4)]] .. '3', 10, 30, gfx.COLOR_RED)
end
