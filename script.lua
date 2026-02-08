local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "RC2",
   Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Refinery Caves 2",
   LoadingSubtitle = "by Diddy",
   ShowText = "Rayfield", -- for mobile users to unhide rayfield, change if you'd like
   Theme = "Ocean", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "U", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false, -- Prevents Rayfield from warning when the script has a version mismatch with the interface

   ConfigurationSaving = {
      Enabled = true,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "RF2DiddyScript"
   },

   Discord = {
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that will be accepted by the system, can be RAW file links (pastebin, github etc) or simple strings ("hello","key22")
   }
})

local FarmTab = Window:CreateTab("Farms", nil) -- Title, Image
local Section = FarmTab:CreateSection("Player Farms")

local Keybind = FarmTab:CreateKeybind({
   Name = "AbyssaliteTeleport",
   CurrentKeybind = "Q",
   HoldToInteract = false,
   Flag = "AbyssaliteTeleport", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Keybind)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7125.6875, -711.81103515625, -2536.3935546875)
   end,
})

local Keybind = FarmTab:CreateKeybind({
   Name = "RefineTeleport",
   CurrentKeybind = "E",
   HoldToInteract = false,
   Flag = "RefineTeleport", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Keybind)
tweenService, tweenInfo = game:GetService("TweenService"), TweenInfo.new(0, Enum.EasingStyle.Linear)tweenService:Create(game:GetService("Players")["LocalPlayer"].Character.HumanoidRootPart, tweenInfo, {CFrame = CFrame.new(1571, 30.00008201599121, -476)}):Play()
   end,
})

local perfectHitEnabled = false -- Track the toggle state

local Keybind = FarmTab:CreateKeybind({
    Name = "Perfect Hit (Keybind)",
    CurrentKeybind = "C",
    HoldToInteract = false,
    Flag = "PoorPH",
    Callback = function(Keybind)
        if exploitSupported then
            Rayfield:Notify({
                Title = "Warning",
                Content = "Your exploit supports advanced methods. Use the toggle instead.",
                Duration = 8.5,
                Image = "message-circle-warning",
            })
            return
        end
        
        -- Toggle the state
        perfectHitEnabled = not perfectHitEnabled
        
        if perfectHitEnabled then
            Rayfield:Notify({
                Title = "Perfect Hit",
                Content = "Enabled - Running continuously",
                Duration = 3,
                Image = "check",
            })
            
            -- Loop continuously while enabled
            while perfectHitEnabled do
                local ohTable1 = {
                    ["Alpha"] = 1,
                    ["ResponseTime"] = 0.76456
                }
                game:GetService("ReplicatedStorage").Events.Tools.Attack:FireServer(ohTable1)
                task.wait(0.1) -- Adjust delay between attacks (0.1 seconds)
            end
        else
            Rayfield:Notify({
                Title = "Perfect Hit",
                Content = "Disabled",
                Duration = 3,
                Image = "x",
            })
        end
    end,
})

local Toggle = FarmTab:CreateToggle({
   Name = "FGH",
   CurrentValue = false,
   Flag = "FGH", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Value)
   -- Teleport script for Refinery Caves 2
local local_player = game:GetService("Players").LocalPlayer
local workspace = game:GetService("Workspace")

-- Configuration
local ITEM_LOCATION = Vector3.new(0, 0, 0) -- This will be set when you press the first key
local isTeleportedToItem = false

-- Keybinds
local TO_ITEM_KEY = Enum.KeyCode.F
local TO_DROP_KEY = Enum.KeyCode.G
local TO_RETURN_KEY = Enum.KeyCode.H

-- Main loop
while true do
    -- Check for key presses
    if game:GetService("UserInputService"):IsKeyDown(TO_ITEM_KEY) then
        -- Find an item on the ground
        local grab = workspace.Grab
        for _, item in grab:GetChildren() do
            local owner = item:FindFirstChild("Owner")
            if not owner or owner.Value ~= local_player then
                continue
            end
            
            local primary = item.PrimaryPart
            if not primary then
                continue
            end
            
            -- Set the item location
            ITEM_LOCATION = primary.Position
            isTeleportedToItem = true
            
            -- Teleport to item
            local_player.Character:SetPrimaryPartCFrame(CFrame.new(ITEM_LOCATION + Vector3.new(0, 3, 0)))
            print("Teleported to item location")
            break
        end
    end
    
    if game:GetService("UserInputService"):IsKeyDown(TO_DROP_KEY) then
        -- Teleport to drop location
        local_player.Character:SetPrimaryPartCFrame(CFrame.new(1583, 30, -521))
        print("Teleported to drop location")
    end
    
    if game:GetService("UserInputService"):IsKeyDown(TO_RETURN_KEY) then
        -- Teleport to return location
        local_player.Character:SetPrimaryPartCFrame(CFrame.new(-7136, -712, -2544))
        print("Teleported to return location")
    end
    
    task.wait(0.1)
end
   end,
})

local MoveTab = Window:CreateTab("Movement", 4483362458) -- Title, Image
local Section = MoveTab:CreateSection("Movement")

local Slider = MoveTab:CreateSlider({
   Name = "Speed",
   Range = {0, 300},
   Increment = 5,
   Suffix = "Speed",
   CurrentValue = 30,
   Flag = "Slider1", -- A flag is the identifier for the configuration file, make sure every element has a different flag if you're using configuration saving to ensure no overlaps
   Callback = function(Value)
        getgenv().UIAlive = false
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = (Value)
   end,
})

local MiscTab = Window:CreateTab("Misc", 4483362458) -- Title, Image
local Section = MiscTab:CreateSection("Misc")

local Button = MiscTab:CreateButton({
   Name = "Destroy",
  Callback = function()
    getgenv().UIAlive = false
    fghRunning = false
    perfectHitEnabled = false
    Rayfield:Destroy()
end,
})
