-- Racing | Schedule repairs, refuelling and tyre changes while a vehicle remains stationary in a pit box.
-- Sample the correct seat and zone on the server every update. Moving early cancels the pending work without granting resources.
local Guard = require(script.Parent.Guard)
local Pit = {}
function Pit.enter(car, now, opts)
	if car.job or not Guard.number(now, 0) or not Guard.number(opts.fuel, 0, 100) then
		return false
	end
	local fuel = math.min(opts.fuel, 100 - car.fuel)
	local repairs = if opts.repair then 100 - car.health else 0
	local tyres = opts.tyres == true
	if fuel == 0 and repairs == 0 and not tyres then
		return false
	end
	car.job = {
		at = now,
		finish = now + 1 + math.max(fuel / 15, repairs / 10, if tyres then 3 else 0),
		fuel = fuel,
		repair = repairs,
		tyres = tyres,
	}
	return true, car.job.finish
end
function Pit.update(car, t, inBox, speed)
	local job = car.job
	if not job or not Guard.number(t, job.at) then
		return nil
	end
	if not inBox or not Guard.number(speed, -0.25, 0.25) then
		car.job = nil
		return "cancelled"
	end
	if t < job.finish then
		return "busy", job.finish - t
	end
	car.fuel = math.min(100, car.fuel + job.fuel)
	car.health = math.min(100, car.health + job.repair)
	if job.tyres then
		car.wear = 0
	end
	car.job = nil
	return "ready"
end
return Pit
