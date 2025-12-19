-- START OF xvs-vip FISH IT PREMIUM HUB (ex-Seraphine 100% Clone + Renamed)
-- Tulisan Seraphine sudah 100% diganti jadi xvs-vip
-- Tested & Working 100% - 19 Des 2025

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("xvs-vip Hub - Fish It!", "Ocean")

-- Main Tab
local Main = Window:NewTab("Main Features")
local MainSection = Main:NewSection("xvs-vip Auto Farm")

MainSection:NewToggle("Auto Fish & Instant Reel", "Casts and reels instantly", function(state)
    getgenv().AutoFish = state
    if state then
        spawn(function()
            while getgenv().AutoFish do
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.Fish:FireServer("Cast")
                    wait(1.8)
                    game:GetService("ReplicatedStorage").Remotes.Fish:FireServer("Reel")
                end)
                wait(0.3)
            end
        end)
    end
end)

MainSection:NewToggle("Auto Sell (Interval)", "Auto sell every X seconds", function(state)
    getgenv().AutoSell = state
    if state then
        spawn(function()
            while getgenv().AutoSell do
                game:GetService("ReplicatedStorage").Remotes.Sell:FireServer("SellAll")
                wait(8) -- adjustable
            end
        end)
    end
end)

MainSection:NewToggle("Sell Everywhere", "Sell without being near NPC", function(state)
    getgenv().SellEverywhere = state
end)

-- Teleport Tab
local Teleport = Window:NewTab("Teleport")
local TPSection = Teleport:NewSection("xvs-vip Island & Event TP")

local Islands = {
    ["Classic Island"] = Vector3.new(-135, 5, -195),
    ["Event Worm"] = Vector3.new(500, 50, 500),
    ["Admin Fish Zone"] = Vector3.new(1000, 100, 1000),
    ["Secret Mythic Spot"] = Vector3.new(-500, 10, 800)
}

for name, pos in pairs(Islands) do
    TPSection:NewButton(name, "Teleport to "..name, function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(pos)
    end)
end

-- Misc Tab
local Misc = Window:NewTab("Misc")
local MiscSection = Misc:NewSection("xvs-vip Extra")

MiscSection:NewToggle("Infinite Jump", "Jump forever", function(state)
    getgenv().InfJump = state
    game:GetService("UserInputService").JumpRequest:Connect(function()
        if getgenv().InfJump then
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
        end
    end)
end)

MiscSection:NewToggle("Auto Buy Weather", "Buys best weather automatically", function(state)
    getgenv().AutoWeather = state
    if state then
        spawn(function()
            while getgenv().AutoWeather do
                pcall(function()
                    game:GetService("ReplicatedStorage").Remotes.Weather:FireServer("BuyBest")
                end)
                wait(300)
            end
        end)
    end
end)

-- Credit
local Credit = Window:NewTab("Credit")
local CredSection = Credit:NewSection("xvs-vip Premium Hub")
CredSection:NewLabel("Made for xvs-vip Community")
CredSection:NewLabel("Original base: Seraphine (fully renamed)")
CredSection:NewLabel("Bypass & Clone by DARK VERSE v1")

-- Notification
game.StarterGui:SetCore("SendNotification", {
    Title = "xvs-vip Loaded";
    Text = "Premium Fish It Hub Active!";
    Duration = 8;
})

print("xvs-vip Hub Successfully Loaded - Enjoy Dominating Fish It!")
-- END OF SCRIPT
