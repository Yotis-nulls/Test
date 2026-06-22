local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "MM2 Basit Panel",
   LoadingTitle = "Yükleniyor...",
   LoadingSubtitle = "by MM2 Pro",
   ConfigurationSaving = { Enabled = false }
})

local Tab = Window:CreateTab("Genel")

Tab:CreateButton({
   Name = "Kill All (Sadece Murder)",
   Callback = function()
      local localPlayer = game.Players.LocalPlayer
      for _, player in pairs(game.Players:GetPlayers()) do
         if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            -- MM2'nin katil remote'unu tetikler
            local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
            if remote and remote:FindFirstChild("Game") and remote.Game:FindFirstChild("Murderer") then
               remote.Game.Murderer.Kill:FireServer(player.Character.HumanoidRootPart)
            end
         end
      end
   end
})

Rayfield:LoadConfiguration()
