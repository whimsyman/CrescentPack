-- Simulation | Produce animal goods over elapsed time with limited feed and a storage cap.
-- Save the last production timestamp. Any time with full storage or no feed earns no extra stock.
local Guard = require(script.Parent.Guard)
local Ranch = {}
function Ranch.advance(row, now, cycle, capacity)
	if
		not Guard.number(now, row.last)
		or not Guard.number(cycle, 1, 86400)
		or not Guard.integer(capacity, 1, 10000)
	then
		return nil
	end
	local nextRow = table.clone(row)
	local elapsed = now - row.last + (row.progress or 0)
	local amount = math.min(math.floor(elapsed / cycle), row.feed, math.max(0, capacity - row.stock))
	nextRow.stock += amount
	nextRow.feed -= amount
	nextRow.progress = if nextRow.feed > 0 and nextRow.stock < capacity then elapsed % cycle else 0
	nextRow.last = now
	return nextRow, amount
end
return Ranch
