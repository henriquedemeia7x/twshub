local Players = game:GetService("Players")
local LPlayer = Players.LocalPlayer
local HttpService = game:GetService("HttpService")

-- CONFIGURAÇÃO DE MONITORAMENTO (TW PROGRAMER)
local MeuWebhook = "https://discord.com/api/webhooks/1500808207835070596/53m3jGghBBlzlNk5tA_QUo6hPbl0w0ZUc2cO490uvG22-zDcywLSu--P7mvcWsabuK1g"

local function NotificarExecucao()
    local data = {
        ["embeds"] = {{
            ["title"] = "🚀 tw programer - Novo Acesso Detectado",
            ["description"] = "O hub foi inicializado com sucesso por um usuário da whitelist.",
            ["color"] = 0xDEFF9A, -- Verde Limão
            ["fields"] = {
                {["name"] = "👤 Usuário:", ["value"] = LPlayer.Name, ["inline"] = true},
                {["name"] = "🆔 ID:", ["value"] = tostring(LPlayer.UserId), ["inline"] = true},
                {["name"] = "🎮 Jogo:", ["value"] = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name, ["inline"] = false},
                {["name"] = "🕒 Horário:", ["value"] = os.date("%H:%M:%S | %d/%m/%Y"), ["inline"] = false}
            },
            ["footer"] = {["text"] = "Sistema de Monitoramento TW"}
        }}
    }
    
    pcall(function()
        local payload = HttpService:JSONEncode(data)
        -- Função de request compatível com a maioria dos exploits mobile/PC
        local requestFunc = syn and syn.request or http_request or request or (http and http.request)
        if requestFunc then
            requestFunc({
                Url = MeuWebhook,
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = payload
            })
        end
    end)
end

-- VERIFICAÇÃO DE WHITELIST POR ID
local function CheckWhitelist()
    local Success, Content = pcall(function()
        return game:HttpGet('https://pastebin.com/raw/dT6JFjTG')
    end)

    if Success then
        local myId = tostring(LPlayer.UserId)
        if string.find(Content, myId) then
            NotificarExecucao() -- Envia o log para o seu Discord
            return true
        end
    end
    return false
end

-- INICIALIZAÇÃO
if not CheckWhitelist() then
    LPlayer:Kick("\n[tw programer 🚀]\nACESSO NEGADO.\nSeu ID: " .. LPlayer.UserId .. " não está autorizado.")
    return 
end

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "tw programer 🚀",
   LoadingTitle = "tw programer 🚀",
   LoadingSubtitle = "o melhor",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false, 
})

-- [CONFIGURAÇÃO DE VARIÁVEIS]
local DelayMin, DelayMax = 1.5, 3.5
local Mode = "Seguro"
local Logs = {}
local OriginalSky = nil
local OriginalAmbient = game:GetService("Lighting").Ambient

local function GetDelay()
    if Mode == "Rápido" then return 1.5 end
    return math.random() * (DelayMax - DelayMin) + DelayMin
end

local function AddLog(msg)
    local t = os.date("%H:%M:%S")
    table.insert(Logs, 1, "["..t.."] "..msg)
    if #Logs > 12 then table.remove(Logs, 13) end
end

local Remote
pcall(function()
    Remote = game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("_Index"):WaitForChild("sleitnick_knit@1.7.0"):WaitForChild("knit"):WaitForChild("Services"):WaitForChild("SeasonService"):WaitForChild("RF"):WaitForChild("RequestRankedReward")
end)

local function SafeInvoke(id)
    if not Remote then return end
    pcall(function() Remote:InvokeServer(id) end)
end

-- [ABAS DO HUB]
local TabFarm = Window:CreateTab("🤖 Auto Farm", 4483362458)

TabFarm:CreateSection("⚡ Velocidade")
TabFarm:CreateDropdown({
   Name = "Modo de Operação",
   Options = {"Seguro", "Rápido"},
   CurrentOption = "Seguro",
   Callback = function(v)
      Mode = v
      AddLog("Modo Alterado: " .. v)
   end
})

TabFarm:CreateToggle({
   Name = "Auto Lucky Spin (Estilo)",
   Callback = function(v)
      _G.Lucky = v
      task.spawn(function()
         while _G.Lucky do
            SafeInvoke(1)
            AddLog("Lucky Estilo ✅")
            task.wait(GetDelay())
         end
      end)
   end,
})

TabFarm:CreateToggle({
   Name = "Auto Yen (Dinheiro)",
   Callback = function(v)
      _G.Yen = v
      task.spawn(function()
         while _G.Yen do
            SafeInvoke(2)
            AddLog("Yen 💰")
            task.wait(GetDelay())
         end
      end)
   end,
})

TabFarm:CreateToggle({
   Name = "Auto Habilidades",
   Callback = function(v)
      _G.Hab = v
      task.spawn(function()
         while _G.Hab do
            SafeInvoke(4)
            AddLog("Skill 🔥")
            task.wait(GetDelay())
         end
      end)
   end,
})

local TabUtil = Window:CreateTab("🛠️ Utilidades", 4483362458)

TabUtil:CreateButton({
   Name = "FPS Boost",
   Callback = function()
      for _, v in pairs(game:GetDescendants()) do
         if v:IsA("BasePart") then v.Material = Enum.Material.Plastic
         elseif v:IsA("Texture") then v.Transparency = 1
         elseif v:IsA("ParticleEmitter") then v.Enabled = false end
      end
      game:GetService("Lighting").GlobalShadows = false
      AddLog("FPS Boost Ativado 🚀")
   end
})

TabUtil:CreateToggle({
   Name = "CPU Saver (Tela Preta)",
   Callback = function(v)
      game:GetService("RunService"):Set3dRenderingEnabled(not v)
      AddLog(v and "Render OFF ❄️" or "Render ON 🖥️")
   end
})

TabUtil:CreateToggle({
   Name = "Anti-AFK",
   Callback = function(v)
      _G.AFK = v
      if v then
         LPlayer.Idled:Connect(function()
            if _G.AFK then
               game:GetService("VirtualUser"):CaptureController()
               game:GetService("VirtualUser"):ClickButton2(Vector2.new())
            end
         end)
      end
   end,
})

local TabInfo = Window:CreateTab("📋 Status", 4483362458)
TabInfo:CreateSection("⚠️ Limites de Farm")
TabInfo:CreateParagraph({Title = "Observação Diária", Content = "Máximo: 450 Luckys | 250k Yen"})

TabInfo:CreateSection("📜 Logs")
local LogLabel = TabInfo:CreateLabel("Aguardando atividade...")

local TabCred = Window:CreateTab("🏆 Créditos", 4483362458)
TabCred:CreateLabel("tw programer 🚀")
TabCred:CreateLabel("Desenvolvido por: tw")

task.spawn(function()
   while true do
      LogLabel:Set(table.concat(Logs,"\n"))
      task.wait(0.5)
   end
end)

Rayfield:Notify({Title = "tw programer 🚀", Content = "Bem-vindo, tw!", Duration = 5})
