local function getWeapon(player)
	local character = player.Character

	if not character then
		return nil
	end

	-- أي Tool مجهز حاليًا
	for _, object in ipairs(character:GetChildren()) do
		if object:IsA("Tool") then
			return object
		end
	end

	return nil
end

-- الاستخدام:
local tool = getWeapon(player)

local weaponName = tool and tool.Name or "بدون سلاح"
local armed = tool ~= nil

text.Text = string.format(
	"%s\n%s\n%.0f studs",
	weaponName,
	player.Name,
	distance
)

if armed then
	text.TextColor3 = Color3.fromRGB(255, 40, 40)
else
	text.TextColor3 = Color3.new(1, 1, 1)
end
