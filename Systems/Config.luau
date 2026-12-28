-- Optional starting values. Services consume the options you pass them.
-- Keep this file server-side and edit values per game mode.
return {
	round = { minimum = 2, countdown = 8, active = 150, results = 12 },
	profile = { lease = 120, heartbeat = 35, store = "CrescentDevelopment_1" },
	economy = {
		maxBalance = 1000000000,
		slots = 32,
		items = { Shell = { stack = 99, limit = 990 }, Lantern = { stack = 1, limit = 1 } },
	},
	movement = { maxCharges = 2, recharge = 3.5 },
}
