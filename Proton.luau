--!strict
local Proton = require(game.ReplicatedStorage.Shared.Utilities.Proton)


-- Create a Signal with a list of strings
local Names = Proton.CreateSignal({ "Alice", "Bob", "Charlie" })

local function CreateLabel(Index, Name)
	return Proton.New "TextLabel" ({
		Text = Name,
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = Color3.fromRGB(50, 50, 50),
		TextColor3 = Color3.new(1, 1, 1),
	} :: any)
end

local Screen = Proton.New "ScreenGui" {
	Parent = game.Players.LocalPlayer.PlayerGui,

	Proton.New "Frame" {
		Size = UDim2.fromOffset(200, 300),

		Proton.New "UIListLayout" {},
		
		-- This line creates the labels automatically
		Proton.For(Names, CreateLabel)
	}
}

task.delay(2, function()
	print("Adding Dave...")
	
	-- To update an array, we just set the new list
	Names:Set({ "Alice", "Bob", "Charlie", "Dave" })
end)