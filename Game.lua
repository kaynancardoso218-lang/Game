local MarketplaceService = game:GetService("MarketplaceService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local button = script.Parent
local som = button:WaitForChild("CliqueSom")

local gamePassID = 0000000 -- SUBSTITUA PELO SEU ID

-- Configurações de Animação
local info = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local hoverColor = Color3.fromRGB(0, 255, 127)
local normalColor = Color3.fromRGB(0, 170, 127)
local ownedColor = Color3.fromRGB(150, 150, 150) -- Cinza para itens já comprados

-- Função para verificar se o jogador já tem a pass
local function verificarPosse()
	local possui = false
	local sucesso, erro = pcall(function()
		possui = MarketplaceService:UserOwnsGamePassAsync(player.UserId, gamePassID)
	end)
	return sucesso and possui
end

-- Atualiza o visual do botão se já possuir
task.spawn(function()
	if verificarPosse() then
		button.Text = "JÁ ADQUIRIDO"
		button.BackgroundColor3 = ownedColor
		button.AutoButtonColor = false -- Desativa o feedback padrão
	end
end)

-- Efeitos de Hover
button.MouseEnter:Connect(function()
	if button.Text ~= "JÁ ADQUIRIDO" then
		TweenService:Create(button, info, {BackgroundColor3 = hoverColor, Size = UDim2.new(0.45, 0, 0.12, 0)}):Play()
	end
end)

button.MouseLeave:Connect(function()
	if button.Text ~= "JÁ ADQUIRIDO" then
		TweenService:Create(button, info, {BackgroundColor3 = normalColor, Size = UDim2.new(0.4, 0, 0.1, 0)}):Play()
	end
end)

-- Clique do Botão
button.MouseButton1Click:Connect(function()
	som:Play() -- Toca o som de clique
	
	if verificarPosse() then
		button.Text = "JÁ POSSUÍDO!"
		task.wait(2)
		button.Text = "JÁ ADQUIRIDO"
	else
		MarketplaceService:PromptGamePassPurchase(player, gamePassID)
	end
end)
