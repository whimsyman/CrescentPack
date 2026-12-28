-- World | Fit a grip-authored prop to an R6 or R15 hand and remove the full assembly on unequip.
-- Call mount(character, template, grip) with a trusted imported Model and a Crescent Grip module. Keep the returned handle and call handle:detach() on unequip.
local G = require(script.Parent.Guard)
local HeldProp = {}

function HeldProp.matches(hand, wanted, actual, scale)
	return (hand == "RightHand" or hand == "Right Arm")
		and G.id(wanted)
		and actual == wanted
		and G.number(scale, 0.9999, 1.0001)
end

local function rigid(cf)
	if typeof(cf) ~= "CFrame" then
		return false
	end
	local x, y, z = cf.XVector, cf.YVector, cf.ZVector
	return cf.Position.Magnitude <= 16
		and math.abs(x.Magnitude - 1) < 0.001
		and math.abs(y.Magnitude - 1) < 0.001
		and math.abs(z.Magnitude - 1) < 0.001
		and (x:Cross(y) - z).Magnitude < 0.001
end

function HeldProp.mount(character, template, grip)
	if typeof(character) ~= "Instance" or not character:IsA("Model") or type(grip) ~= "table" then
		return nil, "Missing rig"
	end
	if typeof(template) ~= "Instance" or not template:IsA("Model") or not template.Archivable then
		return nil, "Missing model"
	end
	if not HeldProp.matches(grip.handName, grip.propName, template.Name, template:GetScale()) then
		return nil, "Model or scale mismatch"
	end
	if not rigid(grip.handToProp) or not rigid(grip.handToHandle) or typeof(grip.contact) ~= "Vector3" or not (grip.contact.Magnitude <= 64) then
		return nil, "Invalid grip"
	end
	local hand = character:FindFirstChild(grip.handName)
	if not hand or not hand:IsA("BasePart") then
		return nil, "Missing hand"
	end
	if character:FindFirstChild("CrescentHeldProp") or character:FindFirstChildOfClass("Tool") then
		return nil, "Already equipped"
	end
	local copy = template:Clone()
	if not copy then
		return nil, "Clone failed"
	end
	local function fit()
		local parts = {}
		for _, item in copy:GetDescendants() do
			if item:IsA("BasePart") then
				item.Anchored = false
				item.CanCollide = false
				item.CanTouch = false
				item.CanQuery = false
				item.Massless = true
				table.insert(parts, item)
			elseif not (item:IsA("Model") or item:IsA("Folder") or item:IsA("DataModelMesh") or item:IsA("SurfaceAppearance") or item:IsA("Decal") or item:IsA("Attachment")) then
				return false, "Use an unrigged model"
			end
		end
		if #parts == 0 or #parts > 128 then
			return false, "Invalid part count"
		end
		copy:PivotTo(hand.CFrame * grip.handToProp)
		-- Save a single fixed local frame per mesh. Keep the joints on
		-- the disposable clone so cleanup leaves no attachments on the rig.
		for _, part in parts do
			local joint = Instance.new("Weld")
			joint.Name = "CrescentGrip"
			joint.C0 = hand.CFrame:ToObjectSpace(part.CFrame)
			joint.Part0, joint.Part1 = hand, part
			joint.Parent = part
		end
		copy.Name = "CrescentHeldProp"
		copy.Parent = character
		return true
	end
	local ok, result, reason = pcall(fit)
	if not ok or not result then
		copy:Destroy()
		return nil, reason or "Fit failed"
	end
	local handle = { model = copy, hand = hand }
	-- A drawn bowstring has a moving centre. Two thin beams replace the
	-- baked string until release. The attachment on the draw hand is
	-- removed even if the caller destroys the model without detaching.
	local drawing
	local function release()
		if drawing then
			drawing.cord.Transparency = drawing.previous
			for _, obj in drawing.cleanup do
				obj:Destroy()
			end
			drawing = nil
		end
	end
	function handle:setDrawn(enabled)
		if not enabled then
			release()
			return true
		end
		if drawing then
			return true
		end
		local cord = copy:FindFirstChild("PeregrineBow_RestString", true)
		local other = character:FindFirstChild("LeftHand") or character:FindFirstChild("Left Arm")
		if copy.Parent ~= character or grip.propName ~= "PeregrineBow" or not cord or not cord:IsA("BasePart") or not other or not other:IsA("BasePart") then
			return false, "Missing bowstring or hand"
		end
		local nock = Instance.new("Attachment")
		nock.Name = "CrescentNock"
		nock.Position = Vector3.new(0, if other.Name == "LeftHand" then -0.15 else -1, 0)
		nock.Parent = other
		drawing = { cord = cord, previous = cord.Transparency, cleanup = { nock } }
		for _, side in {1, -1} do
			local root = Instance.new("Attachment")
			root.Name = "CrescentBowTip"
			local at = Vector3.new(grip.contact.X, grip.contact.Y * side, grip.contact.Z)
			local world = (hand.CFrame * grip.handToHandle):PointToWorldSpace(at)
			root.Position = cord.CFrame:PointToObjectSpace(world)
			root.Parent = cord
			table.insert(drawing.cleanup, root)
			local beam = Instance.new("Beam")
			beam.Name = "CrescentString"
			beam.Attachment0, beam.Attachment1 = root, nock
			beam.FaceCamera = true
			beam.Width0, beam.Width1 = 0.022, 0.022
			beam.Transparency = NumberSequence.new(0)
			beam.Segments = 1
			beam.Parent = root
		end
		cord.Transparency = 1
		return true
	end
	copy.Destroying:Once(release)
	local point = grip.handToHandle:PointToWorldSpace(grip.contact)
	function handle:contactPosition()
		if copy.Parent == character and hand.Parent == character then
			return hand.CFrame:PointToWorldSpace(point)
		end
		return nil
	end
	function handle:detach()
		release()
		copy:Destroy()
	end
	return handle
end

return HeldProp
