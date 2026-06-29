local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Menu Aleatório",
   LoadingTitle = "Carregando Interface...",
   LoadingSubtitle = "por Gemini",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MenuAleatorioConfig",
      FileName = "ConfigPrincipal"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = true
   },
   KeySystem = false
})

-- Abas
local TabGeral = Window:CreateTab("Início", 4483362458) -- Ícone padrão

-- Elementos da Aba Geral
local Section = TabGeral:CreateSection("Funções Simples")

local Button = TabGeral:CreateButton({
   Name = "Dar um Olá!",
   Callback = function()
       Rayfield:Notify({
          Title = "Olá!",
          Content = "Você clicou no botão! Tenha um ótimo dia.",
          Duration = 5,
          Image = 4483362458,
       })
   end,
})

local Slider = TabGeral:CreateSlider({
   Name = "Velocidade do Personagem (WalkSpeed)",
   Range = {16, 100},
   Increment = 1,
   Suffix = " studs",
   CurrentValue = 16,
   Flag = "SliderSpeed",
   Callback = function(Value)
       if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
           game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = Value
       end
   end,
})

local Toggle = TabGeral:CreateToggle({
   Name = "Modo Noturno (Visual)",
   CurrentValue = false,
   Flag = "ToggleModoNoturno",
   Callback = function(Value)
       if Value then
           game:GetService("Lighting").ClockTime = 0
       else
           game:GetService("Lighting").ClockTime = 14
       end
   end,
})

Rayfield:Notify({
   Title = "Sucesso!",
   Content = "O script foi carregado perfeitamente.",
   Duration = 5,
   Image = 4483362458,
})
