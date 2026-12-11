Loading:
```lua
local Volt2 = loadstring(game:HttpGet("https://raw.githubusercontent.com/w7kan/Volt2/refs/heads/main/Versions/Latest.lua"))()
```

Init (has to be the last called Volt2 function/in the end of the script), required:
```lua
Volt2:init()
```

Window:
```lua
local your_config = {
	Name = "My Hub",
	Author = "Author",
	Draggable = false, -- not necessary, false is default
	Keybind = Enum.KeyCode.RightControl, -- not necesarry, RCtrl is default
	Effects = {
		TopBarClick = false, -- enables top bar click effect
		Gradient = false -- enables a gradient menu stroke
	},
	CloseCallback = function()
		-- runs when user destroys the window
	end
}

local window = Volt2:CreateWindow(your_config) -- create a window for your config
```

Utilities ---------

Top bar Stat (only one allowed, will be near the ping stat):
```lua
Window:CreateStat({
	Default = "Farming", -- default value for the stat
	Suffix = "fps" -- not necessary. determines a stat label's suffix, for example - 240fps (recommended using only for numbers)
})
```
```lua
stat:Set(value) - will set stat to the value (any value that can be converted to string), will be converted to string
```

Notify:
```lua
Window:Notify({
	Title = "Notification",
	Description = "A description for Notification",
	Success = false, -- not necessary. makes the notification green
	Warning = false, -- not necessary. makes the notification yellow
	Error = false, -- not necessary. makes the notification red
	Duration = 5 -- not necessary, 5 is default. determines a notification`s duration, 3 is minimum and 10 is maximum
})
```

Menu ---------

Category:
```lua
local category = window:CreateCategory({
	Title = "Category"
})
```

Tab:
```lua
local tab = category:CreateTab({
  Title = "Tab"
})
```
```lua
tab:Select() -- will select the tab
```

Section:
```lua
local section = tab:CreateSection({
	Title = "Section",
	Row = 1 -- determines which row the section will be in (1 or 2)
})
```

Elements ---------


Available keybinds for buttons and toggles (can be entered in both lowercase and uppercase):

Keys 1-10 - "One-Zero"

Keys A-Z - "A-Z"

Tab - "Tab"

CapsLock - "CapsLock"

Enter - "Return"

Space - "Space"

Left Shift - "LeftShift"

Right Shift - "RightShift"

Left Control - "LeftControl"

Right Control - "RightControl"

Left Alt - "LeftAlt"

Right Alt - "RightAlt"


Button:
```lua
section:CreateButton({
	Title = "Button",
	Description = "A very useful description", -- not necessary
	ButtonText = "Click", -- not necessary, "Click" is default
	Cooldown = 0.5, -- not necessary, 0 is default. determines a button`s cooldown
	Keybind = { -- not necessary, add this block if you need a keybind
		Key = "Q", -- available keybinds are listed above
		Bindable = true -- not necessary, false is default. determines whether the user will be able to set their own keybind
	},
	Callback = function()
		-- your function (will be called with the button`s press). Example - print("Pressed a button")
	end
})
```
```lua
button:Activate(ignoreCooldown) -- will simulate user's click. second argument (boolean) determines whether button's cooldown will be ignored or not
```

Toggle:
```lua
section:CreateToggle({
	Title = "Toggle",
	Description = "A very useful description",
	Cooldown = 0.5, -- not necessary, 0 is default. determines a toggle`s cooldown
	Enabled = false, -- not necessary, false is default. sets a default toggle`s state
	Keybind = { -- not necessary, add this block if you need a keybind
		Key = "Q", -- available keybinds are listed above
		Bindable = true, -- not necessary, false is default. determines whether the user will be able to set their own keybind
    	Hold = true, -- not necessary, false is default. determines whether the keybind has to be holding for `true` state
    	HideStatus = false -- not necessary, false is default. determines whether the overlay with the current state will be displayed (hold mode too)
	},
	Callback = function(state)
		-- your function(will be called with the toggle`s trigger). state returns a new toggle`s state(boolean). Example - print(state) -- will show true or false
	end
})
```
```lua
toggle:Set(value, ignoreCooldown) -- will set the toggle to the new value (boolean). second argument (boolean) determines whether toggle's cooldown will be ignored or not
```

Slider:
```lua
section:CreateSlider({
	Title = "Slider",
	Description = "A very useful description", -- not necessary
	Min = 0, -- not necessary, 0 is default. determines a slider's minimum value
	Max = 150,  -- not necessary, 100 is default. determines a slider's maximum value
	Step = 5, -- not necessary, 1 is default. determines a slider's value step
	Default = 50, -- not necessary, Min is default. determines a slider's default value (will clamp to the nearest step)
	Suffix = "pcs", -- not necessary. determines a value label's suffix, for example - 100pcs
	Callback = function(value)
		-- your function(will be called with the slider's value change). value returns a new slider's value. Example - your_value = value -- will change your value to new slider's one
	end
})
```
```lua
slider:Set(value) -- will set the slider to the new value (int) and automatically clamp it to the nearest step
```

Number Input:
```lua
section:CreateNumberInput({
	Title = "Number Input",
	Description = "A very useful description", -- not necessary
	Min = 0, -- not necessary, 0 is default. determines a number input's minimum value
	Max = 150, -- not necessary, 100 is default. determines a number input's maximum value
	Default = 50, -- not necessary, Min is default. determines a number input's default value
	DecimalsAllowed = true, -- not necessary, false is default. determines whether the user will be able to use decimal values
	AdvancedSteps = { -- not necessary. add this block if you want user to set their own step
		Step = 5 -- not necessary, 1 is default. determines a number input's value increasing/decreasing step
	},
	Callback = function(value)
		-- your function(will be called with the number input's value change). value returns a new number input's value. Example - your_value = value -- will change your value to new number input's one
	end
})
```
```lua
numberInput:Set(value) -- will set the number input to new value (int)
```

String input:
```lua
section:CreateStringInput({
	Title = "String Input",
	Description = "A very useful description", -- not necessary
	Default = "MyString", -- not necessary. determines a default string
	SpacesAllowed = false, -- not necessary, false is default. determines whether the user is allowed to use spaces and tabs
	Callback = function(str)
		-- your function(will be called with the string input's value change). str returns a new number input's string. Example - your_value = str -- will change your value to new string input's string
	end
})
```
```lua
stringInput:Set(value) -- will set the string input to the new value (string)
```

Dropdown:
```lua
section:CreateDropdown({
	Title = "Dropdown",
	Description = "A very useful description", -- not necessary
	Items = {"Item 1", "Item 2", "Item 3", "Item 4", "Item 5"}, -- dropdown`s items (only string allowed)
	Default = "Item 1", -- not necessary. determines a default selected item
	AllowNone = true, -- not necessary, false is default. determines whether it will be possible to choose nothing (if not default, first value will be chosen)
	Callback = function(selected)
		-- your function(will be called with the dropdown's selected item change). selected returns a new selected string. Example - your_value = selected -- will change your value to new dropdown`s selected string(item)
	end
})
```
```lua
dropdown:Refresh(list) -- will refresh the dropdown to the new list (automatically selects item selected before, if selected item is not in the new list - it removes)
```

MultiDrop:
```lua
section:CreateMultiDrop({
	Title = "MultiDrop",
	Description = "A very useful description", -- not necessary
	Items = {"Item 1", "Item 2", "Item 3", "Item 4", "Item 5"}, -- multidrop`s items (only string allowed)
	Default = {"Item 1", "Item 2"}, -- not necessary. determines a default selected item`s
	AllowNone = true, -- not necessary, false is default. determines whether it will be possible to choose nothing (if not default, first value will be chosen)
	Callback = function(selected)
		-- your function(will be called with the multidrop's selected table change). selected returns a new table with selected item`s strings. Example - your_table = selected -- will change your table to new multidrop`s table with selected item`s strings
	end
})
```
```lua
multiDrop:Refresh(list) -- will refresh the multidrop to the new list (automatically selects items selected before, if selected item is not in the new list - it removes)
```

Status:
```lua
section:CreateStatus({
	Title = "Status",
	Description = "A very useful description", -- not necessary
	Type = "int", -- determines the type of value in the status. "int" for numbers (automatically converts it to string) and "string" for strings
	Default = 100, -- not necessary. determines a default status
	Suffix = "ms" -- not necessary. determines a status label's suffix, for example - 100ms (only for "int" mode)
})
```
```lua
status:Set(value) -- will set status to the new value (int or string)
```

Divider:
```lua
section:CreateDivider()
```
