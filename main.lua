require 'time'
require 'sound'
require 'music'
--require 'rave'
require 'test_track1'

function _config()
	return { name = "Live Coding", game_id = "com.usagiengine.LIVECODING" }
end

function _init()
	State = { delta = 25 }

    init_clock()
end

function _update(dt)
	State.delta = dt * 1000
    update_clock()
	--rave()
    test_track1()
	run_scheduled_tasks()
end

function _draw(dt)
	gfx.clear(gfx.COLOR_BLACK)
	--gfx.text(_note_names[scale.minor[cycle(250,4)]] .. '3', 10, 30, gfx.COLOR_RED)
end
