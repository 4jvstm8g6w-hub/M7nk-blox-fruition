local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "M7nk Hub | Pro Edition",
   LoadingTitle = "جاري تحضير السيطرة...",
   LoadingSubtitle = "أهلاً بك يا M7nk",
   ConfigurationSaving = { Enabled = true, FileName = "M7nkConfig" }
})

-- 1. زر إخفاء/إظهار الواجهة
local ToggleButton = Instance.new("TextButton", game.Players.LocalPlayer.PlayerGui:WaitForChild("RayfieldMain"))
ToggleButton.Name = "M7nkToggle"
ToggleButton.Size = UDim2.new(0, 100, 0, 40)
ToggleButton.Position = UDim2.new(0.02, 0, 0.5, 0)
ToggleButton.Text = "Show/Hide"
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Draggable = true
Instance.new("UICorner", ToggleButton)

local Visible = true
ToggleButton.MouseButton1Click:Connect(function()
   Visible = not Visible
   game.Players.LocalPlayer.PlayerGui:WaitForChild("RayfieldMain").Main.Visible = Visible
end)

-- 2. التبويبات والميزات
local MainTab = Window:CreateTab("السيطرة الشاملة", nil)

-- [الضرب]
MainTab:CreateToggle({
   Name = "Auto Hit",
   Callback = function(Value)
      _G.AutoHit = Value
      while _G.AutoHit do task.wait()
         local t = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
         if t then t:Activate() end
      end
   end
})

-- [التلفيل]
MainTab:CreateToggle({
   Name = "Auto Farm",
   Callback = function(Value)
      _G.AutoFarm = Value
      while _G.AutoFarm do task.wait(0.5)
         local E = workspace:FindFirstChild("Enemies") or workspace:FindFirstChild("NPCs")
         if E then
            for _, v in pairs(E:GetChildren()) do
               if v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                  game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
                  break
               end
            end
         end
      end
   end
})

-- [تجميع الصناديق الجديد]
MainTab:CreateToggle({
   Name = "Auto Chest (تجميع فلوس)",
   Callback = function(Value)
      _G.AutoChest = Value
      while _G.AutoChest do task.wait(0.2)
         for _, v in pairs(workspace:GetDescendants()) do
            if (v.Name:find("Chest")) and v:FindFirstChild("Handle") then
               game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
            end
         end
      end
   end
})

-- [البحث عن فواكه]
MainTab:CreateButton({
   Name = "TP to Fruit",
   Callback = function()
      for _, v in pairs(workspace:GetDescendants()) do
         if v.Name:find("Fruit") and v:FindFirstChild("Handle") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
            Rayfield:Notify({Title = "Fruit Found!", Content = "Teleporting...", Duration = 3})
            break
         end
      end
   end
})

Rayfield:Notify({Title = "M7nk Hub", Content = "تمت إضافة Auto Chest! اضرب الفلوس الآن.", Duration = 6})
