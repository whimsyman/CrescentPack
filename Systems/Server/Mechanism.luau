-- World | Move a fitted hinge or slider through the exact range recorded on a Crescent model.
-- Bind the anchored root once. Apply rig:set("Door", 90) in degrees or rig:to("Door", 1) for full travel, then rig:reset() to restore every material together. Only trusted game code should choose poses.
local G = require(script.Parent.Guard)
local M = {}

function M.valid(kind, low, high)
	local cap = if kind == "swing" then 360 elseif kind == "slide" then 2048 else nil
	return cap ~= nil and G.number(low, -cap, 0) and G.number(high, 0, cap) and low < high
end

-- A negative-only travel still opens when progress goes from zero to one.
-- For two-sided travel use negative progress for the negative side.
function M.travel(kind, low, high, progress)
	if not M.valid(kind, low, high) or not G.number(progress, -1, 1) then
		return nil
	end
	if progress < 0 then
		return if low < 0 and high > 0 then -low * progress else nil
	end
	return (if high == 0 then low else high) * progress
end

function M.sample(kind, low, high, seconds, period)
	if not M.valid(kind, low, high) or not G.number(seconds, 0) or not G.number(period, 0.001, 86400) then
		return nil
	end
	local phase = seconds % period / period
	if low < 0 and high > 0 then
		return M.travel(kind, low, high, math.sin(2 * math.pi * phase))
	end
	local edge = if high == 0 then low else high
	if kind == "swing" and math.abs(edge) == 360 then
		return edge * phase
	end
	return edge * (0.5 - 0.5 * math.cos(2 * math.pi * phase))
end

function M.bind(model)
	assert(model:IsA("Model") and not model.PrimaryPart, "Use a fitted root with a stable WorldPivot")
	local pieces = {}
	local count = 0
	for _, group in model:GetChildren() do
		if not group:IsA("Model") then
			continue
		end
		local kind = group:GetAttribute("CrescentMotion")
		if not kind then
			continue
		end
		local name = group.Name
		local low, high = group:GetAttribute("MotionMin"), group:GetAttribute("MotionMax")
		local axis, rest = group:GetAttribute("MotionAxis"), group:GetAttribute("MotionRest")
		assert(G.id(name) and not pieces[name] and M.valid(kind, low, high), "Invalid moving piece")
		assert(typeof(axis) == "Vector3" and math.abs(axis.Magnitude - 1) < 0.0001, "Invalid local axis")
		assert(typeof(rest) == "CFrame" and group.PrimaryPart, "Missing fitted pivot")
		for _, member in group:GetDescendants() do
			if member:IsA("BasePart") then
				assert(member.Anchored, "Anchor the moving assembly before binding")
			end
		end
		pieces[name] = {
			group = group,
			parentName = group:GetAttribute("MotionParent"),
			children = {},
			value = group:GetAttribute("MotionValue") or 0,
			low = low,
			high = high,
			kind = kind,
			axis = axis.Unit,
			rest = rest.Position,
		}
		count += 1
	end
	for _, p in pieces do
		assert(G.number(p.value, p.low, p.high), "Invalid initial pose")
		if p.parentName then
			local parent = pieces[p.parentName]
			assert(parent and not parent.parentName, "A mounted piece needs a single root motion")
			p.mount = parent
			table.insert(parent.children, p)
		end
	end
	local rig = {}
	local function transform(p, scale)
		return if p.kind == "swing"
			then CFrame.fromAxisAngle(p.axis, math.rad(p.value))
			else CFrame.new(p.axis * (p.value * scale))
	end
	local function apply(p, root, scale)
		local frame = root
		if p.mount then
			local pivot = p.mount.rest * scale
			frame = root * CFrame.new(pivot) * transform(p.mount, scale) * CFrame.new(-pivot)
		end
		p.group:PivotTo(frame * CFrame.new(p.rest * scale) * transform(p, scale))
		p.group:SetAttribute("MotionValue", p.value)
	end
	function rig:range(name)
		local p = pieces[name]
		if p then
			return p.low, p.high, p.kind
		end
		return nil
	end
	function rig:set(name, value)
		local p = pieces[name]
		if
			not p
			or not G.number(value, p.low, p.high)
			or p.group.Parent ~= model
			or (p.mount and p.mount.group.Parent ~= model)
		then
			return false
		end
		for _, child in p.children do
			if child.group.Parent ~= model then
				return false
			end
		end
		p.value = value
		local root, scale = model:GetPivot(), model:GetScale()
		apply(p, root, scale)
		for _, child in p.children do
			apply(child, root, scale)
		end
		return true
	end
	function rig:to(name, progress)
		local p = pieces[name]
		if not p then
			return false
		end
		return self:set(name, M.travel(p.kind, p.low, p.high, progress))
	end
	function rig:at(seconds, periodFor)
		if not G.number(seconds, 0) then
			return false
		end
		local root, scale = model:GetPivot(), model:GetScale()
		-- Validate and sample the entire pose before writing a single CFrame.
		-- A mounted child always sees the current sample of its parent.
		for name, p in pieces do
			local period = if periodFor then periodFor(name) else 4
			p.next = M.sample(p.kind, p.low, p.high, seconds, period)
			if not p.next or p.group.Parent ~= model then
				return false
			end
		end
		for _, p in pieces do
			p.value = p.next
		end
		for _, p in pieces do
			apply(p, root, scale)
		end
		return true
	end
	function rig:reset()
		return self:at(0)
	end
	return rig, count
end
return table.freeze(M)
