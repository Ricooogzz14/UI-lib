local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ricooogzz14/Diamond-UI/refs/heads/main/script.lua"))()

--/ SET THEME
Library:SetTheme({
    Background = Color3.fromRGB(10, 12, 10),
    Accent = Color3.fromRGB(0, 255, 120),
    Text = Color3.fromRGB(235, 240, 235)
})

--/ CREATE WINDOW
local Window = Library:CreateWindow({
    Title = "Window Title",
    Subtitle = "v1.0",
    Size = UDim2.new(0, 700, 0, 470),
    Position = UDim2.new(0.5, -350, 0.5, -235)
})

--/ SET TOGGLE KEY
Library:SetToggleKey({
    Key = Enum.KeyCode.RightControl
})

--/ NOTIFY
Library:Notify({
    Title = "Notification",
    Content = "Message here",
    Duration = 3
})

--/ CREATE TAB
local Tab = Window:CreateTab({
    Name = "Tab",
    Icon = "⚔️"
})

--/ CREATE SECTION
local Section = Tab:CreateSection({
    Name = "Section"
})

--/ CREATE BUTTON
Section:CreateButton({
    Name = "Button",
    Callback = function()
        print("Clicked")
    end
})

--/ CREATE TOGGLE
Section:CreateToggle({
    Name = "Toggle",
    Default = false,
    Callback = function(state)
        print(state)
    end
})

--/ CREATE SLIDER
Section:CreateSlider({
    Name = "Slider",
    Min = 0,
    Max = 100,
    Default = 50,
    Callback = function(value)
        print(value)
    end
})

--/ CREATE DROPDOWN
Section:CreateDropdown({
    Name = "Dropdown",
    Options = {"A", "B", "C"},
    Default = "A",
    Callback = function(option)
        print(option)
    end
})

--/ CREATE MULTI DROPDOWN
Section:CreateMultiDropdown({
    Name = "Multi Dropdown",
    Options = {"A", "B", "C", "D", "E", "F"},
    Callback = function(selectedOptions)
        print(selectedOptions)
    end
})

--/ CREATE TEXTBOX
Section:CreateTextBox({
    Name = "Textbox",
    Placeholder = "Enter ...",
    Default = "",
    Callback = function(text)
        print(text)
    end
})

--/ CREATE KEYBIND
Section:CreateKeybind({
    Name = "Keybind",
    Default = Enum.KeyCode.F,
    Callback = function(keyCode)
        print(keyCode)
    end
})

--/ CREATE COLOR PICKER
Section:CreateColorPicker({
    Name = "Color Picker",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(color)
        print(color)
    end
})

--/ CREATE LABEL
Section:CreateLabel({
    Text = "This is a label"
})

--/ CREATE PARAGRAPH
Section:CreateParagraph({
    Title = "Paragraph",
    Content = "Content"
})

--/ CREATE PROGRESS BAR
local Progress = Section:CreateProgress({
    Name = "Progress bar",
    Value = 0.5
})

Progress:Set(0.8)

--/ CREATE IMAGE
Section:CreateImage({
    Image = "rbxassetid://123456789"
})

--/ CREATE SPACER
Section:CreateSpacer({
    Height = 10
})

--/ MODAL DIALOG (CONFIRM)
local confirmed = Library:Modal({
    Title = "Warning",
    Content = "Are you sure?"
})

--/ PROMPT DIALOG (TEXT INPUT)
local input = Library:Prompt({
    Title = "Input Prompt",
    Content = "Enter your name:",
    Default = "Player"
})

--/ WINDOW METHODS
Window:Show()
Window:Hide()
Window:Toggle()
Window:Destroy()
Window:SetTitle({Text = "New Title"})
Window:SetSubtitle({Text = "New Subtitle"})

--/ CONFIG SYSTEM
Window:SetFlag({Name = "Section", Value = true})
Window:SaveConfig()
Window:LoadConfig({Config = jsonString})
