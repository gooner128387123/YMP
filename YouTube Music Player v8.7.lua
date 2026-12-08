local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

getgenv().YMP = getgenv().YMP or false

if getgenv().YMP then
	return
end

getgenv().YMP = true
task.wait(0.5)

local cloneref_ = cloneref or function(p1)
	return p1
end
local tweenInfo = TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo2 = TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local t1 = {
	Ordem = "relevance",
	Data = "any",
	Duracao = "any",
	Pagina = 1
}
local tweenInfo3 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local ordem = "relevance"
local data = "any"
local duracao = "any"
local t2 = {
	"relevance",
	"view"
}
local t3 = {
	"any",
	"hours",
	"today",
	"week",
	"month",
	"year"
}
local t4 = {
	"any",
	"short",
	"medium",
	"long"
}
local t5 = {}
local t6 = {}
local t7 = {}
local t8 = {}
local t9 = {}
local t10 = {}
local t11 = {}
local v22 = cloneref_(game:GetService("CoreGui"))
local v23 = cloneref_(game:GetService("StarterGui"))
local ScreenGui = Instance.new("ScreenGui")

ScreenGui.Parent = v22
ScreenGui.IgnoreGuiInset = true

local v25 = cloneref_(game:GetService("HttpService"))
local v26 = cloneref_(game:GetService("Lighting"))
local v27 = cloneref_(game:GetService("Players"))
local UserId = v27.LocalPlayer.UserId
local v29 = v27.LocalPlayer.LocaleId:lower()
local v30 = cloneref_(game:GetService("LogService"))
local v31 = cloneref_(game:GetService("TweenService"))

cloneref_(Instance.new("Sound"))

local v32 = cloneref_(game:GetService("SoundService"))
local v33 = cloneref_(game:GetService("Workspace"))

cloneref_(game:GetService("RunService"))
cloneref_(game:GetService("TextService"))

local v34 = cloneref_(game:GetService("UserInputService"))
local v35 = cloneref_(game:GetService("GroupService"))
local CurrentCamera = v33.CurrentCamera
local u37 = false
local u38 = false
local ScreenGui2
local n1 = 1
local s1 = "Todos"
local u42 = false
local u43 = false
local n2 = 0
local u45
local tweenInfo4 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo5 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo6 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local u49 = true
local u50 = false
local WebSocket_ = WebSocket or websocket or Websocket or syn and syn.websocket or nil
local u52 = false
local u53 = false
local s2 = "Auto"
local u55
local u56 = false
local MiniVideo_
local uDim2
local u59 = false
local u60 = false
local u61 = false
local u62 = false
local tween
local n3 = 0
local text
local u66 = false
local layoutOrder = 0
local uDim22 = UDim2.new(0, 4, 0, 4)
local uDim23 = UDim2.new(0, 4, 1, 4)
local u70 = true
local tween2
local tween3
local u73 = false
local request_ = request or http_request or syn_request or syn and syn.request or http and http.request or fluxus and fluxus.request or getgenv and getgenv().request or http and http.request_async
local setclipboard_ = setclipboard or toclipboard or syn and syn.write_clipboard or fluxus and fluxus.setclipboard
local gethwid_ = gethwid and gethwid() or syn and syn.gethwid and syn.gethwid() or fluxus and fluxus.gethwid and fluxus.gethwid() or getgenv and getgenv().hwid or UserId

do
	local clonefunction_ = typeof(clonefunction) == "function" and clonefunction or nil
	local pcall_ = clonefunction_ and clonefunction_(pcall) or pcall
	local typeof_ = clonefunction_ and clonefunction_(typeof) or typeof

	CheckRequest = function()
		local ishooked_ = pcall_(function()
			return ishooked
		end) and ishooked or nil
		local restorefunction_ = pcall_(function()
			return restorefunction
		end) and restorefunction

		restorefunction_ = restorefunction_ or nil

		if typeof_(restorefunction_) == "function" and typeof_(ishooked_) == "function" then
			local v82, v83 = pcall_(ishooked_, ishooked_)

			if v82 and v83 then
				pcall_(restorefunction_, ishooked_)
			end
		end

		if typeof_(ishooked_) == "function" then
			local v84, v85 = pcall_(ishooked_, request_)

			if v84 and v85 then
				return false
			end

			local v86, v87 = pcall_(ishooked_, game.HttpGet)

			if v86 and v87 then
				return false
			end
		end

		return true
	end
end

if not CheckRequest() then
	return
end

do
	local ok, result = pcall(game.HttpGet, game, "https://raw.githubusercontent.com/Dan41/Roblox-Scripts/refs/heads/main/Youtube%20Music%20Player/Versao")

	if not ok or not result or not CheckRequest() then
		return
	end

	local v90 = result:gsub("%s+", ""):gsub("[^%w.]", "")

	if v90 == "off" then
		return
	end

	if v90 ~= "8.7" then
		getgenv().YMP = false
		loadstring(game:HttpGet("https://raw.githubusercontent.com/Dan41/Roblox-Scripts/refs/heads/main/Youtube%20Music%20Player/YoutubeMusicPlayer.lua", true))()

		return
	end
end

do
	local ok, result = pcall(function()
		return game:HttpGet("https://raw.githubusercontent.com/Dan41/Roblox-Scripts/refs/heads/main/Youtube%20Music%20Player/Notifications")
	end)

	if ok then
		local ok2, result2 = pcall(function()
			return v25:JSONDecode(result)
		end)

		if ok2 and result2 then
			local v95 = (result2.title or ""):gsub("%s+", "")
			local v96 = (result2.text or ""):gsub("%s+", "")

			if v95 ~= "" or v96 ~= "" then
				v23:SetCore("SendNotification", {
					Title = result2.title or "Empty",
					Text = result2.text or "Empty",
					Icon = "rbxassetid://83758613781843",
					Duration = 10
				})
				task.wait()
			end
		end
	end
end

Carregar = function()
	if u37 then
		u37 = false
		u38 = false

		if ScreenGui2 then
			local ImageLabel = ScreenGui2:FindFirstChildWhichIsA("ImageLabel")

			if ImageLabel then
				local tween4 = v31:Create(ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					Position = UDim2.new(0.5, 0, -0.5, 0),
					BackgroundTransparency = 1,
					ImageTransparency = 1
				})

				tween4:Play()
				tween4.Completed:Connect(function()
					if ScreenGui2 then
						ScreenGui2:Destroy()
						ScreenGui2 = nil
					end
				end)
			else
				ScreenGui2:Destroy()
				ScreenGui2 = nil
			end
		end
	else
		u37 = true
		ScreenGui2 = Instance.new("ScreenGui")
		ScreenGui2.Parent = v22

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.Size = UDim2.new(0, 0, 0, 0)
		ImageLabel.Position = UDim2.new(0.5, 0, 0.4, 0)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageLabel.Image = "rbxassetid://132058030456598"
		ImageLabel.Active = true
		ImageLabel.Draggable = false
		ImageLabel.Parent = ScreenGui2

		local UICorner = Instance.new("UICorner")

		UICorner.CornerRadius = UDim.new(0, 5)
		UICorner.Parent = ImageLabel

		local UIStroke = Instance.new("UIStroke")

		UIStroke.Thickness = 2
		UIStroke.Color = Color3.fromRGB(255, 0, 0)
		UIStroke.Parent = ImageLabel

		local tween4 = v31:Create(ImageLabel, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = UDim2.new(0.4, 0, 0.5, 0),
			Position = UDim2.new(0.5, 0, 0.4, 0)
		})

		tween4:Play()
		tween4.Completed:Connect(function()
			if not u37 then
				return
			end

			u38 = true
			task.spawn(function()
				while u38 and ImageLabel.Parent do
					local tween5 = v31:Create(ImageLabel, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
						Position = UDim2.new(0.5, 0, 0.38, 0)
					})
					local tween6 = v31:Create(ImageLabel, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
						Position = UDim2.new(0.5, 0, 0.42, 0)
					})

					tween5:Play()
					tween5.Completed:Wait()

					if not u38 then
						break
					end

					tween6:Play()
					tween6.Completed:Wait()
				end
			end)
		end)
	end
end
Carregar()
Traducao = {
	Sucesso = "Success",
	Erro = "Error",
	Imcompativel = "Your executor does not have support",
	Navegacao = "Navigation",
	Player = "Media Player",
	Add = "Add New",
	Equalizador = "Audio adjustment",
	Welcome = "Welcome",
	Dev = "Creator",
	Hey = "Hey you!",
	Play = "Play a song for me",
	Volume = "Volume",
	Freque = "Sound frequencies",
	Efeitos = "Sound effects",
	Graves = "Bass",
	Medios = "Mids",
	Agudos = "Treble",
	Nenhum = "None",
	Todos = "All",
	Musicas = "Musics",
	Favoritos = "Favorites",
	Favoritado = "Added to favorites",
	Desfavoritado = "Removed from favorites",
	Excluido = "Content deleted",
	Vazio = "Empty",
	VazioTexto = "There is nothing in this category at the moment",
	Search = "Search",
	Pesquisar = "Search for a YouTube title or link",
	Pesquisar2 = "Search for a YouTube title or link, or a Roblox ID",
	PesquiseTitle = "Start a search",
	PesquiseText = "We'll do our best to find your video or music",
	PesquiseTextPL = "We'll search through your entire playlist",
	SemResutadoTitle = "No results",
	SemResutadoText = "We checked everywhere possible, but we couldn't find any results for that search",
	SemResutadoTextPL = "We didn't find any results for that search in your playlist",
	LocalTitle = "Local Audios",
	LocalText = "There's nothing here yet, Add new audio files to the 'Local Audio' folder of the script",
	EscolhaFor = "Select the desired format",
	Musica = "Music",
	Cancelar = "Cancel",
	De = "By",
	In = "In",
	ErroCrackTitle = "Request denied",
	ErroCrackText = "It appears you do not have a valid Premium key",
	ErroTitle = "Something went wrong",
	ErroText = "There was an instability on our servers or in your internet connection, Please try again",
	Aguarde = "Please wait",
	Dados = "We are obtaining data from your file",
	MaisUmPauco = "Almost ready",
	Baixando = "We are downloading your file to add it to your playlist",
	Baixado = "Download complete!",
	Terminou = "Everything went well, and it's already been added to your playlist",
	Priv1 = "Download and play videos",
	Priv2 = "Advanced search",
	PP = "Premium Privilege",
	SobrePri1 = "You will be able to download and watch any YouTube video",
	SobrePri2 = "Have an advanced search that includes search filters and more pages of results",
	SobrePri3 = "You can use MiniPlayer to watch videos or control music on a small floating window",
	SobrePri4 = "Add and listen to any audio from the Roblox library",
	SobrePri5 = "You can report players who break the rules",
	SobrePri6 = "The floating button will have a stylish yellow look!",
	Key = "Enter the Premium key here",
	Link = "Get a free key",
	Robux = "Buy a key with Robux",
	KeyInvalida = "The key you provided is invalid or has expired!",
	KeyErro = "An error occurred while validating your key, Please try again in a few seconds",
	JaTemKey = "It seems to me that you already have a registered key",
	LinkCopiado = "Link copied!",
	Navegador = "Paste the link into your browser to get the key",
	TooMany = "Too many requests",
	RateLi = "You are making too many requests, Wait a few seconds and try again!",
	KeyError = "An error occurred in the key system, Please try again",
	OpcaoBloqueadaTitle = "Option blocked",
	OpcaoBloqueadaText = "Get a Premium key to use this!",
	NenhumaMidia = "No valid tracks found in your playlist's current category!",
	PlayMode = "Playback mode",
	Auto = "Auto-skip: The next track from the current category in your playlist will be selected automatically",
	Repetir = "Repeat: The current track you are listening to will be repeated on a loop",
	Random = "Random: The system will randomly select a track from the current category of your playlist",
	PlayModeRepetir = "No valid tracks found in your playlist's current category, Repeating...",
	DownloadFazendo = "Wait for the system to finish loading the images",
	RecursoTi = "Resource unavailable",
	RecursoTe = "The main equalizer options are not compatible with video",
	RsetadoEqua = "All the changes you made to the equalizer have been removed!",
	NaoPodePagina = "You cannot change pages at the moment",
	NaoPodeFiltro = "Do a search before applying filters!",
	Processando = "Processing...",
	Filter = "Search filters",
	Order = "Order:",
	UploaDate = "Upload Date:",
	Duration = "Duration:",
	AplicarF = "Apply filters",
	RemoverF = "Remove filters",
	Relevance = "Relevance",
	View = "Most viewed",
	Any = "Any",
	Hours = "Last hours",
	Today = "Today",
	Week = "This week",
	Month = "This month",
	Year = "This year",
	Short = "Short(less than 4 minutes)",
	Long = "Long(more than 20 minutes)",
	Medium = "Medium(4 to 20 minutes)",
	JaTemRoblox = "You already have this Roblox ID in your playlist!",
	JaTemMusica = "You already have this song in your playlist!",
	JaTemVideo = "You already have this video in your playlist!",
	FiltrosRemovidos = "All applied filters have been removed!",
	FiltrosJaPadrao = "All filters are already defined by default!",
	Privado = "This audio has been set to private or deleted, It cannot be played",
	VocePremium = "Validated Key",
	Keyless = "Global Chat keyless",
	KeylessOn = "Keyless mode is enabled, Global chat is now unlocked!",
	KeylessOff = "Keyless mode has been disabled, Global Chat is blocked!",
	VocePremiumTexto = "Your Premium has been successfully activated, Enjoy your privileges!",
	Respeito = "Follow the rules to avoid being banned",
	RegrasTi = "Chat Rules",
	Regras = "No insults, No racism, No inappropriate or malicious content, No spam, No suspicious links",
	Sistema = "System",
	EnvieGc = "Write something...",
	GcKey = "Get a premium key to send messages in global chat",
	GcBan = "You have been banned from Global Chat, You can appeal on Discord using your ID:",
	GcUnban = "You have been unbanned from global chat, Behave yourself to avoid being banned again!",
	Banido = "You have been banned",
	TomouBan = "Your account has been banned from global chat - Join our Discord server to appeal!",
	ExploitIcomGC = "Your executor does not support Global Chat!",
	TraducaoSystem = "Translation",
	TraduOn = "The Global Chat translation system has been enabled",
	TraduOff = "The Global Chat translation system has been disabled",
	TextoCopiado = "Copied message",
	Mutado = "Sounds Removed",
	Desmutado = "Sounds Restored",
	SobreMute = "All game sounds have been removed",
	SobreUnmute = "All the game sounds have been restored",
	AvisoReport1 = "Report Notice — You are about to report the user",
	AvisoReport2 = "on Global Chat, Are you sure you want to continue? False reports that do not involve an actual rule violation may result in a ban.",
	ReportSucesso = "Report sent!",
	ReportSucesso2 = "Your report has been submitted to our staff team, We will review it and take the necessary actions",
	MotivoReport = "Enter the reason for the report here",
	ReportErro = "Report Error",
	ReportErro1 = "To report users, you need a Premium key",
	ReportErro2 = "The reported message could not be found, Are you attempting to submit a false report?",
	ReportErro3 = "An error occurred while processing the report, Please try again",
	ReportErro4 = "You can only submit new reports every 2 minutes",
	ReportErro5 = "Are you seriously trying to report yourself?",
	ReportErro6 = "You have already reported this message",
	ReportErro7 = "This message has already been reported by another user",
	ReportErro8 = "You are banned and cannot submit reports",
	ReportErro10 = "Write a reason in your report!",
	ReportErro11 = "The reason must be a minimum of 10 characters and a maximum of 200 characters",
	Aviso = "Warning",
	FecharAviso = "Close warn",
	MsgMod = "Message from the moderator:",
	Tutorial = "The link has been copied successfully — Paste it into your browser for instructions on how to resolve download errors",
	Tentando = "Trying Again",
	TentandoTexto = "We will try downloading again",
	GCmudo = "Global Chat muted",
	GCmudoTexto = "New messages will not be notified via the floating button",
	GCunmudo = "Global Chat unmuted",
	GCunmudoTexto = "You will be notified of each new message",
	MidiaErro = "Error loading media",
	MidiaErroMsg = "Could not load: Unsupported executor or corrupted file",
	HeyPlayer = "Welcome, Player",
	SobreVerificar = "Before joining Global Chat, please verify your account to help keep our community safe from bots, spam, and ban evasion - Just click VERIFY ACCOUNT, join the group, and wait for verification to finish! ;)",
	Verificar = "VERIFY ACCOUNT",
	VerifyErroTitle = "Verification failed",
	VerifyOkTitle = "Verification completed",
	VerifyOkText = "Your account verification is complete - Enjoy global chat and remember to follow the rules! :)",
	VerifyErro0 = "The provided user ID is invalid",
	VerifyErro2 = "You can try verifying again in 15 seconds",
	VerifyErro3 = "We've detected that this account doesn't belong to you - Please ensure you are not falsifying your user ID!",
	VerifyErro4 = "The verification process could not be completed - Please try again soon",
	VerifyErro5 = "An error occurred on the verification server - Please try again soon",
	GrupoErro1 = "Your entry into the group failed",
	GrupoErro2 = "You need to leave the Nanz Family group before you can begin verifying your account",
	GCerroTitle = "Message not sent",
	GCerroText = "Your verification was invalidated - Please verify your account again",
	GcErroText2 = "Your message was too long - Keep it to a maximum of 200 characters"
}

do
	pcall(function()
		if v29 ~= "en-us" then
			if Traducao then
				local v105 = v29:sub(1, 2)
				local t12 = {}
				local t13 = {}
				local n4 = 0

				for k, v in pairs(Traducao) do
					n4 += 1
					t12[n4] = k
					t13[n4] = v
				end

				local v111 = table.concat(t13, " || ")
				local ok, result = pcall(function()
					return game:HttpGet("https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=" .. v105 .. "&dt=t&q=" .. v25:UrlEncode(v111))
				end)

				if ok and result then
					local data2 = v25:JSONDecode(result)
					local s3 = ""

					if data2 and data2[1] then
						for _, v in ipairs(data2[1]) do
							s3 ..= v[1] or ""
						end
					end

					local parts = s3:split("||")

					for i = 1, n4 do
						local v120 = parts[i]

						if v120 then
							Traducao[t12[i]] = v120:match("^%s*(.-)%s*$")
						end
					end
				end

				return
			end
		end
	end)
end

TraduzirMsg = function(p2)
	local v121 = (v29 or "en"):sub(1, 2)
	local ok, result = pcall(function()
		local response = game:HttpGet("https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=" .. v121 .. "&dt=t&q=" .. v25:UrlEncode(p2))
		local data2 = v25:JSONDecode(response)

		if not data2 or not data2[1] then
			return p2
		end

		if data2[2] == v121 then
			return p2
		end

		local t14 = {}

		for _, v in ipairs(data2[1]) do
			table.insert(t14, v[1] or "")
		end

		return table.concat(t14):match("^%s*(.-)%s*$")
	end)
	local v129 = ok and result or p2

	return v129
end

local Sound = Instance.new("Sound")

Sound.Looped = false
Sound.Parent = v32

local function v131(p3)
	Sound.SoundId = "rbxassetid://" .. p3
	Sound:Play()
end
local function v132(p4, p5, p6, p7)
	if type(p4) ~= "string" then
		p4 = tostring(p4 or "")
	end

	if type(p5) ~= "string" then
		p5 = tostring(p5 or "")
	end

	if type(p6) ~= "number" then
		p6 = 3
	end

	n2 += 1

	local v133 = n2
	local v134 = v131
	local v135 = p7 ~= nil and type(p7) == "number"

	v134(v135 and tostring(p7) or "129485210015224")

	local NotifGui = v27.LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("NotifGui")

	if not NotifGui then
		NotifGui = Instance.new("ScreenGui")
		NotifGui.Name = "NotifGui"
		NotifGui.ResetOnSpawn = false
		NotifGui.Parent = v22
	end

	if u45 and u45.Parent then
		u45:Destroy()
		u45 = nil
	end

	local ImageButton = Instance.new("ImageButton")

	ImageButton.Size = UDim2.new(0, 0, 0, 0)
	ImageButton.Position = UDim2.new(0.5, 0, 0, 10)
	ImageButton.AnchorPoint = Vector2.new(0.5, 0)
	ImageButton.BackgroundColor3 = Color3.fromRGB(18, 18, 21)
	ImageButton.BackgroundTransparency = 0.08
	ImageButton.BorderSizePixel = 0
	ImageButton.AutomaticSize = Enum.AutomaticSize.Y
	ImageButton.ClipsDescendants = true
	ImageButton.Parent = NotifGui

	local UICorner = Instance.new("UICorner")

	UICorner.CornerRadius = UDim.new(0, 8)
	UICorner.Parent = ImageButton

	local UIStroke = Instance.new("UIStroke")

	UIStroke.Color = Color3.fromRGB(178, 34, 34)
	UIStroke.Thickness = 0
	UIStroke.Parent = ImageButton

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Size = UDim2.new(1, -10, 0, 25)
	TextLabel.Position = UDim2.new(0, 5, 0, 5)
	TextLabel.BackgroundTransparency = 1
	TextLabel.Text = p4
	TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.TextScaled = true
	TextLabel.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel.TextYAlignment = Enum.TextYAlignment.Center
	TextLabel.Parent = ImageButton

	local TextLabel2 = Instance.new("TextLabel")

	TextLabel2.Size = UDim2.new(1, -10, 0, -2)
	TextLabel2.Position = UDim2.new(0, 5, 0, 35)
	TextLabel2.BackgroundTransparency = 1
	TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
	TextLabel2.Font = Enum.Font.SourceSans
	TextLabel2.Size = UDim2.new(1, -10, 0, 0)
	TextLabel2.AutomaticSize = Enum.AutomaticSize.Y
	TextLabel2.TextWrapped = true
	TextLabel2.TextSize = 20
	TextLabel2.Text = ""
	TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
	TextLabel2.TextYAlignment = Enum.TextYAlignment.Center
	TextLabel2.Parent = ImageButton
	u45 = ImageButton

	local tween4 = v31:Create(ImageButton, TweenInfo.new(0.45, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
		Size = UDim2.new(0.45, 0, 0, 70)
	})

	ImageButton.Size = UDim2.new(0, 0, 0, 70)
	tween4:Play()
	task.wait(0.1)
	UIStroke.Thickness = 2
	TextLabel2.Text = p5

	local u143 = false

	local function v144()
		if u143 then
			return
		end

		u143 = true

		if not ImageButton or not ImageButton.Parent then
			return
		end

		TextLabel.Text = ""
		TextLabel2.Text = ""

		local UIStroke2 = ImageButton:FindFirstChildOfClass("UIStroke")

		if UIStroke2 then
			UIStroke2:Destroy()
		end

		local tween5 = v31:Create(ImageButton, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 0, 0, ImageButton.Size.Y.Offset)
		})

		tween5:Play()
		tween5.Completed:Connect(function()
			if not ImageButton.Parent then
				return
			end

			local tween6 = v31:Create(ImageButton, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
				Size = UDim2.new(0, 0, 0, 0)
			})

			tween6:Play()
			tween6.Completed:Connect(function()
				if ImageButton then
					ImageButton:Destroy()
				end

				if u45 == ImageButton then
					u45 = nil
				end
			end)
		end)
	end

	ImageButton.MouseButton1Click:Connect(v144)
	task.delay(p6, function()
		if v133 ~= n2 then
			return
		end

		v144()
	end)
end

for _, v in ipairs({
	"writefile",
	"readfile",
	"isfile",
	"delfile",
	"listfiles",
	"makefolder",
	"isfolder",
	"delfolder",
	"getcustomasset"
}) do
	if type(_G[v] or getgenv()[v]) == "function" then
		continue
	end

	v132(Traducao.Erro, Traducao.Imcompativel, 15)
	Carregar()
	getgenv().YMP = false

	return
end

if not request_ then
	v132(Traducao.Erro, Traducao.Imcompativel, 15)
	Carregar()
	getgenv().YMP = false

	return
end

if not isfolder("YouTube Music Player") then
	makefolder("YouTube Music Player")
end

if not isfolder("YouTube Music Player/Musics") then
	makefolder("YouTube Music Player/Musics")
end

if not isfolder("YouTube Music Player/Videos") then
	makefolder("YouTube Music Player/Videos")
end

if not isfolder("YouTube Music Player/Roblox IDS") then
	makefolder("YouTube Music Player/Roblox IDS")
end

if not isfolder("YouTube Music Player/Local Audios") then
	makefolder("YouTube Music Player/Local Audios")
end

if not isfolder("YouTube Music Player/Internal") then
	makefolder("YouTube Music Player/Internal")
end

if not isfolder("YouTube Music Player/Internal/Cache") then
	makefolder("YouTube Music Player/Internal/Cache")
end

if isfolder("YouTube Music Player/Cache") then
	delfolder("YouTube Music Player/Cache")
end

if not isfile("YouTube Music Player/Internal/Data.json") then
	writefile("YouTube Music Player/Internal/Data.json", "[{\"Key\":\"\",\"Favorites\":[]}]")
end

if not isfile("YouTube Music Player/Internal/Auth.ymp") then
	writefile("YouTube Music Player/Internal/Auth.ymp", "")
end

if not isfile("YouTube Music Player/[ IMPORTANT ] README.txt") then
	writefile("YouTube Music Player/[ IMPORTANT ] README.txt", [[[ YouTube Music Player ]

This script was developed by @Termux_404
I am deeply grateful for using my script! :D

[>] If you want to add audio files without downloading them using the script's search and download engine, place the MP3 file in the folder "Local Audios"
Make sure the file is not corrupted or too large, otherwise the audio will not play.

[ Social media ]

Discord server: https://discord.gg/kbh2dEdnYP

YouTube channel: https://youtube.com/@termux_404

Scriptblox: https://scriptblox.com/u/Termux_404

Have a good game and enjoy!]])
end

if not isfile("YouTube Music Player/Internal/Cache/ABOUT CACHE.txt") then
	writefile("YouTube Music Player/Internal/Cache/ABOUT CACHE.txt", [[[YouTube Music Player Cache]

This folder is used to temporarily store images to help things load faster.

All files here will be cleared the first time you execute the script.

You can ignore everything here without any problem! :D]])
end

if isfile("YouTube Music Player/[YMP] README.txt") then
	delfile("YouTube Music Player/[YMP] README.txt")
end

for _, v in ipairs(listfiles("YouTube Music Player/Internal/Cache")) do
	if not string.find(v, "ABOUT CACHE.txt") then
		delfile(v)
	end
end

if isfile("YouTube Music Player/Musics/TAn5b0_j64s.mp3") then
	delfile("YouTube Music Player/Musics/TAn5b0_j64s.mp3")
end

do
	pcall(function()
		if not isfile("YouTube Music Player/Musics/LvvrO6JifEA.mp3") then
			writefile("YouTube Music Player/Musics/LvvrO6JifEA.mp3", game:HttpGet("https://github.com/Dan41/Roblox-Scripts/raw/refs/heads/main/Youtube%20Music%20Player/Welcome.mp3"))
		end
	end)
end

Corner = function(p8, p9, p10)
	local UICorner = Instance.new("UICorner")

	if p10 == nil then
		UICorner.CornerRadius = UDim.new(0, p9)
	else
		UICorner.CornerRadius = UDim.new(p9, p10)
	end

	UICorner.Parent = p8
end
Stroke = function(p11, p12, p13, p14, p15, p16)
	local UIStroke = p11:FindFirstChildOfClass("UIStroke")

	if not UIStroke then
		UIStroke = Instance.new("UIStroke")
		UIStroke.Parent = p11
	end

	UIStroke.Color = Color3.fromRGB(p12, p13, p14)
	UIStroke.Thickness = p15

	if p16 ~= nil then
		UIStroke.Transparency = p16
	end
end
Draggable = function(p17, p18)
	if p17 then
		if p17:IsA("GuiObject") then
			local u154 = false
			local u155
			local Position
			local Position2

			p17:SetAttribute("Blocked", false)
			p17:SetAttribute("Moved", false)

			local function v158(p19)
				local v159 = p19.Position - Position

				if not p17:GetAttribute("Moved") and v159.Magnitude > 2 then
					p17:SetAttribute("Moved", true)
				end

				local v160 = Position2.X.Offset + v159.X
				local v161 = Position2.Y.Offset + v159.Y

				if p18 then
					local ScreenGui3 = p17:FindFirstAncestorWhichIsA("ScreenGui")

					if ScreenGui3 then
						local AbsoluteSize = ScreenGui3.AbsoluteSize
						local AbsoluteSize2 = p17.AbsoluteSize
						local AnchorPoint = p17.AnchorPoint
						local n5 = 0
						local UIStroke = p17:FindFirstChildWhichIsA("UIStroke")

						if UIStroke and UIStroke.Enabled then
							n5 = UIStroke.Thickness
						end

						local v168 = -Position2.Y.Scale * AbsoluteSize.Y + AnchorPoint.Y * AbsoluteSize2.Y + n5
						local v169 = (1 - Position2.Y.Scale) * AbsoluteSize.Y - (1 - AnchorPoint.Y) * AbsoluteSize2.Y - n5

						v160 = math.clamp(v160, -Position2.X.Scale * AbsoluteSize.X + AnchorPoint.X * AbsoluteSize2.X + n5, (1 - Position2.X.Scale) * AbsoluteSize.X - (1 - AnchorPoint.X) * AbsoluteSize2.X - n5)
						v161 = math.clamp(v161, v168, v169)
					end
				end

				p17.Position = UDim2.new(Position2.X.Scale, v160, Position2.Y.Scale, v161)
			end

			p17.InputBegan:Connect(function(input)
				if u154 then
					return
				end

				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					u154 = true
					u155 = input
					Position = input.Position
					Position2 = p17.Position
					p17:SetAttribute("Blocked", true)
					p17:SetAttribute("Moved", false)

					local connection

					connection = input.Changed:Connect(function()
						if input.UserInputState == Enum.UserInputState.End then
							u154 = false
							u155 = nil
							p17:SetAttribute("Blocked", false)
							connection:Disconnect()
						end
					end)
				end
			end)
			p17.InputChanged:Connect(function(input)
				if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and not u155 then
					u155 = input
				end
			end)
			v34.InputChanged:Connect(function(input)
				if u154 and input == u155 then
					v158(input)
				end
			end)

			return
		end
	end
end

local Frame = Instance.new("Frame")

Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Size = UDim2.new(0, 587, 0, 300)
Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BackgroundTransparency = 0
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Visible = false
Frame.Parent = ScreenGui

local ImageButton = Instance.new("ImageButton")

ImageButton.Size = UDim2.new(0, 50, 0, 50)
ImageButton.AnchorPoint = Vector2.new(0.5, 0)
ImageButton.Position = UDim2.new(0.5, 0, 0, 20)
ImageButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
ImageButton.Image = "rbxassetid://83758613781843"
ImageButton.Visible = false
ImageButton.Parent = ScreenGui
ContadorJA = Instance.new("Frame")
ContadorJA.Size = UDim2.new(0, 17, 0, 17)
ContadorJA.Position = UDim2.new(0, 36, 0, -3)
ContadorJA.BackgroundColor3 = Color3.fromRGB(250, 92, 92)
ContadorJA.Visible = false
ContadorJA.Parent = ImageButton
ContadorJANU = Instance.new("TextLabel")
ContadorJANU.Size = UDim2.new(0, 15, 0, 15)
ContadorJANU.Position = UDim2.new(0, 1, 0, 1)
ContadorJANU.BackgroundTransparency = 1
ContadorJANU.Text = "0"
ContadorJANU.TextColor3 = Color3.fromRGB(0, 0, 0)
ContadorJANU.TextScaled = true
ContadorJANU.Parent = ContadorJA
Draggable(ImageButton, true)
Draggable(Frame)
Mutar = Instance.new("ImageButton")
Mutar.Size = UDim2.new(0, 30, 0, 30)
Mutar.Position = UDim2.new(0, 6, 0, 6)
Mutar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Mutar.Image = "rbxassetid://109518972658686"
Mutar.Parent = Frame
BotaoFechar = Instance.new("ImageButton")
BotaoFechar.Size = UDim2.new(0, 30, 0, 30)
BotaoFechar.Position = UDim2.new(1, -36, 0, 6)
BotaoFechar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
BotaoFechar.Parent = Frame
X = Instance.new("ImageLabel")
X.AnchorPoint = Vector2.new(0.5, 0.5)
X.Size = UDim2.new(0, 17, 0, 17)
X.Position = UDim2.new(0.5, 0, 0.5, 0)
X.BackgroundTransparency = 1
X.Image = "rbxassetid://119026663645791"
X.Parent = BotaoFechar
Titulo = Instance.new("Frame")
Titulo.Size = UDim2.new(0, 488, 0, 30)
Titulo.Position = UDim2.new(0, 50, 0, 6)
Titulo.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Titulo.Parent = Frame
TextoTitulo = Instance.new("TextLabel")
TextoTitulo.Size = UDim2.new(1, 0, 1, -4)
TextoTitulo.Position = UDim2.new(0, 0, 0, 2)
TextoTitulo.BackgroundTransparency = 1
TextoTitulo.Text = "YouTube Music Player V8.7"
TextoTitulo.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoTitulo.TextScaled = true
TextoTitulo.Font = Enum.Font.Highway
TextoTitulo.Parent = Titulo
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 5)
Linha.Position = UDim2.new(0, 0, 0, 42)
Linha.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Linha.BorderSizePixel = 0
Linha.Parent = Frame
Navegacao = Instance.new("Frame")
Navegacao.Size = UDim2.new(0, 160, 1, -61)
Navegacao.Position = UDim2.new(0, 7, 0, 54)
Navegacao.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Navegacao.BorderSizePixel = 0
Navegacao.Visible = true
Navegacao.ClipsDescendants = true
Navegacao.Parent = Frame
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 2)
Linha.Position = UDim2.new(0, 0, 0, 42)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = Navegacao
TituloNave = Instance.new("Frame")
TituloNave.Size = UDim2.new(0, 150, 0, 32)
TituloNave.Position = UDim2.new(0, 5, 0, 5)
TituloNave.BackgroundColor3 = Color3.fromRGB(185, 34, 34)
TituloNave.Parent = Navegacao
FotoNave = Instance.new("ImageLabel")
FotoNave.Size = UDim2.new(0, 32, 0, 32)
FotoNave.Position = UDim2.new(0, 0, 0, 0)
FotoNave.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FotoNave.BackgroundTransparency = 0.5
FotoNave.Image = "rbxassetid://123533799129853"
FotoNave.Parent = TituloNave
NomeNave = Instance.new("TextLabel")
NomeNave.Size = UDim2.new(0, 102, 1, 0)
NomeNave.Position = UDim2.new(0, 37, 0, 0)
NomeNave.BackgroundTransparency = 1
NomeNave.Text = Traducao.Navegacao
NomeNave.TextColor3 = Color3.fromRGB(255, 0, 0)
NomeNave.Font = Enum.Font.SourceSansBold
NomeNave.TextScaled = true
NomeNave.Parent = TituloNave
BaseSF = Instance.new("Frame")
BaseSF.Size = UDim2.new(0, 158, 0, 193)
BaseSF.Position = UDim2.new(0, 1, 0, 45)
BaseSF.BackgroundTransparency = 1
BaseSF.BorderSizePixel = 0
BaseSF.ClipsDescendants = true
BaseSF.Parent = Navegacao
ScrollNave = Instance.new("ScrollingFrame")
ScrollNave.Size = UDim2.new(1, 0, 1, 0)
ScrollNave.Position = UDim2.new(0, 0, 0, 0)
ScrollNave.BackgroundTransparency = 1
ScrollNave.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollNave.ScrollBarImageTransparency = 0.5
ScrollNave.BorderSizePixel = 0
ScrollNave.ScrollBarThickness = 1
ScrollNave.CanvasSize = UDim2.new(0, 0, 0, 271)
ScrollNave.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollNave.ClipsDescendants = false
ScrollNave.Parent = BaseSF
Botao1 = Instance.new("ImageButton")
Botao1.Name = "Botao1"
Botao1.Size = UDim2.new(0, 148, 0, 35)
Botao1.Position = UDim2.new(0, 5, 0, 5)
Botao1.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
Botao1.AutoButtonColor = false
Botao1.Parent = ScrollNave
Botao2 = Instance.new("ImageButton")
Botao2.Name = "Botao2"
Botao2.Size = UDim2.new(0, 148, 0, 35)
Botao2.Position = UDim2.new(0, 5, 0, 50)
Botao2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Botao2.AutoButtonColor = false
Botao2.Parent = ScrollNave
Botao3 = Instance.new("ImageButton")
Botao3.Name = "Botao3"
Botao3.Size = UDim2.new(0, 148, 0, 35)
Botao3.Position = UDim2.new(0, 5, 0, 95)
Botao3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Botao3.AutoButtonColor = false
Botao3.Parent = ScrollNave
Botao4 = Instance.new("ImageButton")
Botao4.Name = "Botao4"
Botao4.Size = UDim2.new(0, 148, 0, 35)
Botao4.Position = UDim2.new(0, 5, 0, 140)
Botao4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Botao4.AutoButtonColor = false
Botao4.Parent = ScrollNave
Botao5 = Instance.new("ImageButton")
Botao5.Name = "Botao5"
Botao5.Size = UDim2.new(0, 148, 0, 35)
Botao5.Position = UDim2.new(0, 5, 0, 185)
Botao5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Botao5.BackgroundTransparency = 0.9
Botao5.AutoButtonColor = false
Botao5.Parent = ScrollNave
Botao6 = Instance.new("ImageButton")
Botao6.Name = "Botao6"
Botao6.Size = UDim2.new(0, 148, 0, 35)
Botao6.Position = UDim2.new(0, 5, 0, 230)
Botao6.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Botao6.AutoButtonColor = false
Botao6.Parent = ScrollNave
Icone1 = Instance.new("ImageLabel")
Icone1.Size = UDim2.new(0, 35, 0, 35)
Icone1.Position = UDim2.new(0, 0, 0, 0)
Icone1.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Icone1.Image = "rbxassetid://107770126918811"
Icone1.Parent = Botao1
Icone2 = Instance.new("ImageLabel")
Icone2.Size = UDim2.new(0, 35, 0, 35)
Icone2.Position = UDim2.new(0, 0, 0, 0)
Icone2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Icone2.Image = "rbxassetid://79505391139157"
Icone2.Parent = Botao2
Icone3 = Instance.new("ImageLabel")
Icone3.Size = UDim2.new(0, 35, 0, 35)
Icone3.Position = UDim2.new(0, 0, 0, 0)
Icone3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Icone3.Image = "rbxassetid://116645068635461"
Icone3.Parent = Botao3
Icone4 = Instance.new("ImageLabel")
Icone4.Size = UDim2.new(0, 35, 0, 35)
Icone4.Position = UDim2.new(0, 0, 0, 0)
Icone4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Icone4.Image = "rbxassetid://71048917954785"
Icone4.Parent = Botao4
Icone5 = Instance.new("ImageLabel")
Icone5.Size = UDim2.new(0, 35, 0, 35)
Icone5.Position = UDim2.new(0, 0, 0, 0)
Icone5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Icone5.BackgroundTransparency = 0.9
Icone5.Image = "rbxassetid://140320771062475"
Icone5.ImageTransparency = 0.9
Icone5.Parent = Botao5
Icone6 = Instance.new("ImageLabel")
Icone6.Size = UDim2.new(0, 35, 0, 35)
Icone6.Position = UDim2.new(0, 0, 0, 0)
Icone6.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Icone6.Image = "rbxassetid://75536888881661"
Icone6.Parent = Botao6
Nome1 = Instance.new("TextLabel")
Nome1.Size = UDim2.new(0, 103, 1, 0)
Nome1.Position = UDim2.new(0, 41, 0, 0)
Nome1.BackgroundTransparency = 1
Nome1.Text = "Home"
Nome1.TextColor3 = Color3.fromRGB(255, 255, 255)
Nome1.Font = Enum.Font.SourceSansBold
Nome1.TextScaled = true
Nome1.Parent = Botao1
Nome2 = Instance.new("TextLabel")
Nome2.Size = UDim2.new(0, 103, 1, 0)
Nome2.Position = UDim2.new(0, 41, 0, 0)
Nome2.BackgroundTransparency = 1
Nome2.Text = Traducao.Player
Nome2.TextColor3 = Color3.fromRGB(255, 255, 255)
Nome2.Font = Enum.Font.SourceSansBold
Nome2.TextScaled = true
Nome2.Parent = Botao2
Nome3 = Instance.new("TextLabel")
Nome3.Size = UDim2.new(0, 103, 1, 0)
Nome3.Position = UDim2.new(0, 41, 0, 0)
Nome3.BackgroundTransparency = 1
Nome3.Text = Traducao.Equalizador
Nome3.TextColor3 = Color3.fromRGB(255, 255, 255)
Nome3.Font = Enum.Font.SourceSansBold
Nome3.TextScaled = true
Nome3.Parent = Botao3
Nome4 = Instance.new("TextLabel")
Nome4.Size = UDim2.new(0, 103, 1, 0)
Nome4.Position = UDim2.new(0, 41, 0, 0)
Nome4.BackgroundTransparency = 1
Nome4.Text = Traducao.Add
Nome4.TextColor3 = Color3.fromRGB(255, 255, 255)
Nome4.Font = Enum.Font.SourceSansBold
Nome4.TextScaled = true
Nome4.Parent = Botao4
Nome5 = Instance.new("TextLabel")
Nome5.Size = UDim2.new(0, 103, 1, 0)
Nome5.Position = UDim2.new(0, 41, 0, 0)
Nome5.BackgroundTransparency = 1
Nome5.Text = "Global Chat"
Nome5.TextColor3 = Color3.fromRGB(20, 20, 20)
Nome5.Font = Enum.Font.SourceSansBold
Nome5.TextScaled = true
Nome5.Parent = Botao5
Nome6 = Instance.new("TextLabel")
Nome6.Size = UDim2.new(0, 103, 1, 0)
Nome6.Position = UDim2.new(0, 41, 0, 0)
Nome6.BackgroundTransparency = 1
Nome6.Text = "Premium"
Nome6.TextColor3 = Color3.fromRGB(255, 255, 153)
Nome6.Font = Enum.Font.SourceSansBold
Nome6.TextScaled = true
Nome6.Parent = Botao6
ContadorJABO = Instance.new("Frame")
ContadorJABO.Size = UDim2.new(0, 15, 0, 15)
ContadorJABO.Position = UDim2.new(0, 0, 0, -3)
ContadorJABO.BackgroundColor3 = Color3.fromRGB(250, 92, 92)
ContadorJABO.Visible = false
ContadorJABO.Parent = Icone5
ContadorJANUBO = Instance.new("TextLabel")
ContadorJANUBO.Size = UDim2.new(0, 15, 0, 15)
ContadorJANUBO.Position = UDim2.new(0, 0, 0, 0)
ContadorJANUBO.BackgroundTransparency = 1
ContadorJANUBO.Text = "0"
ContadorJANUBO.TextColor3 = Color3.fromRGB(0, 0, 0)
ContadorJANUBO.TextScaled = true
ContadorJANUBO.Parent = ContadorJABO
Playlist = Instance.new("Frame")
Playlist.Size = UDim2.new(0, 160, 1, -61)
Playlist.Position = UDim2.new(0, 420, 0, 54)
Playlist.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Playlist.BorderSizePixel = 0
Playlist.Parent = Frame
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 2)
Linha.Position = UDim2.new(0, 0, 0, 42)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = Playlist
Linha2 = Instance.new("Frame")
Linha2.Size = UDim2.new(1, 0, 0, 2)
Linha2.Position = UDim2.new(0, 0, 0, 195)
Linha2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha2.BorderSizePixel = 0
Linha2.Parent = Playlist
TituloPlayL = Instance.new("Frame")
TituloPlayL.Size = UDim2.new(0, 150, 0, 32)
TituloPlayL.Position = UDim2.new(0, 5, 0, 5)
TituloPlayL.BackgroundColor3 = Color3.fromRGB(185, 34, 34)
TituloPlayL.Parent = Playlist
FotoPlayL = Instance.new("ImageLabel")
FotoPlayL.Size = UDim2.new(0, 32, 0, 32)
FotoPlayL.Position = UDim2.new(0, 0, 0, 0)
FotoPlayL.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FotoPlayL.BackgroundTransparency = 0.5
FotoPlayL.Image = "rbxassetid://96966806844504"
FotoPlayL.Parent = TituloPlayL
NomePlayL = Instance.new("TextLabel")
NomePlayL.Size = UDim2.new(0, 102, 1, 0)
NomePlayL.Position = UDim2.new(0, 37, 0, 0)
NomePlayL.BackgroundTransparency = 1
NomePlayL.Text = "Playlist"
NomePlayL.TextColor3 = Color3.fromRGB(255, 0, 0)
NomePlayL.Font = Enum.Font.SourceSansBold
NomePlayL.TextScaled = true
NomePlayL.Parent = TituloPlayL
EsquerdaPL = Instance.new("ImageButton")
EsquerdaPL.Size = UDim2.new(0, 32, 0, 32)
EsquerdaPL.Position = UDim2.new(0, 6, 0, 202)
EsquerdaPL.BackgroundColor3 = Color3.fromRGB(237, 76, 66)
EsquerdaPL.Image = "rbxassetid://121046797518772"
EsquerdaPL.Parent = Playlist
DireitaPL = Instance.new("ImageButton")
DireitaPL.Size = UDim2.new(0, 32, 0, 32)
DireitaPL.Position = UDim2.new(0, 122, 0, 202)
DireitaPL.BackgroundColor3 = Color3.fromRGB(237, 76, 66)
DireitaPL.Image = "rbxassetid://132437763424488"
DireitaPL.Parent = Playlist
Vazio = Instance.new("ImageLabel")
Vazio.Size = UDim2.new(0, 70, 0, 70)
Vazio.Position = UDim2.new(0, 45, 0, 63)
Vazio.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Vazio.BackgroundTransparency = 1
Vazio.Image = "rbxassetid://123712679435265"
Vazio.Visible = false
Vazio.Parent = Playlist
VazioLocal = Instance.new("ImageLabel")
VazioLocal.Size = UDim2.new(0, 70, 0, 70)
VazioLocal.Position = UDim2.new(0, 45, 0, 63)
VazioLocal.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
VazioLocal.BackgroundTransparency = 1
VazioLocal.Image = "rbxassetid://103453753684654"
VazioLocal.Visible = false
VazioLocal.Parent = Playlist
AguardandoPL = Instance.new("ImageLabel")
AguardandoPL.Size = UDim2.new(0, 70, 0, 70)
AguardandoPL.Position = UDim2.new(0, 45, 0, 63)
AguardandoPL.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
AguardandoPL.BackgroundTransparency = 1
AguardandoPL.Image = "rbxassetid://128559285276409"
AguardandoPL.Visible = false
AguardandoPL.Parent = Playlist
SemResultadoPL = Instance.new("ImageLabel")
SemResultadoPL.Size = UDim2.new(0, 70, 0, 70)
SemResultadoPL.Position = UDim2.new(0, 45, 0, 63)
SemResultadoPL.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
SemResultadoPL.BackgroundTransparency = 1
SemResultadoPL.Image = "rbxassetid://109542040841239"
SemResultadoPL.Visible = false
SemResultadoPL.Parent = Playlist
ErroPL = Instance.new("TextLabel")
ErroPL.Size = UDim2.new(0, 150, 0, 42)
ErroPL.Position = UDim2.new(0, 5, 0, 149)
ErroPL.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ErroPL.BackgroundTransparency = 0.5
ErroPL.RichText = true
ErroPL.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Vazio .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.VazioTexto .. "</font>"
ErroPL.Font = Enum.Font.SourceSansBold
ErroPL.TextScaled = true
ErroPL.Visible = false
ErroPL.Parent = Playlist
FrameAbaPL = Instance.new("Frame")
FrameAbaPL.Size = UDim2.new(0, 70, 0, 32)
FrameAbaPL.Position = UDim2.new(0, 45, 0, 202)
FrameAbaPL.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
FrameAbaPL.BackgroundTransparency = 0.5
FrameAbaPL.Parent = Playlist
AbaPL = Instance.new("TextLabel")
AbaPL.Size = UDim2.new(1, -6, 1, -6)
AbaPL.Position = UDim2.new(0, 3, 0, 3)
AbaPL.BackgroundTransparency = 1
AbaPL.Text = Traducao.Todos
AbaPL.TextColor3 = Color3.fromRGB(255, 0, 0)
AbaPL.Font = Enum.Font.SourceSansBold
AbaPL.TextScaled = true
AbaPL.Visible = true
AbaPL.Parent = FrameAbaPL
PesquisaPL = Instance.new("TextBox")
PesquisaPL.Size = UDim2.new(1, -6, 1, -6)
PesquisaPL.Position = UDim2.new(0, 3, 0, 3)
PesquisaPL.BackgroundTransparency = 1
PesquisaPL.Text = ""
PesquisaPL.PlaceholderText = Traducao.Search
PesquisaPL.TextColor3 = Color3.fromRGB(255, 255, 255)
PesquisaPL.Font = Enum.Font.SourceSansBold
PesquisaPL.TextScaled = true
PesquisaPL.TextWrapped = true
PesquisaPL.Visible = false
PesquisaPL.Parent = FrameAbaPL
BaseSF = Instance.new("Frame")
BaseSF.Size = UDim2.new(0, 158, 0, 149)
BaseSF.Position = UDim2.new(0, 1, 0, 45)
BaseSF.BackgroundTransparency = 1
BaseSF.BorderSizePixel = 0
BaseSF.ClipsDescendants = true
BaseSF.Parent = Playlist
ScrollTodos = Instance.new("ScrollingFrame")
ScrollTodos.Name = "ScrollTodos"
ScrollTodos.Size = UDim2.new(1, 0, 1, 0)
ScrollTodos.Position = UDim2.new(0, 0, 0, 0)
ScrollTodos.BackgroundTransparency = 1
ScrollTodos.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollTodos.ScrollBarImageTransparency = 0.5
ScrollTodos.BorderSizePixel = 0
ScrollTodos.ScrollBarThickness = 1
ScrollTodos.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollTodos.CanvasPosition = Vector2.new(0, 0)
ScrollTodos.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollTodos.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollTodos.Visible = true
ScrollTodos.Parent = BaseSF
ScrollMusicas = Instance.new("ScrollingFrame")
ScrollMusicas.Name = "ScrollMusicas"
ScrollMusicas.Size = UDim2.new(1, 0, 1, 0)
ScrollMusicas.Position = UDim2.new(0, 0, 0, 0)
ScrollMusicas.BackgroundTransparency = 1
ScrollMusicas.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollMusicas.ScrollBarImageTransparency = 0.5
ScrollMusicas.BorderSizePixel = 0
ScrollMusicas.ScrollBarThickness = 1
ScrollMusicas.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollMusicas.CanvasPosition = Vector2.new(0, 0)
ScrollMusicas.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollMusicas.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollMusicas.Visible = false
ScrollMusicas.Parent = BaseSF
ScrollVideos = Instance.new("ScrollingFrame")
ScrollVideos.Name = "ScrollVideos"
ScrollVideos.Size = UDim2.new(1, 0, 1, 0)
ScrollVideos.Position = UDim2.new(0, 0, 0, 0)
ScrollVideos.BackgroundTransparency = 1
ScrollVideos.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollVideos.ScrollBarImageTransparency = 0.5
ScrollVideos.BorderSizePixel = 0
ScrollVideos.ScrollBarThickness = 1
ScrollVideos.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollVideos.CanvasPosition = Vector2.new(0, 0)
ScrollVideos.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollVideos.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollVideos.Visible = false
ScrollVideos.Parent = BaseSF
ScrollRoblox = Instance.new("ScrollingFrame")
ScrollRoblox.Name = "ScrollRoblox"
ScrollRoblox.Size = UDim2.new(1, 0, 1, 0)
ScrollRoblox.Position = UDim2.new(0, 0, 0, 0)
ScrollRoblox.BackgroundTransparency = 1
ScrollRoblox.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollRoblox.ScrollBarImageTransparency = 0.5
ScrollRoblox.BorderSizePixel = 0
ScrollRoblox.ScrollBarThickness = 1
ScrollRoblox.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollRoblox.CanvasPosition = Vector2.new(0, 0)
ScrollRoblox.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollRoblox.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollRoblox.Visible = false
ScrollRoblox.Parent = BaseSF
ScrollFav = Instance.new("ScrollingFrame")
ScrollFav.Name = "ScrollFav"
ScrollFav.Size = UDim2.new(1, 0, 1, 0)
ScrollFav.Position = UDim2.new(0, 0, 0, 0)
ScrollFav.BackgroundTransparency = 1
ScrollFav.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollFav.ScrollBarImageTransparency = 0.5
ScrollFav.BorderSizePixel = 0
ScrollFav.ScrollBarThickness = 1
ScrollFav.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollFav.CanvasPosition = Vector2.new(0, 0)
ScrollFav.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollFav.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollFav.Visible = false
ScrollFav.Parent = BaseSF
ScrollLocal = Instance.new("ScrollingFrame")
ScrollLocal.Name = "ScrollLocal"
ScrollLocal.Size = UDim2.new(1, 0, 1, 0)
ScrollLocal.Position = UDim2.new(0, 0, 0, 0)
ScrollLocal.BackgroundTransparency = 1
ScrollLocal.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollLocal.ScrollBarImageTransparency = 0.5
ScrollLocal.BorderSizePixel = 0
ScrollLocal.ScrollBarThickness = 1
ScrollLocal.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollLocal.CanvasPosition = Vector2.new(0, 0)
ScrollLocal.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollLocal.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollLocal.Visible = false
ScrollLocal.Parent = BaseSF
ScrollPesquisa = Instance.new("ScrollingFrame")
ScrollPesquisa.Name = "ScrollPesquisa"
ScrollPesquisa.Size = UDim2.new(1, 0, 1, 0)
ScrollPesquisa.Position = UDim2.new(0, 0, 0, 0)
ScrollPesquisa.BackgroundTransparency = 1
ScrollPesquisa.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollPesquisa.ScrollBarImageTransparency = 0.5
ScrollPesquisa.BorderSizePixel = 0
ScrollPesquisa.ScrollBarThickness = 1
ScrollPesquisa.CanvasSize = UDim2.new(0, 243, 0, 0)
ScrollPesquisa.CanvasPosition = Vector2.new(0, 0)
ScrollPesquisa.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollPesquisa.ScrollingDirection = Enum.ScrollingDirection.XY
ScrollPesquisa.Visible = false
ScrollPesquisa.Parent = BaseSF
Tela1 = Instance.new("Frame")
Tela1.Size = UDim2.new(0, 247, 0, 251)
Tela1.Position = UDim2.new(0, 170, 0, 48)
Tela1.BackgroundTransparency = 1
Tela1.BorderSizePixel = 0
Tela1.Visible = true
Tela1.Parent = Frame
Tela2 = Instance.new("Frame")
Tela2.Size = UDim2.new(0, 247, 0, 251)
Tela2.Position = UDim2.new(0, 170, 0, 48)
Tela2.BackgroundTransparency = 1
Tela2.BorderSizePixel = 0
Tela2.Visible = false
Tela2.Parent = Frame
Tela3 = Instance.new("Frame")
Tela3.Size = UDim2.new(0, 247, 0, 251)
Tela3.Position = UDim2.new(0, 170, 0, 48)
Tela3.BackgroundTransparency = 1
Tela3.BorderSizePixel = 0
Tela3.Visible = false
Tela3.Parent = Frame
Tela4 = Instance.new("Frame")
Tela4.Size = UDim2.new(0, 247, 0, 251)
Tela4.Position = UDim2.new(0, 170, 0, 48)
Tela4.BackgroundTransparency = 1
Tela4.BorderSizePixel = 0
Tela4.Visible = false
Tela4.Parent = Frame
Tela5 = Instance.new("Frame")
Tela5.Size = UDim2.new(0, 247, 0, 251)
Tela5.Position = UDim2.new(0, 170, 0, 48)
Tela5.BackgroundTransparency = 1
Tela5.BorderSizePixel = 0
Tela5.Visible = false
Tela5.Parent = Frame
Tela6 = Instance.new("Frame")
Tela6.Size = UDim2.new(0, 247, 0, 251)
Tela6.Position = UDim2.new(0, 170, 0, 48)
Tela6.BackgroundTransparency = 1
Tela6.BorderSizePixel = 0
Tela6.Visible = false
Tela6.Parent = Frame
Welcome = Instance.new("Frame")
Welcome.Size = UDim2.new(0, 235, 0, 43)
Welcome.Position = UDim2.new(0, 6, 0, 6)
Welcome.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Welcome.BorderSizePixel = 0
Welcome.Parent = Tela1
NomeWelcome = Instance.new("TextLabel")
NomeWelcome.Size = UDim2.new(1, 0, 1, 0)
NomeWelcome.Position = UDim2.new(0, 0, 0, 0)
NomeWelcome.BackgroundTransparency = 1
NomeWelcome.Text = Traducao.Welcome
NomeWelcome.TextColor3 = Color3.fromRGB(255, 0, 0)
NomeWelcome.Font = Enum.Font.SourceSansBold
NomeWelcome.TextScaled = true
NomeWelcome.Parent = Welcome
Dev = Instance.new("Frame")
Dev.Size = UDim2.new(0, 235, 0, 61)
Dev.Position = UDim2.new(0, 6, 0, 58)
Dev.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Dev.BorderSizePixel = 0
Dev.Parent = Tela1
FotoDev = Instance.new("ImageLabel")
FotoDev.Size = UDim2.new(0, 47, 0, 46)
FotoDev.Position = UDim2.new(0, 7, 0, 8)
FotoDev.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FotoDev.BackgroundTransparency = 0.5
FotoDev.Image = "rbxassetid://86887253295141"
FotoDev.Parent = Dev
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(0, 2, 1, 0)
Linha.Position = UDim2.new(0, 62, 0, 0)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = Dev
TextoDev = Instance.new("TextLabel")
TextoDev.Size = UDim2.new(1, -70, 1, 0)
TextoDev.Position = UDim2.new(0, 66, 0, 0)
TextoDev.BackgroundTransparency = 1
TextoDev.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoDev.Font = Enum.Font.SourceSansBold
TextoDev.TextScaled = true
TextoDev.RichText = true
TextoDev.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Dev .. "</font>\n<font color=\"rgb(178,34,34)\">Termux_404</font>"
TextoDev.Parent = Dev
Social = Instance.new("Frame")
Social.Size = UDim2.new(0, 235, 0, 117)
Social.Position = UDim2.new(0, 6, 0, 128)
Social.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Social.BorderSizePixel = 0
Social.Parent = Tela1
SocialTitulo = Instance.new("Frame")
SocialTitulo.Size = UDim2.new(1, 0, 0, 30)
SocialTitulo.Position = UDim2.new(0, 0, 0, 0)
SocialTitulo.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
SocialTitulo.BorderSizePixel = 0
SocialTitulo.Parent = Social
SocialTexto = Instance.new("TextLabel")
SocialTexto.Size = UDim2.new(1, 0, 1, 0)
SocialTexto.Position = UDim2.new(0, 0, 0, 0)
SocialTexto.BackgroundTransparency = 1
SocialTexto.Text = "Social"
SocialTexto.TextColor3 = Color3.fromRGB(70, 130, 180)
SocialTexto.Font = Enum.Font.SourceSansBold
SocialTexto.TextScaled = true
SocialTexto.Parent = SocialTitulo
Discord = Instance.new("ImageButton")
Discord.Size = UDim2.new(0, 223, 0, 32)
Discord.Position = UDim2.new(0, 6, 0, 40)
Discord.BackgroundColor3 = Color3.fromRGB(143, 42, 234)
Discord.Parent = Social
UIScaleDis = Instance.new("UIScale")
UIScaleDis.Parent = Discord
IconeDiscord = Instance.new("ImageLabel")
IconeDiscord.Size = UDim2.new(0, 32, 0, 32)
IconeDiscord.Position = UDim2.new(0, 0, 0, 0)
IconeDiscord.BackgroundColor3 = Color3.fromRGB(40, 100, 240)
IconeDiscord.Image = "rbxassetid://90602349315916"
IconeDiscord.Parent = Discord
TextoDiscord = Instance.new("TextLabel")
TextoDiscord.Size = UDim2.new(1, -50, 1, 0)
TextoDiscord.Position = UDim2.new(0, 39, 0, 0)
TextoDiscord.BackgroundTransparency = 1
TextoDiscord.Text = "Discord"
TextoDiscord.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoDiscord.Font = Enum.Font.Garamond
TextoDiscord.TextScaled = true
TextoDiscord.Parent = Discord
You = Instance.new("ImageButton")
You.Size = UDim2.new(0, 223, 0, 32)
You.Position = UDim2.new(0, 6, 0, 79)
You.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
You.Parent = Social
UIScaleYou = Instance.new("UIScale")
UIScaleYou.Parent = You
IconeYou = Instance.new("ImageLabel")
IconeYou.Size = UDim2.new(0, 32, 0, 32)
IconeYou.Position = UDim2.new(0, 0, 0, 0)
IconeYou.BackgroundColor3 = Color3.fromRGB(40, 100, 240)
IconeYou.Image = "rbxassetid://111196037573101"
IconeYou.Parent = You
TextoYou = Instance.new("TextLabel")
TextoYou.Size = UDim2.new(1, -50, 1, 0)
TextoYou.Position = UDim2.new(0, 39, 0, 0)
TextoYou.BackgroundTransparency = 1
TextoYou.Text = "YouTube"
TextoYou.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoYou.Font = Enum.Font.Garamond
TextoYou.TextScaled = true
TextoYou.Parent = You
Musica = Instance.new("ImageLabel")
Musica.Size = UDim2.new(0, 235, 0, 120)
Musica.Position = UDim2.new(0, 6, 0, 6)
Musica.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Musica.BorderSizePixel = 0
Musica.Visible = true
Musica.ImageRectOffset = Vector2.new(0, 0)
Musica.ImageRectSize = Vector2.new(0, 0)
Musica.Image = "rbxassetid://120329190202259"
Musica.Parent = Tela2
Video = Instance.new("VideoFrame")
Video.Size = UDim2.new(0, 235, 0, 120)
Video.Position = UDim2.new(0, 6, 0, 6)
Video.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Video.BorderSizePixel = 0
Video.Visible = false
Video.Video = ""
Video.Volume = 1
Video.Looped = false
Video.Parent = nil
BotaoTela = Instance.new("ImageButton")
BotaoTela.Size = UDim2.new(0, 235, 0, 120)
BotaoTela.Position = UDim2.new(0, 6, 0, 6)
BotaoTela.BackgroundTransparency = 1
BotaoTela.ClipsDescendants = true
BotaoTela.Visible = true
BotaoTela.ZIndex = 2
BotaoTela.Parent = Tela2
TempoAtual = Instance.new("Frame")
TempoAtual.Size = UDim2.new(0, 55, 0, 20)
TempoAtual.Position = UDim2.new(0, 6, 0, 6)
TempoAtual.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TempoAtual.BackgroundTransparency = 0.5
TempoAtual.ZIndex = 2
TempoAtual.Parent = BotaoTela
TempoTotal = Instance.new("Frame")
TempoTotal.Size = UDim2.new(0, 55, 0, 20)
TempoTotal.Position = UDim2.new(0, 174, 0, 6)
TempoTotal.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TempoTotal.BackgroundTransparency = 0.5
TempoTotal.ZIndex = 2
TempoTotal.Parent = BotaoTela
TimerAtual = Instance.new("TextLabel")
TimerAtual.Size = UDim2.new(1, 0, 1, 0)
TimerAtual.Position = UDim2.new(0, 0, 0, 0)
TimerAtual.BackgroundTransparency = 1
TimerAtual.Text = "00:00"
TimerAtual.TextColor3 = Color3.fromRGB(255, 255, 255)
TimerAtual.TextScaled = true
TimerAtual.Font = Enum.Font.SourceSansBold
TimerAtual.ZIndex = 2
TimerAtual.Parent = TempoAtual
TimerTotal = Instance.new("TextLabel")
TimerTotal.Size = UDim2.new(1, 0, 1, 0)
TimerTotal.Position = UDim2.new(0, 0, 0, 0)
TimerTotal.BackgroundTransparency = 1
TimerTotal.Text = "00:00"
TimerTotal.TextColor3 = Color3.fromRGB(255, 255, 255)
TimerTotal.TextScaled = true
TimerTotal.Font = Enum.Font.SourceSansBold
TimerTotal.ZIndex = 2
TimerTotal.Parent = TempoTotal
Repetir = Instance.new("ImageButton")
Repetir.Size = UDim2.new(0, 30, 0, 30)
Repetir.Position = UDim2.new(0.5, -35, 0.5, -54)
Repetir.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Repetir.BackgroundTransparency = 0.5
Repetir.BorderSizePixel = 0
Repetir.Image = "rbxassetid://72571947341676"
Repetir.ZIndex = 2
Repetir.Parent = BotaoTela
Miniplayer = Instance.new("ImageButton")
Miniplayer.Size = UDim2.new(0, 30, 0, 30)
Miniplayer.Position = UDim2.new(0.5, 5, 0.5, -54)
Miniplayer.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Miniplayer.BackgroundTransparency = 0.5
Miniplayer.BorderSizePixel = 0
Miniplayer.Image = "rbxassetid://102723588572082"
Miniplayer.ZIndex = 2
Miniplayer.Parent = BotaoTela
BarraProgresso = Instance.new("ImageButton")
BarraProgresso.Size = UDim2.new(0, 223, 0, 10)
BarraProgresso.Position = UDim2.new(0, 6, 0, 103)
BarraProgresso.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
BarraProgresso.BorderSizePixel = 0
BarraProgresso.AutoButtonColor = false
BarraProgresso.ZIndex = 2
BarraProgresso.Parent = BotaoTela
Rastro = Instance.new("Frame")
Rastro.Size = UDim2.new(0, 0, 1, 0)
Rastro.Position = UDim2.new(0, 0, 0, 0)
Rastro.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Rastro.BorderSizePixel = 0
Rastro.ZIndex = 2
Rastro.Parent = BarraProgresso
BolaProgresso = Instance.new("ImageButton")
BolaProgresso.Size = UDim2.new(0, 16, 0, 16)
BolaProgresso.Position = UDim2.new(0, 0, 0, -3)
BolaProgresso.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
BolaProgresso.BorderSizePixel = 0
BolaProgresso.AnchorPoint = Vector2.new(0, 0)
BolaProgresso.ZIndex = 2
BolaProgresso.Parent = BarraProgresso
MicroBola = Instance.new("Frame")
MicroBola.Size = UDim2.new(0, 6, 0, 6)
MicroBola.Position = UDim2.new(0, 5, 0, 5)
MicroBola.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MicroBola.BorderSizePixel = 0
MicroBola.ZIndex = 2
MicroBola.Parent = BolaProgresso
PlayerInfo = Instance.new("VideoFrame")
PlayerInfo.Size = UDim2.new(0, 235, 0, 61)
PlayerInfo.Position = UDim2.new(0, 6, 0, 135)
PlayerInfo.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
PlayerInfo.BorderSizePixel = 0
PlayerInfo.Parent = Tela2
FotoAutor = Instance.new("ImageLabel")
FotoAutor.Size = UDim2.new(0, 50, 0, 49)
FotoAutor.Position = UDim2.new(0, 6, 0, 6)
FotoAutor.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
FotoAutor.BorderSizePixel = 0
FotoAutor.Visible = true
FotoAutor.Image = "rbxassetid://130243480255582"
FotoAutor.Parent = PlayerInfo
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(0, 2, 1, 0)
Linha.Position = UDim2.new(0, 63, 0, 0)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = PlayerInfo
Linhah = Instance.new("Frame")
Linhah.Size = UDim2.new(0, 2, 1, 0)
Linhah.Position = UDim2.new(0, 170, 0, 0)
Linhah.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linhah.BorderSizePixel = 0
Linhah.Parent = PlayerInfo
TituloMusica = Instance.new("TextLabel")
TituloMusica.Size = UDim2.new(1, -140, 1, -8)
TituloMusica.Position = UDim2.new(0, 70, 0, 4)
TituloMusica.BackgroundTransparency = 1
TituloMusica.TextColor3 = Color3.fromRGB(255, 255, 255)
TituloMusica.Font = Enum.Font.SourceSansBold
TituloMusica.TextScaled = true
TituloMusica.RichText = true
TituloMusica.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Hey .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.Play .. "</font>"
TituloMusica.Parent = PlayerInfo
Disco = Instance.new("ImageLabel")
Disco.Size = UDim2.new(0, 50, 0, 49)
Disco.Position = UDim2.new(0, 179, 0, 6)
Disco.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Disco.BorderSizePixel = 0
Disco.Visible = true
Disco.Image = "rbxassetid://76801681748723"
Disco.ClipsDescendants = true
Disco.Parent = PlayerInfo
Controles = Instance.new("Frame")
Controles.Size = UDim2.new(0, 235, 0, 40)
Controles.Position = UDim2.new(0, 6, 0, 205)
Controles.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Controles.BorderSizePixel = 0
Controles.Parent = Tela2
Voltar = Instance.new("ImageButton")
Voltar.Size = UDim2.new(0, 30, 0, 30)
Voltar.Position = UDim2.new(0, 10, 0.5, -15)
Voltar.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Voltar.BorderSizePixel = 0
Voltar.Image = "rbxassetid://88757150664292"
Voltar.Parent = Controles
Retroceder = Instance.new("ImageButton")
Retroceder.Size = UDim2.new(0, 30, 0, 30)
Retroceder.Position = UDim2.new(0, 55, 0.5, -15)
Retroceder.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Retroceder.BorderSizePixel = 0
Retroceder.Image = "rbxassetid://122950454234379"
Retroceder.Parent = Controles
Play = Instance.new("ImageButton")
Play.Size = UDim2.new(0, 30, 0, 30)
Play.Position = UDim2.new(0.5, -15, 0.5, -15)
Play.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Play.BorderSizePixel = 0
Play.Image = "rbxassetid://110560238983134"
Play.Parent = Controles
Adiantar = Instance.new("ImageButton")
Adiantar.Size = UDim2.new(0, 30, 0, 30)
Adiantar.Position = UDim2.new(1, -85, 0.5, -15)
Adiantar.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Adiantar.BorderSizePixel = 0
Adiantar.Image = "rbxassetid://102857578902137"
Adiantar.Parent = Controles
Pular = Instance.new("ImageButton")
Pular.Size = UDim2.new(0, 30, 0, 30)
Pular.Position = UDim2.new(1, -40, 0.5, -15)
Pular.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Pular.BorderSizePixel = 0
Pular.Image = "rbxassetid://82401540450034"
Pular.Parent = Controles

local ImageButton2 = Instance.new("ImageButton")

ImageButton2.Size = UDim2.new(0.27, 0, 0.37, 0)
ImageButton2.AnchorPoint = Vector2.new(1, 1)
ImageButton2.Position = UDim2.new(1, -20, 1, -20)
ImageButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ImageButton2.BorderSizePixel = 0
ImageButton2.BackgroundTransparency = 1
ImageButton2.AutoButtonColor = false
ImageButton2.Active = true
ImageButton2.Visible = false
ImageButton2.ZIndex = 3
ImageButton2.Parent = nil
Draggable(ImageButton2, true)
MiniMusica = Instance.new("ImageLabel")
MiniMusica.Size = UDim2.new(1, 0, 1, 0)
MiniMusica.Position = UDim2.new(0, 0, 0, 0)
MiniMusica.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniMusica.BorderSizePixel = 0
MiniMusica.Visible = true
MiniMusica.ImageRectOffset = Vector2.new(0, 0)
MiniMusica.ImageRectSize = Vector2.new(0, 0)
MiniMusica.Image = "rbxassetid://120329190202259"
MiniMusica.ZIndex = 3
MiniMusica.Parent = ImageButton2
MiniVideo = Instance.new("VideoFrame")
MiniVideo.Size = UDim2.new(1, 0, 1, 0)
MiniVideo.Position = UDim2.new(0, 0, 0, 0)
MiniVideo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniVideo.BorderSizePixel = 0
MiniVideo.Visible = false
MiniVideo.Video = ""
MiniVideo.Volume = 1
MiniVideo.Looped = false
MiniVideo.ZIndex = 3
MiniVideo.Parent = ImageButton2
MiniBack = Instance.new("ImageButton")
MiniBack.Size = UDim2.new(0.18, -8, 0.27, 0)
MiniBack.AnchorPoint = Vector2.new(0.5, 1)
MiniBack.Position = UDim2.new(0.105, 0, 0.94, 0)
MiniBack.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniBack.BackgroundTransparency = 0.5
MiniBack.Image = "rbxassetid://122582556337724"
MiniBack.Visible = false
MiniBack.ZIndex = 3
MiniBack.Parent = ImageButton2
MiniRetroceder = Instance.new("ImageButton")
MiniRetroceder.Size = UDim2.new(0.18, -8, 0.27, 0)
MiniRetroceder.AnchorPoint = Vector2.new(0.5, 1)
MiniRetroceder.Position = UDim2.new(0.3025, 0, 0.94, 0)
MiniRetroceder.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniRetroceder.BackgroundTransparency = 0.5
MiniRetroceder.Image = "rbxassetid://95993997488260"
MiniRetroceder.Visible = false
MiniRetroceder.ZIndex = 3
MiniRetroceder.Parent = ImageButton2
MiniPlay = Instance.new("ImageButton")
MiniPlay.Size = UDim2.new(0.18, -8, 0.27, 0)
MiniPlay.AnchorPoint = Vector2.new(0.5, 1)
MiniPlay.Position = UDim2.new(0.5, 0, 0.94, 0)
MiniPlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniPlay.BackgroundTransparency = 0.5
MiniPlay.Image = "rbxassetid://119936293795425"
MiniPlay.Visible = false
MiniPlay.ZIndex = 3
MiniPlay.Parent = ImageButton2
MiniAvancar = Instance.new("ImageButton")
MiniAvancar.Size = UDim2.new(0.18, -8, 0.27, 0)
MiniAvancar.AnchorPoint = Vector2.new(0.5, 1)
MiniAvancar.Position = UDim2.new(0.6975, 0, 0.94, 0)
MiniAvancar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniAvancar.BackgroundTransparency = 0.5
MiniAvancar.Image = "rbxassetid://95582496868769"
MiniAvancar.Visible = false
MiniAvancar.ZIndex = 3
MiniAvancar.Parent = ImageButton2
MiniSkip = Instance.new("ImageButton")
MiniSkip.Size = UDim2.new(0.18, -8, 0.27, 0)
MiniSkip.AnchorPoint = Vector2.new(0.5, 1)
MiniSkip.Position = UDim2.new(0.895, 0, 0.94, 0)
MiniSkip.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MiniSkip.BackgroundTransparency = 0.5
MiniSkip.Image = "rbxassetid://101914600863480"
MiniSkip.Visible = false
MiniSkip.ZIndex = 3
MiniSkip.Parent = ImageButton2
TelaCheia = Instance.new("ImageButton")
TelaCheia.Size = UDim2.new(0.18, -8, 0.27, 0)
TelaCheia.AnchorPoint = Vector2.new(0.5, 0)
TelaCheia.Position = UDim2.new(0.105, 0, 0.03, 0)
TelaCheia.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TelaCheia.BackgroundTransparency = 0.5
TelaCheia.Image = "rbxassetid://73952228795506"
TelaCheia.Visible = false
TelaCheia.ZIndex = 3
TelaCheia.Parent = ImageButton2
FecharMini = Instance.new("ImageButton")
FecharMini.Size = UDim2.new(0.18, -8, 0.27, 0)
FecharMini.AnchorPoint = Vector2.new(0.5, 0)
FecharMini.Position = UDim2.new(0.895, 0, 0.03, 0)
FecharMini.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FecharMini.BackgroundTransparency = 0.5
FecharMini.Image = "rbxassetid://71780293592221"
FecharMini.Visible = false
FecharMini.ZIndex = 3
FecharMini.Parent = ImageButton2
TituloEqua = Instance.new("Frame")
TituloEqua.Size = UDim2.new(0, 235, 0, 43)
TituloEqua.Position = UDim2.new(0, 6, 0, 6)
TituloEqua.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TituloEqua.BorderSizePixel = 0
TituloEqua.Parent = Tela3
NomeEqua = Instance.new("TextLabel")
NomeEqua.Size = UDim2.new(1, 0, 1, 0)
NomeEqua.Position = UDim2.new(0, 0, 0, 0)
NomeEqua.BackgroundTransparency = 1
NomeEqua.Text = Traducao.Equalizador
NomeEqua.TextColor3 = Color3.fromRGB(255, 0, 0)
NomeEqua.Font = Enum.Font.SourceSansBold
NomeEqua.TextScaled = true
NomeEqua.Parent = TituloEqua
EquaFrame = Instance.new("Frame")
EquaFrame.Size = UDim2.new(0, 235, 0, 187)
EquaFrame.Position = UDim2.new(0, 6, 0, 58)
EquaFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
EquaFrame.BorderSizePixel = 0
EquaFrame.Parent = Tela3
NoEquaFrame = Instance.new("Frame")
NoEquaFrame.Size = UDim2.new(0, 235, 0, 129)
NoEquaFrame.Position = UDim2.new(0, 6, 0, 116)
NoEquaFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
NoEquaFrame.BorderSizePixel = 0
NoEquaFrame.Visible = false
NoEquaFrame.Parent = Tela3
Blockedicon = Instance.new("ImageLabel")
Blockedicon.Size = UDim2.new(0, 60, 0, 60)
Blockedicon.AnchorPoint = Vector2.new(0.5, 0.5)
Blockedicon.Position = UDim2.new(0.5, 0, 0.5, -23)
Blockedicon.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
Blockedicon.BackgroundTransparency = 1
Blockedicon.Image = "rbxassetid://140149151607570"
Blockedicon.Parent = NoEquaFrame
ErroEqua = Instance.new("TextLabel")
ErroEqua.Size = UDim2.new(0, 224, 0, 42)
ErroEqua.Position = UDim2.new(0, 5, 0, 82)
ErroEqua.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ErroEqua.BackgroundTransparency = 0.5
ErroEqua.RichText = true
ErroEqua.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.RecursoTi .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.RecursoTe .. "</font>"
ErroEqua.Font = Enum.Font.SourceSansBold
ErroEqua.TextScaled = true
ErroEqua.Parent = NoEquaFrame
BaseSF = Instance.new("Frame")
BaseSF.Size = UDim2.new(1, 0, 1, -4)
BaseSF.Position = UDim2.new(0, 0, 0, 2)
BaseSF.BackgroundTransparency = 1
BaseSF.BorderSizePixel = 0
BaseSF.ClipsDescendants = true
BaseSF.Parent = EquaFrame
ScrollEqua = Instance.new("ScrollingFrame")
ScrollEqua.Size = UDim2.new(1, -1, 1, 0)
ScrollEqua.Position = UDim2.new(0, 0, 0, 0)
ScrollEqua.BackgroundTransparency = 1
ScrollEqua.BorderSizePixel = 0
ScrollEqua.ScrollBarThickness = 1
ScrollEqua.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollEqua.ScrollBarImageTransparency = 0.5
ScrollEqua.CanvasSize = UDim2.new(0, 0, 0, 1015)
ScrollEqua.CanvasPosition = Vector2.new(0, 0)
ScrollEqua.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollEqua.ScrollingEnabled = true
ScrollEqua.ClipsDescendants = true
ScrollEqua.Parent = BaseSF
Volume = Instance.new("Frame")
Volume.Size = UDim2.new(0, 219, 0, 35)
Volume.Position = UDim2.new(0, 8, 0, 5)
Volume.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Volume.Parent = ScrollEqua
IconeVolume = Instance.new("ImageLabel")
IconeVolume.Size = UDim2.new(0, 35, 0, 35)
IconeVolume.Position = UDim2.new(0, 0, 0, 0)
IconeVolume.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeVolume.BackgroundTransparency = 0
IconeVolume.Image = "rbxassetid://89282663179812"
IconeVolume.Parent = Volume
VolumeBox = Instance.new("TextBox")
VolumeBox.Size = UDim2.new(0, 182, 1, 0)
VolumeBox.Position = UDim2.new(0, 39, 0, 0)
VolumeBox.BackgroundTransparency = 1
VolumeBox.Text = "1"
VolumeBox.PlaceholderText = Traducao.Volume
VolumeBox.TextWrapped = true
VolumeBox.TextColor3 = Color3.fromRGB(255, 255, 255)
VolumeBox.Font = Enum.Font.SourceSansBold
VolumeBox.TextScaled = true
VolumeBox.Parent = Volume
Pitch = Instance.new("Frame")
Pitch.Size = UDim2.new(0, 219, 0, 35)
Pitch.Position = UDim2.new(0, 8, 0, 50)
Pitch.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Pitch.Parent = ScrollEqua
IconePitch = Instance.new("ImageLabel")
IconePitch.Size = UDim2.new(0, 35, 0, 35)
IconePitch.Position = UDim2.new(0, 0, 0, 0)
IconePitch.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconePitch.BackgroundTransparency = 0
IconePitch.Image = "rbxassetid://102339134358611"
IconePitch.Parent = Pitch
PitchBox = Instance.new("TextBox")
PitchBox.Size = UDim2.new(0, 182, 1, 0)
PitchBox.Position = UDim2.new(0, 39, 0, 0)
PitchBox.BackgroundTransparency = 1
PitchBox.Text = "1"
PitchBox.PlaceholderText = "Pitch"
PitchBox.TextWrapped = true
PitchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PitchBox.Font = Enum.Font.SourceSansBold
PitchBox.TextScaled = true
PitchBox.Parent = Pitch
FrequenciaTitulo = Instance.new("Frame")
FrequenciaTitulo.Size = UDim2.new(0, 219, 0, 25)
FrequenciaTitulo.Position = UDim2.new(0, 8, 0, 105)
FrequenciaTitulo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FrequenciaTitulo.BackgroundTransparency = 0.6
FrequenciaTitulo.BorderSizePixel = 1
FrequenciaTitulo.Parent = ScrollEqua
TextoFrenquencia = Instance.new("TextLabel")
TextoFrenquencia.Size = UDim2.new(1, -70, 1, -4)
TextoFrenquencia.Position = UDim2.new(0, 35, 0, 2)
TextoFrenquencia.BackgroundTransparency = 1
TextoFrenquencia.Text = Traducao.Freque
TextoFrenquencia.Font = Enum.Font.Garamond
TextoFrenquencia.TextColor3 = Color3.fromRGB(255, 0, 0)
TextoFrenquencia.TextScaled = true
TextoFrenquencia.Parent = FrequenciaTitulo
Graves = Instance.new("Frame")
Graves.Size = UDim2.new(0, 219, 0, 35)
Graves.Position = UDim2.new(0, 8, 0, 150)
Graves.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Graves.Parent = ScrollEqua
IconeGraves = Instance.new("ImageLabel")
IconeGraves.Size = UDim2.new(0, 35, 0, 35)
IconeGraves.Position = UDim2.new(0, 0, 0, 0)
IconeGraves.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeGraves.BackgroundTransparency = 0
IconeGraves.Image = "rbxassetid://91932971942355"
IconeGraves.Parent = Graves
GravesBox = Instance.new("TextBox")
GravesBox.Size = UDim2.new(0, 182, 1, 0)
GravesBox.Position = UDim2.new(0, 39, 0, 0)
GravesBox.BackgroundTransparency = 1
GravesBox.Text = "1"
GravesBox.PlaceholderText = Traducao.Graves
GravesBox.TextWrapped = true
GravesBox.TextColor3 = Color3.fromRGB(255, 255, 255)
GravesBox.Font = Enum.Font.SourceSansBold
GravesBox.TextScaled = true
GravesBox.Parent = Graves
Medios = Instance.new("Frame")
Medios.Size = UDim2.new(0, 219, 0, 35)
Medios.Position = UDim2.new(0, 8, 0, 195)
Medios.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Medios.Parent = ScrollEqua
IconeMedios = Instance.new("ImageLabel")
IconeMedios.Size = UDim2.new(0, 35, 0, 35)
IconeMedios.Position = UDim2.new(0, 0, 0, 0)
IconeMedios.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeMedios.BackgroundTransparency = 0
IconeMedios.Image = "rbxassetid://91932971942355"
IconeMedios.Parent = Medios
MediosBox = Instance.new("TextBox")
MediosBox.Size = UDim2.new(0, 182, 1, 0)
MediosBox.Position = UDim2.new(0, 39, 0, 0)
MediosBox.BackgroundTransparency = 1
MediosBox.Text = "1"
MediosBox.PlaceholderText = Traducao.Medios
MediosBox.TextWrapped = true
MediosBox.TextColor3 = Color3.fromRGB(255, 255, 255)
MediosBox.Font = Enum.Font.SourceSansBold
MediosBox.TextScaled = true
MediosBox.Parent = Medios
Agudos = Instance.new("Frame")
Agudos.Size = UDim2.new(0, 219, 0, 35)
Agudos.Position = UDim2.new(0, 8, 0, 240)
Agudos.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Agudos.Parent = ScrollEqua
IconeAgudos = Instance.new("ImageLabel")
IconeAgudos.Size = UDim2.new(0, 35, 0, 35)
IconeAgudos.Position = UDim2.new(0, 0, 0, 0)
IconeAgudos.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeAgudos.BackgroundTransparency = 0
IconeAgudos.Image = "rbxassetid://91932971942355"
IconeAgudos.Parent = Agudos
AgudosBox = Instance.new("TextBox")
AgudosBox.Size = UDim2.new(0, 182, 1, 0)
AgudosBox.Position = UDim2.new(0, 39, 0, 0)
AgudosBox.BackgroundTransparency = 1
AgudosBox.Text = "1"
AgudosBox.PlaceholderText = Traducao.Agudos
AgudosBox.TextWrapped = true
AgudosBox.TextColor3 = Color3.fromRGB(255, 255, 255)
AgudosBox.Font = Enum.Font.SourceSansBold
AgudosBox.TextScaled = true
AgudosBox.Parent = Agudos
EfeitosTitulo = Instance.new("Frame")
EfeitosTitulo.Size = UDim2.new(0, 219, 0, 25)
EfeitosTitulo.Position = UDim2.new(0, 8, 0, 295)
EfeitosTitulo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
EfeitosTitulo.BackgroundTransparency = 0.6
EfeitosTitulo.BorderSizePixel = 1
EfeitosTitulo.Parent = ScrollEqua
TextoEfeitos = Instance.new("TextLabel")
TextoEfeitos.Size = UDim2.new(1, -70, 1, -4)
TextoEfeitos.Position = UDim2.new(0, 35, 0, 2)
TextoEfeitos.BackgroundTransparency = 1
TextoEfeitos.Text = Traducao.Efeitos
TextoEfeitos.Font = Enum.Font.Garamond
TextoEfeitos.TextColor3 = Color3.fromRGB(255, 0, 0)
TextoEfeitos.TextScaled = true
TextoEfeitos.Parent = EfeitosTitulo
Nenhum = Instance.new("ImageButton")
Nenhum.Name = "Nenhum"
Nenhum.Size = UDim2.new(0, 219, 0, 35)
Nenhum.Position = UDim2.new(0, 8, 0, 340)
Nenhum.AutoButtonColor = false
Nenhum.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
Nenhum.Parent = ScrollEqua
IconeNenhum = Instance.new("ImageLabel")
IconeNenhum.Size = UDim2.new(0, 35, 0, 35)
IconeNenhum.Position = UDim2.new(0, 0, 0, 0)
IconeNenhum.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeNenhum.BackgroundTransparency = 0
IconeNenhum.Image = "rbxassetid://130043384241999"
IconeNenhum.Parent = Nenhum
NenhumTexto = Instance.new("TextLabel")
NenhumTexto.Size = UDim2.new(0, 182, 1, 0)
NenhumTexto.Position = UDim2.new(0, 39, 0, 0)
NenhumTexto.BackgroundTransparency = 1
NenhumTexto.Text = Traducao.Nenhum
NenhumTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
NenhumTexto.Font = Enum.Font.SourceSansBold
NenhumTexto.TextScaled = true
NenhumTexto.Parent = Nenhum
Reverb = Instance.new("ImageButton")
Reverb.Name = "Reverb"
Reverb.Size = UDim2.new(0, 219, 0, 35)
Reverb.Position = UDim2.new(0, 8, 0, 385)
Reverb.AutoButtonColor = false
Reverb.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Reverb.Parent = ScrollEqua
IconeReverb = Instance.new("ImageLabel")
IconeReverb.Size = UDim2.new(0, 35, 0, 35)
IconeReverb.Position = UDim2.new(0, 0, 0, 0)
IconeReverb.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeReverb.BackgroundTransparency = 0
IconeReverb.Image = "rbxassetid://72645952367955"
IconeReverb.Parent = Reverb
ReverbTexto = Instance.new("TextLabel")
ReverbTexto.Size = UDim2.new(0, 182, 1, 0)
ReverbTexto.Position = UDim2.new(0, 39, 0, 0)
ReverbTexto.BackgroundTransparency = 1
ReverbTexto.Text = "Reverb"
ReverbTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
ReverbTexto.Font = Enum.Font.SourceSansBold
ReverbTexto.TextScaled = true
ReverbTexto.Parent = Reverb
Echo = Instance.new("ImageButton")
Echo.Name = "Echo"
Echo.Size = UDim2.new(0, 219, 0, 35)
Echo.Position = UDim2.new(0, 8, 0, 430)
Echo.AutoButtonColor = false
Echo.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Echo.Parent = ScrollEqua
IconeEcho = Instance.new("ImageLabel")
IconeEcho.Size = UDim2.new(0, 35, 0, 35)
IconeEcho.Position = UDim2.new(0, 0, 0, 0)
IconeEcho.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeEcho.BackgroundTransparency = 0
IconeEcho.Image = "rbxassetid://72645952367955"
IconeEcho.Parent = Echo
EchoTexto = Instance.new("TextLabel")
EchoTexto.Size = UDim2.new(0, 182, 1, 0)
EchoTexto.Position = UDim2.new(0, 39, 0, 0)
EchoTexto.BackgroundTransparency = 1
EchoTexto.Text = "Echo"
EchoTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
EchoTexto.Font = Enum.Font.SourceSansBold
EchoTexto.TextScaled = true
EchoTexto.Parent = Echo
Distortion = Instance.new("ImageButton")
Distortion.Name = "Distortion"
Distortion.Size = UDim2.new(0, 219, 0, 35)
Distortion.Position = UDim2.new(0, 8, 0, 475)
Distortion.AutoButtonColor = false
Distortion.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Distortion.Parent = ScrollEqua
IconeDistortion = Instance.new("ImageLabel")
IconeDistortion.Size = UDim2.new(0, 35, 0, 35)
IconeDistortion.Position = UDim2.new(0, 0, 0, 0)
IconeDistortion.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeDistortion.Image = "rbxassetid://72645952367955"
IconeDistortion.Parent = Distortion
DistortionTexto = Instance.new("TextLabel")
DistortionTexto.Size = UDim2.new(0, 182, 1, 0)
DistortionTexto.Position = UDim2.new(0, 39, 0, 0)
DistortionTexto.BackgroundTransparency = 1
DistortionTexto.Text = "Distortion"
DistortionTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
DistortionTexto.Font = Enum.Font.SourceSansBold
DistortionTexto.TextScaled = true
DistortionTexto.Parent = Distortion
Chorus = Instance.new("ImageButton")
Chorus.Name = "Chorus"
Chorus.Size = UDim2.new(0, 219, 0, 35)
Chorus.Position = UDim2.new(0, 8, 0, 520)
Chorus.AutoButtonColor = false
Chorus.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Chorus.Parent = ScrollEqua
IconeChorus = Instance.new("ImageLabel")
IconeChorus.Size = UDim2.new(0, 35, 0, 35)
IconeChorus.Position = UDim2.new(0, 0, 0, 0)
IconeChorus.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeChorus.Image = "rbxassetid://72645952367955"
IconeChorus.Parent = Chorus
ChorusTexto = Instance.new("TextLabel")
ChorusTexto.Size = UDim2.new(0, 182, 1, 0)
ChorusTexto.Position = UDim2.new(0, 39, 0, 0)
ChorusTexto.BackgroundTransparency = 1
ChorusTexto.Text = "Chorus"
ChorusTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
ChorusTexto.Font = Enum.Font.SourceSansBold
ChorusTexto.TextScaled = true
ChorusTexto.Parent = Chorus
Flanger = Instance.new("ImageButton")
Flanger.Name = "Flanger"
Flanger.Size = UDim2.new(0, 219, 0, 35)
Flanger.Position = UDim2.new(0, 8, 0, 565)
Flanger.AutoButtonColor = false
Flanger.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Flanger.Parent = ScrollEqua
IconeFlanger = Instance.new("ImageLabel")
IconeFlanger.Size = UDim2.new(0, 35, 0, 35)
IconeFlanger.Position = UDim2.new(0, 0, 0, 0)
IconeFlanger.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeFlanger.Image = "rbxassetid://72645952367955"
IconeFlanger.Parent = Flanger
FlangerTexto = Instance.new("TextLabel")
FlangerTexto.Size = UDim2.new(0, 182, 1, 0)
FlangerTexto.Position = UDim2.new(0, 39, 0, 0)
FlangerTexto.BackgroundTransparency = 1
FlangerTexto.Text = "Flanger"
FlangerTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
FlangerTexto.Font = Enum.Font.SourceSansBold
FlangerTexto.TextScaled = true
FlangerTexto.Parent = Flanger
Tremolo = Instance.new("ImageButton")
Tremolo.Name = "Tremolo"
Tremolo.Size = UDim2.new(0, 219, 0, 35)
Tremolo.Position = UDim2.new(0, 8, 0, 610)
Tremolo.AutoButtonColor = false
Tremolo.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Tremolo.Parent = ScrollEqua
IconeTremolo = Instance.new("ImageLabel")
IconeTremolo.Size = UDim2.new(0, 35, 0, 35)
IconeTremolo.Position = UDim2.new(0, 0, 0, 0)
IconeTremolo.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeTremolo.Image = "rbxassetid://72645952367955"
IconeTremolo.Parent = Tremolo
TremoloTexto = Instance.new("TextLabel")
TremoloTexto.Size = UDim2.new(0, 182, 1, 0)
TremoloTexto.Position = UDim2.new(0, 39, 0, 0)
TremoloTexto.BackgroundTransparency = 1
TremoloTexto.Text = "Tremolo"
TremoloTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
TremoloTexto.Font = Enum.Font.SourceSansBold
TremoloTexto.TextScaled = true
TremoloTexto.Parent = Tremolo
Compressor = Instance.new("ImageButton")
Compressor.Name = "Compressor"
Compressor.Size = UDim2.new(0, 219, 0, 35)
Compressor.Position = UDim2.new(0, 8, 0, 655)
Compressor.AutoButtonColor = false
Compressor.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Compressor.Parent = ScrollEqua
IconeCompressor = Instance.new("ImageLabel")
IconeCompressor.Size = UDim2.new(0, 35, 0, 35)
IconeCompressor.Position = UDim2.new(0, 0, 0, 0)
IconeCompressor.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeCompressor.Image = "rbxassetid://72645952367955"
IconeCompressor.Parent = Compressor
CompressorTexto = Instance.new("TextLabel")
CompressorTexto.Size = UDim2.new(0, 182, 1, 0)
CompressorTexto.Position = UDim2.new(0, 39, 0, 0)
CompressorTexto.BackgroundTransparency = 1
CompressorTexto.Text = "Compressor"
CompressorTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
CompressorTexto.Font = Enum.Font.SourceSansBold
CompressorTexto.TextScaled = true
CompressorTexto.Parent = Compressor
Radio = Instance.new("ImageButton")
Radio.Name = "Radio"
Radio.Size = UDim2.new(0, 219, 0, 35)
Radio.Position = UDim2.new(0, 8, 0, 700)
Radio.AutoButtonColor = false
Radio.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Radio.Parent = ScrollEqua
IconeRadio = Instance.new("ImageLabel")
IconeRadio.Size = UDim2.new(0, 35, 0, 35)
IconeRadio.Position = UDim2.new(0, 0, 0, 0)
IconeRadio.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeRadio.Image = "rbxassetid://72645952367955"
IconeRadio.Parent = Radio
RadioTexto = Instance.new("TextLabel")
RadioTexto.Size = UDim2.new(0, 182, 1, 0)
RadioTexto.Position = UDim2.new(0, 39, 0, 0)
RadioTexto.BackgroundTransparency = 1
RadioTexto.Text = "Radio"
RadioTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
RadioTexto.Font = Enum.Font.SourceSansBold
RadioTexto.TextScaled = true
RadioTexto.Parent = Radio
Cinema = Instance.new("ImageButton")
Cinema.Name = "Cinema"
Cinema.Size = UDim2.new(0, 219, 0, 35)
Cinema.Position = UDim2.new(0, 8, 0, 745)
Cinema.AutoButtonColor = false
Cinema.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Cinema.Parent = ScrollEqua
IconeCinema = Instance.new("ImageLabel")
IconeCinema.Size = UDim2.new(0, 35, 0, 35)
IconeCinema.Position = UDim2.new(0, 0, 0, 0)
IconeCinema.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeCinema.Image = "rbxassetid://72645952367955"
IconeCinema.Parent = Cinema
CinemaTexto = Instance.new("TextLabel")
CinemaTexto.Size = UDim2.new(0, 182, 1, 0)
CinemaTexto.Position = UDim2.new(0, 39, 0, 0)
CinemaTexto.BackgroundTransparency = 1
CinemaTexto.Text = "Cinema"
CinemaTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
CinemaTexto.Font = Enum.Font.SourceSansBold
CinemaTexto.TextScaled = true
CinemaTexto.Parent = Cinema
Underwater = Instance.new("ImageButton")
Underwater.Name = "Underwater"
Underwater.Size = UDim2.new(0, 219, 0, 35)
Underwater.Position = UDim2.new(0, 8, 0, 790)
Underwater.AutoButtonColor = false
Underwater.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Underwater.Parent = ScrollEqua
IconeUnderwater = Instance.new("ImageLabel")
IconeUnderwater.Size = UDim2.new(0, 35, 0, 35)
IconeUnderwater.Position = UDim2.new(0, 0, 0, 0)
IconeUnderwater.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeUnderwater.Image = "rbxassetid://72645952367955"
IconeUnderwater.Parent = Underwater
UnderwaterTexto = Instance.new("TextLabel")
UnderwaterTexto.Size = UDim2.new(0, 182, 1, 0)
UnderwaterTexto.Position = UDim2.new(0, 39, 0, 0)
UnderwaterTexto.BackgroundTransparency = 1
UnderwaterTexto.Text = "Underwater"
UnderwaterTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
UnderwaterTexto.Font = Enum.Font.SourceSansBold
UnderwaterTexto.TextScaled = true
UnderwaterTexto.Parent = Underwater
Kid = Instance.new("ImageButton")
Kid.Name = "Kid"
Kid.Size = UDim2.new(0, 219, 0, 35)
Kid.Position = UDim2.new(0, 8, 0, 835)
Kid.AutoButtonColor = false
Kid.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Kid.Parent = ScrollEqua
IconeKid = Instance.new("ImageLabel")
IconeKid.Size = UDim2.new(0, 35, 0, 35)
IconeKid.Position = UDim2.new(0, 0, 0, 0)
IconeKid.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeKid.BackgroundTransparency = 0
IconeKid.Image = "rbxassetid://72645952367955"
IconeKid.Parent = Kid
KidTexto = Instance.new("TextLabel")
KidTexto.Size = UDim2.new(0, 182, 1, 0)
KidTexto.Position = UDim2.new(0, 39, 0, 0)
KidTexto.BackgroundTransparency = 1
KidTexto.Text = "Kid"
KidTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
KidTexto.Font = Enum.Font.SourceSansBold
KidTexto.TextScaled = true
KidTexto.Parent = Kid
Robot = Instance.new("ImageButton")
Robot.Name = "Robot"
Robot.Size = UDim2.new(0, 219, 0, 35)
Robot.Position = UDim2.new(0, 8, 0, 880)
Robot.AutoButtonColor = false
Robot.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Robot.Parent = ScrollEqua
IconeRobot = Instance.new("ImageLabel")
IconeRobot.Size = UDim2.new(0, 35, 0, 35)
IconeRobot.Position = UDim2.new(0, 0, 0, 0)
IconeRobot.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeRobot.BackgroundTransparency = 0
IconeRobot.Image = "rbxassetid://72645952367955"
IconeRobot.Parent = Robot
RobotTexto = Instance.new("TextLabel")
RobotTexto.Size = UDim2.new(0, 182, 1, 0)
RobotTexto.Position = UDim2.new(0, 39, 0, 0)
RobotTexto.BackgroundTransparency = 1
RobotTexto.Text = "Bug"
RobotTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
RobotTexto.Font = Enum.Font.SourceSansBold
RobotTexto.TextScaled = true
RobotTexto.Parent = Robot
Slowed = Instance.new("ImageButton")
Slowed.Name = "Slowed"
Slowed.Size = UDim2.new(0, 219, 0, 35)
Slowed.Position = UDim2.new(0, 8, 0, 925)
Slowed.AutoButtonColor = false
Slowed.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Slowed.Parent = ScrollEqua
IconeSlowed = Instance.new("ImageLabel")
IconeSlowed.Size = UDim2.new(0, 35, 0, 35)
IconeSlowed.Position = UDim2.new(0, 0, 0, 0)
IconeSlowed.BackgroundColor3 = Color3.fromRGB(37, 33, 32)
IconeSlowed.BackgroundTransparency = 0
IconeSlowed.Image = "rbxassetid://72645952367955"
IconeSlowed.Parent = Slowed
SlowedTexto = Instance.new("TextLabel")
SlowedTexto.Size = UDim2.new(0, 182, 1, 0)
SlowedTexto.Position = UDim2.new(0, 39, 0, 0)
SlowedTexto.BackgroundTransparency = 1
SlowedTexto.Text = "Slowed"
SlowedTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
SlowedTexto.Font = Enum.Font.SourceSansBold
SlowedTexto.TextScaled = true
SlowedTexto.Parent = Slowed
ResetarEqua = Instance.new("ImageButton")
ResetarEqua.Name = "Resetar"
ResetarEqua.Size = UDim2.new(0, 219, 0, 35)
ResetarEqua.Position = UDim2.new(0, 8, 0, 975)
ResetarEqua.AutoButtonColor = false
ResetarEqua.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ResetarEqua.Parent = ScrollEqua
ResetarTexto = Instance.new("TextLabel")
ResetarTexto.Size = UDim2.new(1, 0, 1, 0)
ResetarTexto.Position = UDim2.new(0, 0, 0, 0)
ResetarTexto.BackgroundTransparency = 1
ResetarTexto.Text = "Reset"
ResetarTexto.TextColor3 = Color3.fromRGB(255, 0, 0)
ResetarTexto.Font = Enum.Font.SourceSansBold
ResetarTexto.TextScaled = true
ResetarTexto.Parent = ResetarEqua
Pesquisa = Instance.new("Frame")
Pesquisa.Size = UDim2.new(0, 235, 0, 43)
Pesquisa.Position = UDim2.new(0, 6, 0, 6)
Pesquisa.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Pesquisa.BorderSizePixel = 0
Pesquisa.Parent = Tela4
Lupa = Instance.new("ImageButton")
Lupa.Size = UDim2.new(0, 43, 0, 43)
Lupa.Position = UDim2.new(0, 0, 0, 0)
Lupa.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
Lupa.Image = "rbxassetid://78857002895466"
Lupa.Active = true
Lupa.Parent = Pesquisa
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(0, 2, 1, 0)
Linha.Position = UDim2.new(0, 43, 0, 0)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = Pesquisa
PesquisarBox = Instance.new("TextBox")
PesquisarBox.Size = UDim2.new(0, 139, 0, 37)
PesquisarBox.Position = UDim2.new(0, 48, 0, 3)
PesquisarBox.Text = ""
PesquisarBox.PlaceholderText = Traducao.Pesquisar
PesquisarBox.TextScaled = true
PesquisarBox.TextWrapped = true
PesquisarBox.ClearTextOnFocus = false
PesquisarBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PesquisarBox.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
PesquisarBox.BackgroundTransparency = 1
PesquisarBox.Active = true
PesquisarBox.Parent = Pesquisa
Linha2 = Instance.new("Frame")
Linha2.Size = UDim2.new(0, 2, 1, 0)
Linha2.Position = UDim2.new(0, 190, 0, 0)
Linha2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha2.BorderSizePixel = 0
Linha2.Parent = Pesquisa
Filtro = Instance.new("ImageButton")
Filtro.Size = UDim2.new(0, 33, 0, 33)
Filtro.Position = UDim2.new(0, 197, 0, 5)
Filtro.AutoButtonColor = false
Filtro.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Filtro.Image = "rbxassetid://128216827107080"
Filtro.Parent = Pesquisa
DownloadFrame = Instance.new("Frame")
DownloadFrame.Size = UDim2.new(0, 235, 0, 151)
DownloadFrame.Position = UDim2.new(0, 6, 0, 58)
DownloadFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
DownloadFrame.BorderSizePixel = 0
DownloadFrame.Parent = Tela4
DownloadFrameTexto = Instance.new("TextLabel")
DownloadFrameTexto.Size = UDim2.new(0, 223, 0, 40)
DownloadFrameTexto.Position = UDim2.new(0, 6, 0, 105)
DownloadFrameTexto.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
DownloadFrameTexto.BackgroundTransparency = 0.5
DownloadFrameTexto.RichText = true
DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.PesquiseTitle .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.PesquiseText .. "</font>"
DownloadFrameTexto.Font = Enum.Font.SourceSansBold
DownloadFrameTexto.TextScaled = true
DownloadFrameTexto.Visible = true
DownloadFrameTexto.Parent = DownloadFrame
padding2 = Instance.new("UIPadding")
padding2.PaddingLeft = UDim.new(0, 2)
padding2.PaddingRight = UDim.new(0, 2)
padding2.PaddingTop = UDim.new(0, 2)
padding2.PaddingBottom = UDim.new(0, 2)
padding2.Parent = DownloadFrameTexto
PaginaFrame = Instance.new("Frame")
PaginaFrame.Size = UDim2.new(0, 235, 0, 27)
PaginaFrame.Position = UDim2.new(0, 6, 0, 218)
PaginaFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
PaginaFrame.BorderSizePixel = 0
PaginaFrame.Visible = false
PaginaFrame.Parent = Tela4
ScrollPagina = Instance.new("ScrollingFrame")
ScrollPagina.Size = UDim2.new(1, -6, 1, 0)
ScrollPagina.Position = UDim2.new(0, 3, 0, 0)
ScrollPagina.BackgroundTransparency = 1
ScrollPagina.BorderSizePixel = 0
ScrollPagina.ScrollBarThickness = 1
ScrollPagina.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollPagina.ScrollBarImageTransparency = 0.5
ScrollPagina.CanvasSize = UDim2.new(0, 280, 0, 0)
ScrollPagina.ScrollingDirection = Enum.ScrollingDirection.X
ScrollPagina.ClipsDescendants = true
ScrollPagina.Parent = PaginaFrame
PaginaEsperandoFrame = Instance.new("Frame")
PaginaEsperandoFrame.Size = UDim2.new(0, 235, 0, 27)
PaginaEsperandoFrame.Position = UDim2.new(0, 6, 0, 218)
PaginaEsperandoFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
PaginaEsperandoFrame.BorderSizePixel = 0
PaginaEsperandoFrame.Visible = true
PaginaEsperandoFrame.Parent = Tela4
PaginaEsperandoIcon = Instance.new("ImageLabel")
PaginaEsperandoIcon.Size = UDim2.new(0, 27, 0, 27)
PaginaEsperandoIcon.Position = UDim2.new(0, 0, 0, 0)
PaginaEsperandoIcon.BackgroundTransparency = 1
PaginaEsperandoIcon.Image = "rbxassetid://130610275359163"
PaginaEsperandoIcon.Parent = PaginaEsperandoFrame
PaginaEsperandoText = Instance.new("TextLabel")
PaginaEsperandoText.Size = UDim2.new(1, -36, 1, 0)
PaginaEsperandoText.Position = UDim2.new(0, 32, 0, 0)
PaginaEsperandoText.RichText = true
PaginaEsperandoText.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.RecursoTi .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.NaoPodePagina .. "</font>"
PaginaEsperandoText.TextScaled = true
PaginaEsperandoText.Font = Enum.Font.SourceSansBold
PaginaEsperandoText.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
PaginaEsperandoText.BackgroundTransparency = 1
PaginaEsperandoText.BorderSizePixel = 0
PaginaEsperandoText.Parent = PaginaEsperandoFrame
Aguardando = Instance.new("ImageLabel")
Aguardando.Size = UDim2.new(0, 80, 0, 80)
Aguardando.AnchorPoint = Vector2.new(0.5, 0.5)
Aguardando.Position = UDim2.new(0.5, 2, 0.5, -20)
Aguardando.BackgroundTransparency = 1
Aguardando.Image = "rbxassetid://130321829564804"
Aguardando.Visible = true
Aguardando.Parent = DownloadFrame
Loading = Instance.new("ImageLabel")
Loading.Size = UDim2.new(0, 75, 0, 75)
Loading.AnchorPoint = Vector2.new(0.5, 0.5)
Loading.Position = UDim2.new(0.5, 0, 0.5, -2)
Loading.BackgroundTransparency = 1
Loading.Image = "rbxassetid://124877910068047"
Loading.Visible = false
Loading.Parent = DownloadFrame
SemResultado = Instance.new("ImageLabel")
SemResultado.Size = UDim2.new(0, 80, 0, 80)
SemResultado.AnchorPoint = Vector2.new(0.5, 0.5)
SemResultado.Position = UDim2.new(0.5, 3, 0.5, -20)
SemResultado.BackgroundTransparency = 1
SemResultado.Image = "rbxassetid://94766101394526"
SemResultado.Visible = false
SemResultado.Parent = DownloadFrame
Resultados = Instance.new("Frame")
Resultados.Size = UDim2.new(1, 0, 1, -4)
Resultados.Position = UDim2.new(0, 0, 0, 2)
Resultados.BackgroundTransparency = 1
Resultados.BorderSizePixel = 0
Resultados.ClipsDescendants = true
Resultados.Parent = DownloadFrame
FiltroFrame = Instance.new("Frame")
FiltroFrame.Size = UDim2.new(1, 0, 1, 0)
FiltroFrame.Position = UDim2.new(0, 0, 0, 0)
FiltroFrame.BackgroundTransparency = 1
FiltroFrame.BorderSizePixel = 0
FiltroFrame.Visible = false
FiltroFrame.Parent = Resultados
TituloFiltro = Instance.new("TextLabel")
TituloFiltro.Size = UDim2.new(0, 227, 0, 24)
TituloFiltro.Position = UDim2.new(0, 4, 0, 2)
TituloFiltro.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TituloFiltro.TextColor3 = Color3.fromRGB(255, 255, 255)
TituloFiltro.BackgroundTransparency = 0.5
TituloFiltro.BorderSizePixel = 0
TituloFiltro.Text = Traducao.Filter
TituloFiltro.TextSize = 12
TituloFiltro.Parent = FiltroFrame
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 2)
Linha.Position = UDim2.new(0, 0, 0, 30)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = FiltroFrame
ScrollFiltro = Instance.new("ScrollingFrame")
ScrollFiltro.Size = UDim2.new(1, -1, 1, -10)
ScrollFiltro.Position = UDim2.new(0, 0, 0, 34)
ScrollFiltro.BackgroundTransparency = 1
ScrollFiltro.BorderSizePixel = 0
ScrollFiltro.ScrollBarThickness = 1
ScrollFiltro.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollFiltro.ScrollBarImageTransparency = 0.5
ScrollFiltro.CanvasSize = UDim2.new(0, 0, 0, 210)
ScrollFiltro.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollFiltro.ClipsDescendants = true
ScrollFiltro.Parent = FiltroFrame
Relevancia = Instance.new("ImageButton")
Relevancia.Size = UDim2.new(0, 221, 0, 35)
Relevancia.Position = UDim2.new(0, 7, 0, 5)
Relevancia.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Relevancia.BorderSizePixel = 0
Relevancia.AutoButtonColor = false
Relevancia.Parent = ScrollFiltro
DataUpload = Instance.new("ImageButton")
DataUpload.Size = UDim2.new(0, 221, 0, 35)
DataUpload.Position = UDim2.new(0, 7, 0, 50)
DataUpload.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
DataUpload.BackgroundTransparency = 0
DataUpload.BorderSizePixel = 0
DataUpload.AutoButtonColor = false
DataUpload.Active = true
DataUpload.Parent = ScrollFiltro
Duracao = Instance.new("ImageButton")
Duracao.Size = UDim2.new(0, 221, 0, 35)
Duracao.Position = UDim2.new(0, 7, 0, 95)
Duracao.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Duracao.BorderSizePixel = 0
Duracao.AutoButtonColor = false
Duracao.Parent = ScrollFiltro
IconeRelevancia = Instance.new("ImageLabel")
IconeRelevancia.Size = UDim2.new(0, 35, 0, 35)
IconeRelevancia.Position = UDim2.new(0, 0, 0, 0)
IconeRelevancia.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconeRelevancia.BackgroundTransparency = 0
IconeRelevancia.Image = "rbxassetid://86663364934636"
IconeRelevancia.Parent = Relevancia
IconeDataUpload = Instance.new("ImageLabel")
IconeDataUpload.Size = UDim2.new(0, 35, 0, 35)
IconeDataUpload.Position = UDim2.new(0, 0, 0, 0)
IconeDataUpload.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconeDataUpload.BackgroundTransparency = 0
IconeDataUpload.Image = "rbxassetid://102239634857456"
IconeDataUpload.ImageTransparency = 0
IconeDataUpload.Parent = DataUpload
IconeDuracao = Instance.new("ImageLabel")
IconeDuracao.Size = UDim2.new(0, 35, 0, 35)
IconeDuracao.Position = UDim2.new(0, 0, 0, 0)
IconeDuracao.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconeDuracao.BackgroundTransparency = 0
IconeDuracao.Image = "rbxassetid://124803568759863"
IconeDuracao.Parent = Duracao
RelevanciaTexto = Instance.new("TextLabel")
RelevanciaTexto.Size = UDim2.new(0, 178, 1, 0)
RelevanciaTexto.Position = UDim2.new(0, 39, 0, 0)
RelevanciaTexto.BackgroundTransparency = 1
RelevanciaTexto.Text = Traducao.Order .. "\n" .. Traducao.Relevance
RelevanciaTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
RelevanciaTexto.Font = Enum.Font.SourceSansBold
RelevanciaTexto.TextScaled = true
RelevanciaTexto.Parent = Relevancia
DataUploadTexto = Instance.new("TextLabel")
DataUploadTexto.Size = UDim2.new(0, 178, 1, 0)
DataUploadTexto.Position = UDim2.new(0, 39, 0, 0)
DataUploadTexto.BackgroundTransparency = 1
DataUploadTexto.Text = Traducao.UploaDate .. "\n" .. Traducao.Any
DataUploadTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
DataUploadTexto.Font = Enum.Font.SourceSansBold
DataUploadTexto.TextScaled = true
DataUploadTexto.Parent = DataUpload
DuracaoTexto = Instance.new("TextLabel")
DuracaoTexto.Size = UDim2.new(0, 178, 1, 0)
DuracaoTexto.Position = UDim2.new(0, 39, 0, 0)
DuracaoTexto.BackgroundTransparency = 1
DuracaoTexto.Text = Traducao.Duration .. "\n" .. Traducao.Any
DuracaoTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
DuracaoTexto.Font = Enum.Font.SourceSansBold
DuracaoTexto.TextScaled = true
DuracaoTexto.Parent = Duracao
AplicarFiltro = Instance.new("ImageButton")
AplicarFiltro.Size = UDim2.new(0, 100, 0, 35)
AplicarFiltro.Position = UDim2.new(0, 7, 0, 145)
AplicarFiltro.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
AplicarFiltro.BackgroundTransparency = 0.9
AplicarFiltro.BorderSizePixel = 0
AplicarFiltro.AutoButtonColor = false
AplicarFiltro.Parent = ScrollFiltro
RemoverFiltro = Instance.new("ImageButton")
RemoverFiltro.Size = UDim2.new(0, 100, 0, 35)
RemoverFiltro.Position = UDim2.new(0, 128, 0, 145)
RemoverFiltro.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
RemoverFiltro.BackgroundTransparency = 0.9
RemoverFiltro.BorderSizePixel = 0
RemoverFiltro.AutoButtonColor = false
RemoverFiltro.Parent = ScrollFiltro
NomeAplicarFiltro = Instance.new("TextLabel")
NomeAplicarFiltro.Size = UDim2.new(1, -8, 1, -8)
NomeAplicarFiltro.Position = UDim2.new(0, 4, 0, 4)
NomeAplicarFiltro.BackgroundTransparency = 1
NomeAplicarFiltro.Text = Traducao.AplicarF
NomeAplicarFiltro.TextColor3 = Color3.fromRGB(20, 20, 20)
NomeAplicarFiltro.Font = Enum.Font.SourceSansBold
NomeAplicarFiltro.TextScaled = true
NomeAplicarFiltro.Parent = AplicarFiltro
NomeRemoverFiltro = Instance.new("TextLabel")
NomeRemoverFiltro.Size = UDim2.new(1, -8, 1, -8)
NomeRemoverFiltro.Position = UDim2.new(0, 4, 0, 4)
NomeRemoverFiltro.BackgroundTransparency = 1
NomeRemoverFiltro.Text = Traducao.RemoverF
NomeRemoverFiltro.TextColor3 = Color3.fromRGB(20, 20, 20)
NomeRemoverFiltro.Font = Enum.Font.SourceSansBold
NomeRemoverFiltro.TextScaled = true
NomeRemoverFiltro.Parent = RemoverFiltro
Formato = Instance.new("Frame")
Formato.Size = UDim2.new(1, 0, 1, 0)
Formato.Position = UDim2.new(0, 0, 0, 0)
Formato.BackgroundTransparency = 1
Formato.BorderSizePixel = 0
Formato.Visible = false
Formato.Parent = Resultados
TituloFormato = Instance.new("TextLabel")
TituloFormato.Size = UDim2.new(0, 227, 0, 24)
TituloFormato.Position = UDim2.new(0, 4, 0, 2)
TituloFormato.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TituloFormato.TextColor3 = Color3.fromRGB(255, 255, 255)
TituloFormato.BackgroundTransparency = 0.5
TituloFormato.BorderSizePixel = 0
TituloFormato.Text = Traducao.EscolhaFor
TituloFormato.TextSize = 12
TituloFormato.Parent = Formato
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 2)
Linha.Position = UDim2.new(0, 0, 0, 30)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = Formato
Thumbfor = Instance.new("ImageLabel")
Thumbfor.Size = UDim2.new(0, 85, 0, 50)
Thumbfor.Position = UDim2.new(0, 7, 0, 39)
Thumbfor.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Thumbfor.Image = "rbxassetid://0"
Thumbfor.ImageRectOffset = Vector2.new(0, 0)
Thumbfor.ImageRectSize = Vector2.new(0, 0)
Thumbfor.Parent = Formato
Titulofor = Instance.new("Frame")
Titulofor.Size = UDim2.new(0, 127, 0, 50)
Titulofor.Position = UDim2.new(0, 101, 0, 39)
Titulofor.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Titulofor.Parent = Formato
TextoTituloFor = Instance.new("TextLabel")
TextoTituloFor.Size = UDim2.new(1, -10, 1, -10)
TextoTituloFor.Position = UDim2.new(0, 5, 0, 5)
TextoTituloFor.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
TextoTituloFor.BackgroundTransparency = 1
TextoTituloFor.BorderSizePixel = 0
TextoTituloFor.RichText = true
TextoTituloFor.Text = ""
TextoTituloFor.TextScaled = true
TextoTituloFor.Parent = Titulofor
BotaoMp3 = Instance.new("ImageButton")
BotaoMp3.Size = UDim2.new(0, 60, 0, 30)
BotaoMp3.Position = UDim2.new(0, 7, 0, 112)
BotaoMp3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
BotaoMp3.BackgroundTransparency = 0
BotaoMp3.AutoButtonColor = true
BotaoMp3.Parent = Formato
BotaoMp4 = Instance.new("ImageButton")
BotaoMp4.Size = UDim2.new(0, 60, 0, 30)
BotaoMp4.Position = UDim2.new(0, 88, 0, 112)
BotaoMp4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
BotaoMp4.BackgroundTransparency = 0.9
BotaoMp4.AutoButtonColor = false
BotaoMp4.Parent = Formato
BotaoCancelar = Instance.new("ImageButton")
BotaoCancelar.Size = UDim2.new(0, 60, 0, 30)
BotaoCancelar.Position = UDim2.new(0, 168, 0, 112)
BotaoCancelar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
BotaoCancelar.Parent = Formato
NomeMp3 = Instance.new("TextLabel")
NomeMp3.Size = UDim2.new(1, -8, 1, -8)
NomeMp3.Position = UDim2.new(0, 4, 0, 4)
NomeMp3.BackgroundTransparency = 1
NomeMp3.Text = Traducao.Musica
NomeMp3.TextColor3 = Color3.fromRGB(0, 191, 255)
NomeMp3.Font = Enum.Font.SourceSansBold
NomeMp3.TextScaled = true
NomeMp3.Parent = BotaoMp3
NomeMp4 = Instance.new("TextLabel")
NomeMp4.Size = UDim2.new(1, -8, 1, -8)
NomeMp4.Position = UDim2.new(0, 4, 0, 4)
NomeMp4.BackgroundTransparency = 1
NomeMp4.Text = "Video"
NomeMp4.TextColor3 = Color3.fromRGB(144, 238, 144)
NomeMp4.Font = Enum.Font.SourceSansBold
NomeMp4.TextScaled = true
NomeMp4.Parent = BotaoMp4
NomeCancel = Instance.new("TextLabel")
NomeCancel.Size = UDim2.new(1, -8, 1, -8)
NomeCancel.Position = UDim2.new(0, 4, 0, 4)
NomeCancel.BackgroundTransparency = 1
NomeCancel.Text = Traducao.Cancelar
NomeCancel.TextColor3 = Color3.fromRGB(178, 55, 34)
NomeCancel.Font = Enum.Font.SourceSansBold
NomeCancel.TextScaled = true
NomeCancel.Parent = BotaoCancelar
Erro = Instance.new("ImageLabel")
Erro.Size = UDim2.new(0, 80, 0, 80)
Erro.AnchorPoint = Vector2.new(0.5, 0.5)
Erro.Position = UDim2.new(0.5, -3, 0.5, -20)
Erro.BackgroundTransparency = 1
Erro.Image = "rbxassetid://80694922314021"
Erro.Visible = false
Erro.Parent = Resultados
Baixando = Instance.new("ImageLabel")
Baixando.Size = UDim2.new(0, 80, 0, 80)
Baixando.AnchorPoint = Vector2.new(0.5, 0.5)
Baixando.Position = UDim2.new(0.5, -3, 0.5, -20)
Baixando.BackgroundTransparency = 1
Baixando.Image = "rbxassetid://76931060119037"
Baixando.Visible = false
Baixando.Parent = Resultados
Concluido = Instance.new("ImageLabel")
Concluido.Size = UDim2.new(0, 77, 0, 77)
Concluido.AnchorPoint = Vector2.new(0.5, 0.5)
Concluido.Position = UDim2.new(0.5, -3, 0.5, -20)
Concluido.BackgroundTransparency = 1
Concluido.Image = "rbxassetid://135264044346021"
Concluido.Visible = false
Concluido.Parent = Resultados
Tutorial = Instance.new("ImageButton")
Tutorial.Size = UDim2.new(0, 25, 0, 25)
Tutorial.Position = UDim2.new(0, 7, 0, 5)
Tutorial.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Tutorial.BorderSizePixel = 0
Tutorial.Visible = false
Tutorial.Parent = Resultados
TutoTexto = Instance.new("TextLabel")
TutoTexto.Size = UDim2.new(1, 0, 1, 0)
TutoTexto.Position = UDim2.new(0, 0, 0, 0)
TutoTexto.BackgroundTransparency = 1
TutoTexto.Text = "?"
TutoTexto.TextColor3 = Color3.fromRGB(188, 11, 35)
TutoTexto.Font = Enum.Font.SourceSansBold
TutoTexto.TextScaled = true
TutoTexto.Parent = Tutorial
Novamente = Instance.new("ImageButton")
Novamente.Size = UDim2.new(0, 25, 0, 25)
Novamente.Position = UDim2.new(0, 203, 0, 5)
Novamente.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Novamente.BorderSizePixel = 0
Novamente.Visible = false
Novamente.Parent = Resultados
FotoNova = Instance.new("ImageLabel")
FotoNova.Size = UDim2.new(0, 18, 0, 18)
FotoNova.Position = UDim2.new(0, 3, 0, 3)
FotoNova.BackgroundTransparency = 1
FotoNova.ImageTransparency = 0
FotoNova.Image = "rbxassetid://95528695645064"
FotoNova.Parent = Novamente
ScrollDownload = Instance.new("ScrollingFrame")
ScrollDownload.Size = UDim2.new(1, -1, 1, 0)
ScrollDownload.Position = UDim2.new(0, 0, 0, 0)
ScrollDownload.BackgroundTransparency = 1
ScrollDownload.BorderSizePixel = 0
ScrollDownload.ScrollBarThickness = 1
ScrollDownload.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollDownload.ScrollBarImageTransparency = 0.5
ScrollDownload.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollDownload.CanvasPosition = Vector2.new(0, 0)
ScrollDownload.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollDownload.ClipsDescendants = true
ScrollDownload.Visible = false
ScrollDownload.Parent = Resultados
TituloGC = Instance.new("Frame")
TituloGC.Size = UDim2.new(0, 235, 0, 43)
TituloGC.Position = UDim2.new(0, 6, 0, 6)
TituloGC.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TituloGC.BorderSizePixel = 0
TituloGC.Parent = Tela5
NomeGC = Instance.new("TextLabel")
NomeGC.Size = UDim2.new(1, 0, 1, 0)
NomeGC.Position = UDim2.new(0, 0, 0, 0)
NomeGC.BackgroundTransparency = 1
NomeGC.Text = "Global Chat"
NomeGC.TextColor3 = Color3.fromRGB(255, 0, 0)
NomeGC.Font = Enum.Font.SourceSansBold
NomeGC.TextScaled = true
NomeGC.Parent = TituloGC
GCFrame = Instance.new("Frame")
GCFrame.Size = UDim2.new(0, 235, 0, 187)
GCFrame.Position = UDim2.new(0, 6, 0, 58)
GCFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
GCFrame.BorderSizePixel = 0
GCFrame.Visible = false
GCFrame.Parent = Tela5
GCLogin = Instance.new("Frame")
GCLogin.Size = UDim2.new(0, 235, 0, 187)
GCLogin.Position = UDim2.new(0, 6, 0, 58)
GCLogin.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
GCLogin.BorderSizePixel = 0
GCLogin.Visible = true
GCLogin.Parent = Tela5
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 2)
Linha.Position = UDim2.new(0, 0, 1, -44)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = GCLogin
SobreVerifyFrame = Instance.new("TextLabel")
SobreVerifyFrame.Size = UDim2.new(0, 225, 0, 133)
SobreVerifyFrame.Position = UDim2.new(0, 5, 0, 5)
SobreVerifyFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
SobreVerifyFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
SobreVerifyFrame.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.HeyPlayer .. "</font>\n<font color=\"rgb(200,200,200)\">" .. Traducao.SobreVerificar .. "</font>"
SobreVerifyFrame.RichText = true
SobreVerifyFrame.Font = Enum.Font.GothamBold
SobreVerifyFrame.TextScaled = true
SobreVerifyFrame.BackgroundTransparency = 0.7
SobreVerifyFrame.Parent = GCLogin
SobreVerifyPad = Instance.new("UIPadding")
SobreVerifyPad.PaddingLeft = UDim.new(0, 3)
SobreVerifyPad.PaddingTop = UDim.new(0, 3)
SobreVerifyPad.PaddingRight = UDim.new(0, 3)
SobreVerifyPad.PaddingBottom = UDim.new(0, 3)
SobreVerifyPad.Parent = SobreVerifyFrame
GCVerifyButton = Instance.new("TextButton")
GCVerifyButton.Size = UDim2.new(0, 223, 0, 32)
GCVerifyButton.Position = UDim2.new(0, 6, 0, 150)
GCVerifyButton.BackgroundColor3 = Color3.fromRGB(185, 35, 35)
GCVerifyButton.BorderSizePixel = 0
GCVerifyButton.Text = Traducao.Verificar
GCVerifyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
GCVerifyButton.TextSize = 13
GCVerifyButton.Font = Enum.Font.GothamBold
GCVerifyButton.Active = true
GCVerifyButton.Parent = GCLogin
Regras = Instance.new("TextButton")
Regras.Size = UDim2.new(0, 19, 0, 19)
Regras.Position = UDim2.new(0, 5, 0, 3)
Regras.Text = "R"
Regras.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Regras.TextColor3 = Color3.fromRGB(255, 255, 255)
Regras.BackgroundTransparency = 0.5
Regras.Parent = GCFrame
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 2)
Linha.Position = UDim2.new(0, 0, 0, 25)
Linha.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha.BorderSizePixel = 0
Linha.Parent = GCFrame
AvisoGC = Instance.new("TextLabel")
AvisoGC.Size = UDim2.new(0, 177, 0, 19)
AvisoGC.Position = UDim2.new(0, 29, 0, 3)
AvisoGC.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
AvisoGC.BackgroundTransparency = 0.5
AvisoGC.Text = Traducao.Respeito
AvisoGC.TextColor3 = Color3.fromRGB(255, 255, 255)
AvisoGC.Font = Enum.Font.SourceSansBold
AvisoGC.TextScaled = true
AvisoGC.Visible = true
AvisoGC.Parent = GCFrame
padding = Instance.new("UIPadding")
padding.PaddingLeft = UDim.new(0, 3)
padding.PaddingRight = UDim.new(0, 3)
padding.PaddingTop = UDim.new(0, 3)
padding.PaddingBottom = UDim.new(0, 3)
padding.Parent = AvisoGC
NotificarGC = Instance.new("ImageButton")
NotificarGC.Size = UDim2.new(0, 19, 0, 19)
NotificarGC.Position = UDim2.new(0, 211, 0, 3)
NotificarGC.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
NotificarGC.BackgroundTransparency = 0.5
NotificarGC.Parent = GCFrame
Sino = Instance.new("ImageLabel")
Sino.Size = UDim2.new(0, 17, 0, 16)
Sino.Position = UDim2.new(0, 1, 0, 1)
Sino.Image = "rbxassetid://115374069603142"
Sino.BackgroundTransparency = 1
Sino.Parent = NotificarGC
EsperandoIMG = Instance.new("ImageLabel")
EsperandoIMG.Size = UDim2.new(0, 90, 0, 90)
EsperandoIMG.AnchorPoint = Vector2.new(0.5, 0.5)
EsperandoIMG.Position = UDim2.new(0.5, -3, 0.5, -5)
EsperandoIMG.BackgroundTransparency = 1
EsperandoIMG.Image = "rbxassetid://18836713445"
EsperandoIMG.Visible = true
EsperandoIMG.Parent = GCFrame
BaseFinalGC = Instance.new("Frame")
BaseFinalGC.Size = UDim2.new(0, 40, 0, 40)
BaseFinalGC.AnchorPoint = Vector2.new(0.5, 0.5)
BaseFinalGC.Position = UDim2.new(0.5, 0, 0.5, 26)
BaseFinalGC.BorderSizePixel = 0
BaseFinalGC.BackgroundTransparency = 1
BaseFinalGC.ZIndex = 2
BaseFinalGC.ClipsDescendants = true
BaseFinalGC.Parent = GCFrame
FinalGC = Instance.new("ImageButton")
FinalGC.Size = UDim2.new(0, 32, 0, 32)
FinalGC.Position = UDim2.new(0, 4, 1, 4)
FinalGC.ZIndex = 2
FinalGC.Image = "rbxassetid://128357204583758"
FinalGC.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
FinalGC.Parent = BaseFinalGC
ScrollGC = Instance.new("ScrollingFrame")
ScrollGC.Size = UDim2.new(1, -2, 1, -73)
ScrollGC.Position = UDim2.new(0, 1, 0, 28)
ScrollGC.BackgroundTransparency = 1
ScrollGC.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollGC.ScrollBarImageTransparency = 0.5
ScrollGC.BorderSizePixel = 0
ScrollGC.ScrollBarThickness = 1
ScrollGC.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollGC.CanvasPosition = Vector2.new(0, 0)
ScrollGC.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollGC.ClipsDescendants = true
ScrollGC.Visible = false
ScrollGC.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollGC.Parent = GCFrame
paddinggc = Instance.new("UIPadding")
paddinggc.PaddingLeft = UDim.new(0, 5)
paddinggc.PaddingRight = UDim.new(0, 5)
paddinggc.PaddingTop = UDim.new(0, 5)
paddinggc.PaddingBottom = UDim.new(0, 5)
paddinggc.Parent = ScrollGC
layoutgc = Instance.new("UIListLayout")
layoutgc.Parent = ScrollGC
layoutgc.SortOrder = Enum.SortOrder.LayoutOrder
layoutgc.Padding = UDim.new(0, 9)
Linha2 = Instance.new("Frame")
Linha2.Size = UDim2.new(1, 0, 0, 2)
Linha2.Position = UDim2.new(0, 0, 0, 143)
Linha2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Linha2.BorderSizePixel = 0
Linha2.Parent = GCFrame
MsgFrame = Instance.new("Frame")
MsgFrame.Size = UDim2.new(0, 223, 0, 32)
MsgFrame.Position = UDim2.new(0, 6, 0, 150)
MsgFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MsgFrame.BorderSizePixel = 0
MsgFrame.Parent = GCFrame
Traduzir = Instance.new("ImageButton")
Traduzir.Size = UDim2.new(0, 24, 0, 24)
Traduzir.Position = UDim2.new(0, 4, 0, 4)
Traduzir.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Traduzir.Visible = true
Traduzir.Parent = MsgFrame
FotoTradu = Instance.new("ImageLabel")
FotoTradu.Size = UDim2.new(0, 18, 0, 18)
FotoTradu.Position = UDim2.new(0, 3, 0, 3)
FotoTradu.BackgroundTransparency = 1
FotoTradu.ImageTransparency = 0
FotoTradu.Image = "rbxassetid://84867288877251"
FotoTradu.Parent = Traduzir
LinhaTraducao = Instance.new("Frame")
LinhaTraducao.Size = UDim2.new(0, 1, 1, 0)
LinhaTraducao.Position = UDim2.new(0, 32, 0, 0)
LinhaTraducao.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
LinhaTraducao.BorderSizePixel = 0
LinhaTraducao.Visible = true
LinhaTraducao.Parent = MsgFrame
GCBox = Instance.new("TextBox")
GCBox.Size = UDim2.new(0, 151, 0, 28)
GCBox.Position = UDim2.new(0, 36, 0, 2)
GCBox.Text = ""
GCBox.ClearTextOnFocus = false
GCBox.PlaceholderText = Traducao.EnvieGc
GCBox.TextScaled = true
GCBox.TextColor3 = Color3.fromRGB(255, 255, 255)
GCBox.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
GCBox.BackgroundTransparency = 1
GCBox.Visible = true
GCBox.Parent = MsgFrame
SendGC = Instance.new("ImageButton")
SendGC.Size = UDim2.new(0, 32, 0, 32)
SendGC.Position = UDim2.new(0, 191, 0, 0)
SendGC.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
SendGC.Visible = true
SendGC.Parent = MsgFrame
Aviao = Instance.new("ImageLabel")
Aviao.Size = UDim2.new(0, 24, 0, 24)
Aviao.Position = UDim2.new(0, 4, 0, 4)
Aviao.BackgroundTransparency = 1
Aviao.ImageTransparency = 0
Aviao.Image = "rbxassetid://111380412941011"
Aviao.Parent = SendGC
TituloPremium = Instance.new("Frame")
TituloPremium.Size = UDim2.new(0, 235, 0, 43)
TituloPremium.Position = UDim2.new(0, 6, 0, 6)
TituloPremium.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TituloPremium.BorderSizePixel = 0
TituloPremium.Parent = Tela6
NomePremium = Instance.new("TextLabel")
NomePremium.Size = UDim2.new(1, 0, 1, 0)
NomePremium.Position = UDim2.new(0, 0, 0, 0)
NomePremium.BackgroundTransparency = 1
NomePremium.Text = "Premium"
NomePremium.TextColor3 = Color3.fromRGB(255, 255, 0)
NomePremium.Font = Enum.Font.SourceSansBold
NomePremium.TextScaled = true
NomePremium.Parent = TituloPremium
Privilegios = Instance.new("Frame")
Privilegios.Size = UDim2.new(0, 235, 0, 100)
Privilegios.Position = UDim2.new(0, 6, 0, 58)
Privilegios.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Privilegios.BorderSizePixel = 0
Privilegios.Parent = Tela6
BaseSF = Instance.new("Frame")
BaseSF.Size = UDim2.new(1, 0, 1, -4)
BaseSF.Position = UDim2.new(0, 0, 0, 2)
BaseSF.BackgroundTransparency = 1
BaseSF.BorderSizePixel = 0
BaseSF.ClipsDescendants = true
BaseSF.Visible = true
BaseSF.Parent = Privilegios
ScrollPremium = Instance.new("ScrollingFrame")
ScrollPremium.Size = UDim2.new(1, -2, 1, 0)
ScrollPremium.Position = UDim2.new(0, 0, 0, 0)
ScrollPremium.BackgroundTransparency = 1
ScrollPremium.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
ScrollPremium.ScrollBarImageTransparency = 0.5
ScrollPremium.BorderSizePixel = 0
ScrollPremium.ScrollBarThickness = 1
ScrollPremium.CanvasSize = UDim2.new(0, 0, 0, 270)
ScrollPremium.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollPremium.ClipsDescendants = false
ScrollPremium.Parent = BaseSF
Priv1 = Instance.new("ImageButton")
Priv1.Size = UDim2.new(0, 221, 0, 35)
Priv1.Position = UDim2.new(0, 7, 0, 5)
Priv1.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
Priv1.AutoButtonColor = false
Priv1.Parent = ScrollPremium
Priv2 = Instance.new("ImageButton")
Priv2.Size = UDim2.new(0, 221, 0, 35)
Priv2.Position = UDim2.new(0, 7, 0, 50)
Priv2.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
Priv2.AutoButtonColor = false
Priv2.Parent = ScrollPremium
Priv3 = Instance.new("ImageButton")
Priv3.Size = UDim2.new(0, 221, 0, 35)
Priv3.Position = UDim2.new(0, 7, 0, 95)
Priv3.BackgroundColor3 = Color3.fromRGB(72, 61, 139)
Priv3.AutoButtonColor = false
Priv3.Parent = ScrollPremium
Priv4 = Instance.new("ImageButton")
Priv4.Size = UDim2.new(0, 221, 0, 35)
Priv4.Position = UDim2.new(0, 7, 0, 140)
Priv4.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
Priv4.AutoButtonColor = false
Priv4.Parent = ScrollPremium
Priv5 = Instance.new("ImageButton")
Priv5.Size = UDim2.new(0, 221, 0, 35)
Priv5.Position = UDim2.new(0, 7, 0, 185)
Priv5.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
Priv5.AutoButtonColor = false
Priv5.Parent = ScrollPremium
Priv6 = Instance.new("ImageButton")
Priv6.Size = UDim2.new(0, 221, 0, 35)
Priv6.Position = UDim2.new(0, 7, 0, 230)
Priv6.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
Priv6.AutoButtonColor = false
Priv6.Parent = ScrollPremium
IconePriv1 = Instance.new("ImageLabel")
IconePriv1.Size = UDim2.new(0, 35, 0, 35)
IconePriv1.Position = UDim2.new(0, 0, 0, 0)
IconePriv1.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconePriv1.Image = "rbxassetid://140605327166526"
IconePriv1.Parent = Priv1
IconePriv2 = Instance.new("ImageLabel")
IconePriv2.Size = UDim2.new(0, 35, 0, 35)
IconePriv2.Position = UDim2.new(0, 0, 0, 0)
IconePriv2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconePriv2.Image = "rbxassetid://128999640209878"
IconePriv2.Parent = Priv2
IconePriv3 = Instance.new("ImageLabel")
IconePriv3.Size = UDim2.new(0, 35, 0, 35)
IconePriv3.Position = UDim2.new(0, 0, 0, 0)
IconePriv3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconePriv3.Image = "rbxassetid://126724539196702"
IconePriv3.Parent = Priv3
IconePriv4 = Instance.new("ImageLabel")
IconePriv4.Size = UDim2.new(0, 35, 0, 35)
IconePriv4.Position = UDim2.new(0, 0, 0, 0)
IconePriv4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconePriv4.Image = "rbxassetid://77651842919295"
IconePriv4.Parent = Priv4
IconePriv5 = Instance.new("ImageLabel")
IconePriv5.Size = UDim2.new(0, 35, 0, 35)
IconePriv5.Position = UDim2.new(0, 0, 0, 0)
IconePriv5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconePriv5.Image = "rbxassetid://128513651744110"
IconePriv5.Parent = Priv5
IconePriv6 = Instance.new("ImageLabel")
IconePriv6.Size = UDim2.new(0, 35, 0, 35)
IconePriv6.Position = UDim2.new(0, 0, 0, 0)
IconePriv6.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconePriv6.Image = "rbxassetid://135757623745817"
IconePriv6.Parent = Priv6
TextoPriv1 = Instance.new("TextLabel")
TextoPriv1.Size = UDim2.new(0, 160, 1, 0)
TextoPriv1.Position = UDim2.new(0, 45, 0, 0)
TextoPriv1.BackgroundTransparency = 1
TextoPriv1.Text = Traducao.Priv1
TextoPriv1.TextColor3 = Color3.fromRGB(144, 238, 144)
TextoPriv1.Font = Enum.Font.SourceSansBold
TextoPriv1.TextScaled = true
TextoPriv1.Parent = Priv1
TextoPriv2 = Instance.new("TextLabel")
TextoPriv2.Size = UDim2.new(0, 160, 1, 0)
TextoPriv2.Position = UDim2.new(0, 45, 0, 0)
TextoPriv2.BackgroundTransparency = 1
TextoPriv2.Text = Traducao.Priv2
TextoPriv2.TextColor3 = Color3.fromRGB(173, 216, 230)
TextoPriv2.Font = Enum.Font.SourceSansBold
TextoPriv2.TextScaled = true
TextoPriv2.Parent = Priv2
TextoPriv3 = Instance.new("TextLabel")
TextoPriv3.Size = UDim2.new(0, 160, 1, 0)
TextoPriv3.Position = UDim2.new(0, 45, 0, 0)
TextoPriv3.BackgroundTransparency = 1
TextoPriv3.Text = "MiniPlayer"
TextoPriv3.TextColor3 = Color3.fromRGB(186, 85, 211)
TextoPriv3.Font = Enum.Font.SourceSansBold
TextoPriv3.TextScaled = true
TextoPriv3.Parent = Priv3
TextoPriv4 = Instance.new("TextLabel")
TextoPriv4.Size = UDim2.new(0, 160, 1, 0)
TextoPriv4.Position = UDim2.new(0, 45, 0, 0)
TextoPriv4.BackgroundTransparency = 1
TextoPriv4.Text = "Roblox Audio"
TextoPriv4.TextColor3 = Color3.fromRGB(255, 99, 71)
TextoPriv4.Font = Enum.Font.SourceSansBold
TextoPriv4.TextScaled = true
TextoPriv4.Parent = Priv4
TextoPriv5 = Instance.new("TextLabel")
TextoPriv5.Size = UDim2.new(0, 160, 1, 0)
TextoPriv5.Position = UDim2.new(0, 45, 0, 0)
TextoPriv5.BackgroundTransparency = 1
TextoPriv5.Text = "Report"
TextoPriv5.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoPriv5.Font = Enum.Font.SourceSansBold
TextoPriv5.TextScaled = true
TextoPriv5.Parent = Priv5
TextoPriv6 = Instance.new("TextLabel")
TextoPriv6.Size = UDim2.new(0, 160, 1, 0)
TextoPriv6.Position = UDim2.new(0, 45, 0, 0)
TextoPriv6.BackgroundTransparency = 1
TextoPriv6.Text = "Premium UI"
TextoPriv6.TextColor3 = Color3.fromRGB(139, 69, 19)
TextoPriv6.Font = Enum.Font.SourceSansBold
TextoPriv6.TextScaled = true
TextoPriv6.Parent = Priv6
PremiumOnFrame = Instance.new("Frame")
PremiumOnFrame.Size = UDim2.new(0, 235, 0, 78)
PremiumOnFrame.Position = UDim2.new(0, 6, 0, 167)
PremiumOnFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
PremiumOnFrame.BorderSizePixel = 0
PremiumOnFrame.Visible = false
PremiumOnFrame.Parent = Tela6
IconeKeyOk = Instance.new("ImageLabel")
IconeKeyOk.Size = UDim2.new(0, 40, 0, 40)
IconeKeyOk.AnchorPoint = Vector2.new(0.5, 0)
IconeKeyOk.Position = UDim2.new(0.5, 0, 0, 2)
IconeKeyOk.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconeKeyOk.BackgroundTransparency = 1
IconeKeyOk.Image = "rbxassetid://132948829118667"
IconeKeyOk.Parent = PremiumOnFrame
PremiumOkTexto = Instance.new("TextLabel")
PremiumOkTexto.Size = UDim2.new(0, 225, 0, 30)
PremiumOkTexto.Position = UDim2.new(0, 5, 0, 44)
PremiumOkTexto.RichText = true
PremiumOkTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.VocePremium .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.VocePremiumTexto .. "</font>"
PremiumOkTexto.TextScaled = true
PremiumOkTexto.Font = Enum.Font.SourceSansBold
PremiumOkTexto.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
PremiumOkTexto.BackgroundTransparency = 0.5
PremiumOkTexto.BorderSizePixel = 0
PremiumOkTexto.Parent = PremiumOnFrame
KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 235, 0, 43)
KeyFrame.Position = UDim2.new(0, 6, 0, 167)
KeyFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
KeyFrame.BorderSizePixel = 0
KeyFrame.Visible = true
KeyFrame.Parent = Tela6
SendKey = Instance.new("ImageButton")
SendKey.Size = UDim2.new(0, 43, 0, 43)
SendKey.Position = UDim2.new(0, 0, 0, 0)
SendKey.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
SendKey.Parent = KeyFrame
IconeKey = Instance.new("ImageLabel")
IconeKey.Size = UDim2.new(0, 30, 0, 30)
IconeKey.Position = UDim2.new(0, 6, 0, 6)
IconeKey.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
IconeKey.BackgroundTransparency = 1
IconeKey.Image = "rbxassetid://108124574887969"
IconeKey.Parent = SendKey
KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0, 186, 0, 41)
KeyBox.Position = UDim2.new(0, 47, 0, 1)
KeyBox.Text = ""
KeyBox.ClearTextOnFocus = false
KeyBox.PlaceholderText = Traducao.Key
KeyBox.TextScaled = true
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.BackgroundTransparency = 1
KeyBox.Active = true
KeyBox.Parent = KeyFrame
GetKey = Instance.new("ImageButton")
GetKey.Size = UDim2.new(0, 235, 0, 26)
GetKey.Position = UDim2.new(0, 6, 0, 219)
GetKey.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
GetKey.Visible = true
GetKey.Parent = Tela6
SetaES = Instance.new("ImageButton")
SetaES.Size = UDim2.new(0, 26, 0, 26)
SetaES.Position = UDim2.new(0, 0, 0, 0)
SetaES.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
SetaES.Parent = GetKey
SetaDI = Instance.new("ImageButton")
SetaDI.Size = UDim2.new(0, 26, 0, 26)
SetaDI.Position = UDim2.new(0, 209, 0, 0)
SetaDI.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
SetaDI.Parent = GetKey
Esquerda = Instance.new("TextLabel")
Esquerda.Size = UDim2.new(0, 20, 0, 20)
Esquerda.Position = UDim2.new(0, 3, 0, 2)
Esquerda.BackgroundTransparency = 1
Esquerda.Text = "<"
Esquerda.TextColor3 = Color3.fromRGB(0, 0, 0)
Esquerda.Font = Enum.Font.SourceSansBold
Esquerda.TextSize = 25
Esquerda.Parent = SetaES
Direita = Instance.new("TextLabel")
Direita.Size = UDim2.new(0, 20, 0, 20)
Direita.Position = UDim2.new(0, 3, 0, 2)
Direita.BackgroundTransparency = 1
Direita.Text = ">"
Direita.TextColor3 = Color3.fromRGB(0, 0, 0)
Direita.Font = Enum.Font.SourceSansBold
Direita.TextSize = 25
Direita.Parent = SetaDI
GetKeyTexto = Instance.new("TextLabel")
GetKeyTexto.Size = UDim2.new(0, 165, 1, 0)
GetKeyTexto.Position = UDim2.new(0, 35, 0, 0)
GetKeyTexto.BackgroundTransparency = 1
GetKeyTexto.Text = Traducao.Link
GetKeyTexto.TextColor3 = Color3.fromRGB(70, 130, 180)
GetKeyTexto.Font = Enum.Font.SourceSansBold
GetKeyTexto.TextScaled = true
GetKeyTexto.Parent = GetKey
ReportFrame = Instance.new("Frame")
ReportFrame.AnchorPoint = Vector2.new(0.5, 0.5)
ReportFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
ReportFrame.Size = UDim2.new(0, 300, 0, 250)
ReportFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ReportFrame.BorderSizePixel = 0
ReportFrame.Visible = false
ReportFrame.Parent = ScreenGui
TituloReportFrame = Instance.new("Frame")
TituloReportFrame.Size = UDim2.new(0, 286, 0, 30)
TituloReportFrame.Position = UDim2.new(0, 7, 0, 6)
TituloReportFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TituloReportFrame.Parent = ReportFrame
TextoTituloReportFrame = Instance.new("TextLabel")
TextoTituloReportFrame.Size = UDim2.new(1, 0, 1, -4)
TextoTituloReportFrame.Position = UDim2.new(0, 0, 0, 2)
TextoTituloReportFrame.BackgroundTransparency = 1
TextoTituloReportFrame.Text = "Report"
TextoTituloReportFrame.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoTituloReportFrame.TextScaled = true
TextoTituloReportFrame.Font = Enum.Font.Highway
TextoTituloReportFrame.Parent = TituloReportFrame
LinhaReport = Instance.new("Frame")
LinhaReport.Size = UDim2.new(1, 0, 0, 5)
LinhaReport.Position = UDim2.new(0, 0, 0, 42)
LinhaReport.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
LinhaReport.BorderSizePixel = 0
LinhaReport.Parent = ReportFrame
TextoReportFrameFrame = Instance.new("Frame")
TextoReportFrameFrame.Size = UDim2.new(0, 286, 0, 135)
TextoReportFrameFrame.Position = UDim2.new(0, 7, 0, 54)
TextoReportFrameFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TextoReportFrameFrame.Parent = ReportFrame
TextoReportFrame = Instance.new("TextLabel")
TextoReportFrame.Size = UDim2.new(0, 276, 0, 90)
TextoReportFrame.Position = UDim2.new(0, 5, 0, 5)
TextoReportFrame.BackgroundTransparency = 1
TextoReportFrame.Text = ""
TextoReportFrame.TextXAlignment = Enum.TextXAlignment.Left
TextoReportFrame.TextColor3 = Color3.fromRGB(192, 192, 192)
TextoReportFrame.TextScaled = true
TextoReportFrame.Font = Enum.Font.Highway
TextoReportFrame.Parent = TextoReportFrameFrame
LinhaMotivo = Instance.new("Frame")
LinhaMotivo.Size = UDim2.new(1, 0, 0, 2)
LinhaMotivo.Position = UDim2.new(0, 0, 0, 100)
LinhaMotivo.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
LinhaMotivo.BorderSizePixel = 0
LinhaMotivo.Parent = TextoReportFrameFrame
Motivo = Instance.new("Frame")
Motivo.Size = UDim2.new(0, 274, 0, 23)
Motivo.Position = UDim2.new(0, 6, 0, 107)
Motivo.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Motivo.BorderSizePixel = 0
Motivo.Parent = TextoReportFrameFrame
MotivoBox = Instance.new("TextBox")
MotivoBox.Size = UDim2.new(1, -6, 1, -6)
MotivoBox.Position = UDim2.new(0, 3, 0, 3)
MotivoBox.BackgroundTransparency = 1
MotivoBox.Text = ""
MotivoBox.PlaceholderText = Traducao.MotivoReport
MotivoBox.TextColor3 = Color3.fromRGB(255, 255, 255)
MotivoBox.Font = Enum.Font.SourceSansBold
MotivoBox.TextScaled = true
MotivoBox.ClearTextOnFocus = false
MotivoBox.Parent = Motivo
Denunciar = Instance.new("ImageButton")
Denunciar.Size = UDim2.new(0, 100, 0, 30)
Denunciar.Position = UDim2.new(0, 193, 0, 210)
Denunciar.BackgroundColor3 = Color3.fromRGB(207, 55, 52)
Denunciar.Active = true
Denunciar.Parent = ReportFrame
FotoReport = Instance.new("ImageLabel")
FotoReport.Size = UDim2.new(0, 40, 0, 40)
FotoReport.Position = UDim2.new(0, 131, 0, 200)
FotoReport.BackgroundTransparency = 1
FotoReport.Image = ""
FotoReport.Parent = ReportFrame
CancelarReport = Instance.new("ImageButton")
CancelarReport.Size = UDim2.new(0, 100, 0, 30)
CancelarReport.Position = UDim2.new(0, 7, 0, 210)
CancelarReport.BackgroundColor3 = Color3.fromRGB(127, 127, 127)
CancelarReport.Active = true
CancelarReport.Parent = ReportFrame
DenunciarTexto = Instance.new("TextLabel")
DenunciarTexto.Size = UDim2.new(1, -6, 1, -6)
DenunciarTexto.Position = UDim2.new(0, 3, 0, 3)
DenunciarTexto.BackgroundTransparency = 1
DenunciarTexto.Text = "Report"
DenunciarTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
DenunciarTexto.TextScaled = true
DenunciarTexto.Parent = Denunciar
CancelarReportTexto = Instance.new("TextLabel")
CancelarReportTexto.Size = UDim2.new(1, -6, 1, -6)
CancelarReportTexto.Position = UDim2.new(0, 3, 0, 3)
CancelarReportTexto.BackgroundTransparency = 1
CancelarReportTexto.Text = Traducao.Cancelar
CancelarReportTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
CancelarReportTexto.TextScaled = true
CancelarReportTexto.Parent = CancelarReport
BlurEffect = Instance.new("BlurEffect")
BlurEffect.Size = 0
BlurEffect.Parent = v26
Warn = Instance.new("Frame")
Warn.AnchorPoint = Vector2.new(0.5, 0.5)
Warn.Position = UDim2.new(0.5, 0, 0.5, 0)
Warn.Size = UDim2.new(0, 300, 0, 250)
Warn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Warn.BorderSizePixel = 0
Warn.Visible = false
Warn.Parent = ScreenGui
TituloWarn = Instance.new("Frame")
TituloWarn.Size = UDim2.new(0, 286, 0, 30)
TituloWarn.Position = UDim2.new(0, 7, 0, 6)
TituloWarn.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TituloWarn.Parent = Warn
TextoTituloWarn = Instance.new("TextLabel")
TextoTituloWarn.Size = UDim2.new(1, 0, 1, -4)
TextoTituloWarn.Position = UDim2.new(0, 0, 0, 2)
TextoTituloWarn.BackgroundTransparency = 1
TextoTituloWarn.Text = Traducao.Aviso
TextoTituloWarn.TextColor3 = Color3.fromRGB(255, 255, 255)
TextoTituloWarn.TextScaled = true
TextoTituloWarn.Font = Enum.Font.Highway
TextoTituloWarn.Parent = TituloWarn
Linha = Instance.new("Frame")
Linha.Size = UDim2.new(1, 0, 0, 5)
Linha.Position = UDim2.new(0, 0, 0, 42)
Linha.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Linha.BorderSizePixel = 0
Linha.Parent = Warn
TextoWarnFrame = Instance.new("Frame")
TextoWarnFrame.Size = UDim2.new(0, 286, 0, 125)
TextoWarnFrame.Position = UDim2.new(0, 7, 0, 54)
TextoWarnFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
TextoWarnFrame.Parent = Warn
TextoWarn = Instance.new("TextLabel")
TextoWarn.Size = UDim2.new(0, 276, 0, 115)
TextoWarn.Position = UDim2.new(0, 5, 0, 5)
TextoWarn.BackgroundTransparency = 1
TextoWarn.Text = ""
TextoWarn.TextXAlignment = Enum.TextXAlignment.Left
TextoWarn.TextColor3 = Color3.fromRGB(192, 192, 192)
TextoWarn.TextScaled = true
TextoWarn.Font = Enum.Font.Highway
TextoWarn.Parent = TextoWarnFrame
CloseWarn = Instance.new("ImageButton")
CloseWarn.Size = UDim2.new(0, 150, 0, 30)
CloseWarn.AnchorPoint = Vector2.new(0.5, 0.5)
CloseWarn.Position = UDim2.new(0.5, 0, 0, 215)
CloseWarn.BackgroundColor3 = Color3.fromRGB(207, 55, 52)
CloseWarn.BackgroundTransparency = 0
CloseWarn.Parent = Warn
CloseWarnTexto = Instance.new("TextLabel")
CloseWarnTexto.Size = UDim2.new(1, -6, 1, -6)
CloseWarnTexto.Position = UDim2.new(0, 3, 0, 3)
CloseWarnTexto.BackgroundTransparency = 1
CloseWarnTexto.Text = Traducao.FecharAviso
CloseWarnTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseWarnTexto.TextScaled = true
CloseWarnTexto.Parent = CloseWarn

do
	YmpHwid = function()
		return gethwid_
	end
end

do
	YmpClipboard = function(p20)
		if setclipboard_ then
			pcall(function()
				setclipboard_(p20)
			end)
		end
	end
end

do
	YmpRequest = function(...)
		return request_(...)
	end
end

scrolls = {
	ScrollTodos,
	ScrollMusicas,
	ScrollVideos,
	ScrollRoblox,
	ScrollFav,
	ScrollLocal,
	ScrollPesquisa
}
ApiInfo = function(p21)
	local n6 = 0
	local result, result2, result3, result4

	while true do
		if not (n6 < 8) then
			return nil
		end

		n6 += 1

		local ok

		ok, result, result2, result3, result4 = pcall(function()
			local response = game:HttpGet("https://ymp-api.ddns.net" .. "/info?url=" .. "https://youtu.be/" .. p21)
			local data2 = v25:JSONDecode(response)

			return data2.Name, data2.Author, data2.Thumbnail, data2.AuthorUrl
		end)

		if not ok or not result then
			task.wait(2)

			continue
		end

		break
	end

	return result, result2, result3, result4
end
ApiRoblox = function(p22)
	local n7 = 0
	local result, result2, result3, result4

	while true do
		if not (n7 < 8) then
			return nil
		end

		n7 += 1

		local function v187()
			local response = game:HttpGet("https://ymp-api.ddns.net" .. "/roblox?assetId=" .. tostring(p22))
			local data2 = v25:JSONDecode(response)

			return data2.Name, data2.Creator.Id, data2.Creator.Name, data2.Public
		end

		local ok

		ok, result, result2, result3, result4 = pcall(v187)

		if not ok or not result then
			task.wait(2)

			continue
		end

		break
	end

	return result, result2, result3, result4
end

local u191 = false

processQueue = function()
	if u52 then
		return
	end

	u52 = true

	while #t7 > 0 do
		table.remove(t7, 1)()
	end

	u52 = false
end
FavoritarFile = function(p23)
	task.spawn(function()
		table.insert(t7, function()
			local ok, result = pcall(function()
				return v25:JSONDecode(readfile("YouTube Music Player/Internal/Data.json"))
			end)
			local v194 = ok and result

			if not v194 then
				v194 = { {
					Key = "",
					Favorites = t6 or {}
				} }
			end

			local v195 = v194

			v195[1] = v195[1] or {
				Key = "",
				Favorites = {}
			}
			v195[1].Favorites = v195[1].Favorites or {}

			local Favorites = v195[1].Favorites

			for _, Favorite in ipairs(Favorites) do
				if Favorite ~= p23 then
					continue
				end

				t6 = Favorites

				return
			end

			table.insert(Favorites, p23)
			t6 = Favorites
			pcall(function()
				writefile("YouTube Music Player/Internal/Data.json", v25:JSONEncode(v195))
			end)
		end)
		processQueue()
	end)
end

do
	DesfavoritarFile = function(p24)
		task.spawn(function()
			table.insert(t7, function()
				local ok, result = pcall(function()
					return v25:JSONDecode(readfile("YouTube Music Player/Internal/Data.json"))
				end)
				local v201 = ok and result

				if not v201 then
					v201 = { {
						Key = "",
						Favorites = t6 or {}
					} }
				end

				local v202 = v201

				v202[1] = v202[1] or {
					Key = "",
					Favorites = {}
				}
				v202[1].Favorites = v202[1].Favorites or {}

				local Favorites = v202[1].Favorites

				for i, Favorite in ipairs(Favorites) do
					if Favorite == p24 then
						table.remove(Favorites, i)

						break
					end
				end

				t6 = Favorites
				pcall(function()
					writefile("YouTube Music Player/Internal/Data.json", v25:JSONEncode(v202))
				end)
			end)
			processQueue()
		end)
	end
end

pcall(function()
	local data2 = v25:JSONDecode(readfile("YouTube Music Player/Internal/Data.json"))

	if data2[1] and data2[1].Favorites then
		t6 = data2[1].Favorites
	end
end)

local Sound2 = Instance.new("Sound")

Sound2.Parent = v32
Sound2.Looped = false
Sound2.Volume = 1
Sound2.SoundId = ""
Sound2.PlaybackSpeed = 1
Equalizer = Instance.new("EqualizerSoundEffect")
Equalizer.LowGain = 1
Equalizer.MidGain = 1
Equalizer.HighGain = 1
Equalizer.Parent = Sound2
VolumesOriginais = {}
MuteCon = nil
Mutado = false
GlobalMute = function(p25)
	pcall(function()
		if p25 then
			if Mutado then
				return
			end

			Mutado = true

			local function v208(p26)
				pcall(function()
					if not p26:IsA("Sound") then
						return
					end

					if p26 == Sound2 or p26 == Sound then
						return
					end

					if VolumesOriginais[p26] == nil then
						VolumesOriginais[p26] = p26.Volume
					end

					p26.Volume = 0
				end)
			end

			for _, descendant in ipairs(game:GetDescendants()) do
				v208(descendant)
			end

			MuteCon = game.DescendantAdded:Connect(function(descendant)
				if Mutado then
					v208(descendant)
				end
			end)
		else
			if not Mutado then
				return
			end

			Mutado = false

			if MuteCon then
				MuteCon:Disconnect()
				MuteCon = nil
			end

			for k, v in pairs(VolumesOriginais) do
				pcall(function()
					if k and k.Parent then
						if k ~= Sound2 then
							k.Volume = v
						end
					end
				end)
			end

			table.clear(VolumesOriginais)
		end
	end)
end
Mutar.MouseButton1Click:Connect(function()
	if Mutar.Image == "rbxassetid://109518972658686" then
		Mutar.Image = "rbxassetid://139303337799549"
		v132(Traducao.Mutado, Traducao.SobreMute, 5)
		GlobalMute(true)
	else
		Mutar.Image = "rbxassetid://109518972658686"
		v132(Traducao.Desmutado, Traducao.SobreUnmute, 5)
		GlobalMute(false)
	end
end)
BibliotecaMusicas = {}
BilbliotecaVideos = {}
BibliotecaRoblox = {}
BibliotecaLocal = {}
Girando = false
Congelado = false
GiroBackup = 1
GiroSpeed = 1
Girar = function(p27)
	if p27 then
		Girando = true
		Congelado = false
	else
		Girando = false
		Disco.Rotation = 0
		Congelado = false
	end
end
SetFreeze = function(p28)
	Congelado = p28
end
task.spawn(function()
	while true do
		if Girando and not Congelado then
			if GiroSpeed > 0 then
				local Disco_ = Disco

				Disco_.Rotation += GiroSpeed
			end
		end

		task.wait(0.02)
	end
end)
formatar = function(p29)
	local v214 = math.floor(p29 / 60)
	local v215 = math.floor(p29 % 60)

	return string.format("%02d:%02d", v214, v215)
end

do
	Reset = function()
		Rastro.Size = UDim2.new(0, 0, 1, 0)
		BolaProgresso.AnchorPoint = Vector2.new(0, 0.5)
		BolaProgresso.Position = UDim2.new(0, 0, 0.5, 0)
		TimerAtual.Text = "00:00"
	end
end

do
	setProgress = function(p30)
		local v216 = math.clamp(p30, 0, 1)

		Rastro.Size = UDim2.new(v216, 0, 1, 0)
		BolaProgresso.AnchorPoint = Vector2.new(v216, 0.5)
		BolaProgresso.Position = UDim2.new(v216, 0, 0.5, 0)
	end
end

do
	getProgress = function(p31)
		local X_ = BarraProgresso.AbsolutePosition.X
		local X_2 = BarraProgresso.AbsoluteSize.X

		if X_2 <= 0 then
			return 0
		end

		return math.clamp((p31 - X_) / X_2, 0, 1)
	end
end

do
	seek = function(p32)
		local v219 = MiniVideo_

		if v219 and v219.TimeLength > 0 then
			TimerAtual.Text = formatar(p32 * v219.TimeLength)
		end
	end
end

BarraProgresso.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local v220 = MiniVideo_

		if v220 and v220.TimeLength > 0 and u56 then
			u53 = true

			local v221 = getProgress(input.Position.X)

			setProgress(v221)
			seek(v221)
		end
	end
end)
BolaProgresso.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local v222 = MiniVideo_

		if v222 and v222.TimeLength > 0 and u56 then
			u53 = true
		end
	end
end)
v34.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if u53 then
			local v223 = MiniVideo_

			if v223 and v223.TimeLength > 0 and u56 then
				v223.TimePosition = math.clamp(getProgress(input.Position.X), 0, 0.999) * v223.TimeLength
			end

			u53 = false
		end
	end
end)
v34.InputChanged:Connect(function(input)
	if u53 then
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local v224 = MiniVideo_

			if v224 and v224.TimeLength > 0 and u56 then
				local v225 = math.clamp(getProgress(input.Position.X), 0, 0.999)

				setProgress(v225)
				seek(v225)
			end
		end
	end
end)

do
	task.spawn(function()
		while true do
			task.wait(0.1)

			local v226 = MiniVideo_

			if v226 then
				if not (v226.TimeLength > 0) then
					continue
				end

				if not u53 then
					local TimePosition = v226.TimePosition

					setProgress(TimePosition / v226.TimeLength)
					TimerAtual.Text = formatar(TimePosition)
				end
			end
		end
	end)
end

do
	Equalizador = function(p33)
		if p33 == true then
			EquaFrame.Size = UDim2.new(0, 235, 0, 187)
			NoEquaFrame.Visible = false
			ScrollEqua.ScrollingEnabled = true
		else
			EquaFrame.Size = UDim2.new(0, 235, 0, 49)
			NoEquaFrame.Visible = true
			ScrollEqua.CanvasPosition = Vector2.new(0, 0)
			ScrollEqua.ScrollingEnabled = false
		end
	end
end

do
	Selecionar = function(p34, p35)
		local t15 = {
			ScrollTodos,
			ScrollMusicas,
			ScrollVideos,
			ScrollRoblox,
			ScrollFav,
			ScrollLocal,
			ScrollPesquisa
		}
		local v229
		local v230, v231, v232 = ipairs(t15)
		local v233 = geniter(v230, v231, v232)

		repeat
			local v234 = table.pack(v233())

			if not v234[1] then
				break
			end

			local v235, v236, v237 = ipairs((v234[3]):GetChildren())
			local v238 = geniter(v235, v236, v237)

			while true do
				local v239 = table.pack(v238())

				if v239[1] then
					local v240 = v239[3]

					if v240:IsA("ImageButton") then
						local v241 = string.split(v240.Name, ":")

						if v241[1] == p35 and v241[2] == p34 then
							v229 = v240

							break
						end
					end
				else
					break
				end
			end
		until v229

		if not v229 then
			return
		end

		local function v242(p36)
			local ImageLabel = p36:FindFirstChildOfClass("ImageLabel")

			p36.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

			if ImageLabel then
				Stroke(ImageLabel, 50, 50, 50, 2)
			end

			Stroke(p36, 50, 50, 50, 2)

			for _, child in ipairs(p36:GetChildren()) do
				if child:IsA("ImageButton") then
					Stroke(child, 50, 50, 50, 2)
				end
			end
		end

		if BotaoSelecionadoAtual == v229 then
			local v246, v247, v248 = ipairs(t15)

			for _, v in v246, v247, v248 do
				local v251, v252, v253 = ipairs(v:GetChildren())

				for _, v2 in v251, v252, v253 do
					if v2:IsA("ImageButton") then
						v242(v2)
					end
				end
			end

			BotaoSelecionadoAtual = nil

			return
		end

		local v256, v257, v258 = ipairs(t15)

		for _, v in v256, v257, v258 do
			local v261, v262, v263 = ipairs(v:GetChildren())

			for _, v2 in v261, v262, v263 do
				if v2:IsA("ImageButton") then
					v242(v2)
				end
			end
		end

		local ImageLabel = v229:FindFirstChildOfClass("ImageLabel")

		v229.BackgroundColor3 = Color3.fromRGB(139, 0, 0)

		if ImageLabel then
			Stroke(ImageLabel, 255, 0, 0, 2)
		end

		Stroke(v229, 255, 0, 0, 2)

		local v267, v268, v269 = ipairs(v229:GetChildren())

		for _, v in v267, v268, v269 do
			if v:IsA("ImageButton") then
				Stroke(v, 255, 0, 0, 2)
			end
		end

		BotaoSelecionadoAtual = v229
	end
end

CurrentMediaId = nil
thumbAtual = nil
BloquearMidia = false

do
	resetSound = function(p37)
		if p37 then
			pcall(function()
				p37:Stop()
				p37.SoundId = ""
				p37.TimePosition = 0
			end)
		end
	end
end

resetVideo = function(p38)
	if p38 then
		pcall(function()
			p38:Pause()
			p38.Video = ""
			p38.TimePosition = 0
		end)
	end
end

do
	local function v272(p39, p40)
		if not p40 or not p39 then
			return
		end

		if BloquearMidia then
			v132(Traducao.Aguarde, Traducao.DownloadFazendo, 5)

			return
		end

		resetSound(Sound2)
		resetVideo(Video)
		resetVideo(MiniVideo)
		BloquearMidia = true

		local v273 = math.random()

		CurrentRequestId = v273
		task.wait(0.05)
		CurrentMediaId = p40
		thumbAtual = nil

		local currentPlaying = p39 .. ":" .. p40

		Selecionar(p39, p40)

		local Visible = ImageButton2.Visible

		if _G.CurrentPlaying == currentPlaying then
			_G.CurrentPlaying = nil
			Reset()
			Play.Image = "rbxassetid://110560238983134"
			MiniPlay.Image = "rbxassetid://119936293795425"
			u56 = false
			Girar(false)
			Equalizador(true)
			GiroSpeed = GiroBackup
			BloquearMidia = false

			if Visible then
				Musica.Image = "rbxassetid://109021809317392"
			else
				Musica.Image = "rbxassetid://120329190202259"
			end

			Musica.ImageRectOffset = Vector2.new(0, 0)
			Musica.ImageRectSize = Vector2.new(0, 0)
			MiniMusica.Image = "rbxassetid://120329190202259"
			MiniMusica.ImageRectOffset = Vector2.new(0, 0)
			MiniMusica.ImageRectSize = Vector2.new(0, 0)
			Musica.Visible = true
			MiniMusica.Visible = true
			Video.Visible = false
			MiniVideo.Visible = false
			TimerTotal.Text = "00:00"
			FotoAutor.Image = "rbxassetid://130243480255582"
			TituloMusica.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Hey .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.Play .. "</font>"

			return
		end

		_G.CurrentPlaying = currentPlaying
		Play.Image = "rbxassetid://80704722265943"
		MiniPlay.Image = "rbxassetid://110232191351528"
		u56 = true

		if Sound2 then
			pcall(function()
				Sound2:Stop()
				Sound2.TimePosition = 0
			end)
		end

		if Video then
			pcall(function()
				Video:Pause()
				Video.TimePosition = 0
			end)
		end

		if MiniVideo then
			pcall(function()
				MiniVideo:Pause()
				MiniVideo.TimePosition = 0
			end)
		end

		local function v276(p41)
			local v277 = p41

			MiniVideo_ = v277 and (Visible and MiniVideo or Video) or Sound2
			Musica.Visible = true
			MiniMusica.Visible = true
			Video.Visible = p41 and not Visible
			MiniVideo.Visible = p41 and Visible
		end
		local function v278(p42, p43)
			return "<font color=\"rgb(255,255,255)\">" .. p42 .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.De .. " " .. p43 .. "</font>"
		end
		local function v279(p44)
			local v280 = math.floor(p44 or 0)

			return string.format("%02d:%02d", math.floor(v280 / 60), v280 % 60)
		end
		local function v281(p45)
			local ok, result = pcall(function()
				return getcustomasset(p45)
			end)

			if ok and typeof(result) == "string" then
				return result
			end

			return nil
		end
		local function v284(p46, p47)
			local v285 = "YouTube Music Player/Internal/Cache/" .. p47 .. ".png"

			if isfile(v285) then
				return v281(v285)
			end

			local ok = pcall(function()
				local response = game:HttpGet(p46)

				if not response or typeof(response) ~= "string" or #response < 50 then
					return
				end

				writefile(v285, response)
			end)

			task.wait(0.08)

			if ok and isfile(v285) then
				return v281(v285)
			end

			return nil
		end
		local function v288()
			if p39 == "Musica" then
				for _, v in ipairs(BibliotecaMusicas) do
					if v.id == p40 then
						return v
					end
				end
			elseif p39 == "Video" then
				for _, v in ipairs(BilbliotecaVideos) do
					if v.id == p40 then
						return v
					end
				end
			elseif p39 == "Roblox" then
				for _, v in ipairs(BibliotecaRoblox) do
					if v.id == p40 then
						return v
					end
				end
			elseif p39 == "Local" then
				for _, v in ipairs(BibliotecaLocal) do
					if v.name == p40 then
						return v
					end
				end
			end
		end

		local v297 = v288()

		if not v297 then
			return
		end

		TimerTotal.Text = "00:00"
		Girar(true)

		if p39 == "Musica" or p39 == "Video" then
			v276(p39 == "Video")

			local MiniMusica_ = Visible and MiniMusica or Musica

			MiniMusica_.Image = "rbxassetid://108154884074176"
			MiniMusica_.ImageRectOffset = Vector2.new(0, 0)
			MiniMusica_.ImageRectSize = Vector2.new(0, 0)
			FotoAutor.Image = "rbxassetid://108154884074176"
			TituloMusica.Text = v278(v297.name, v297.author)
			task.spawn(function()
				task.wait(0.05)

				if CurrentRequestId ~= v273 then
					return
				end

				local authorUrl = v297.authorUrl and v284(v297.authorUrl, "author_" .. p40)

				if CurrentRequestId ~= v273 then
					return
				end

				FotoAutor.Image = authorUrl or "rbxassetid://106804518898726"

				if p39 == "Musica" then
					if v297.thumb then
						local v300 = v284(v297.thumb, "thumb_" .. p40)

						if CurrentRequestId ~= v273 then
							return
						end

						if v300 then
							MiniMusica_.Image = v300
							thumbAtual = v300
							MiniMusica_.ImageRectOffset = Vector2.new(0, 45)
							MiniMusica_.ImageRectSize = Vector2.new(480, 270)
						else
							MiniMusica_.Image = "rbxassetid://110787075859454"
							MiniMusica_.ImageRectOffset = Vector2.new(0, 0)
							MiniMusica_.ImageRectSize = Vector2.new(0, 0)
						end
					end
				end

				BloquearMidia = false
			end)

			if p39 == "Musica" then
				pcall(function()
					Sound2.SoundId = getcustomasset("YouTube Music Player/Musics/" .. p40 .. ".mp3")
					Sound2:Play()
					Equalizador(true)
					GiroSpeed = GiroBackup
					task.spawn(function()
						local n8 = 0

						while Sound2.TimeLength == 0 and n8 < 5 do
							n8 += task.wait(0.1)
						end

						if CurrentRequestId ~= v273 then
							return
						end

						TimerTotal.Text = v279(Sound2.TimeLength)
					end)
				end)
			else
				pcall(function()
					local v302 = getcustomasset("YouTube Music Player/Videos/" .. p40 .. ".webm")
					local MiniVideo_2 = Visible and MiniVideo or Video

					MiniVideo_2.Video = v302
					MiniVideo_2:Play()
					Equalizador(false)
					GiroSpeed = 1
					task.spawn(function()
						local n9 = 0

						while MiniVideo_2.TimeLength == 0 and n9 < 5 do
							n9 += task.wait(0.1)
						end

						if CurrentRequestId ~= v273 then
							return
						end

						TimerTotal.Text = v279(MiniVideo_2.TimeLength)
					end)
				end)
			end
		elseif p39 == "Roblox" then
			v276(false)

			local MiniMusica_ = Visible and MiniMusica or Musica

			MiniMusica_.Image = "rbxassetid://100415102639682"
			MiniMusica_.ImageRectOffset = Vector2.new(0, 0)
			MiniMusica_.ImageRectSize = Vector2.new(0, 0)
			TituloMusica.Text = "<font color=\"rgb(255,255,255)\">" .. v297.name .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.De .. " " .. v297.creatorName .. "</font>"
			FotoAutor.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. v297.creatorId .. "&width=420&height=420&format=png"
			pcall(function()
				Sound2.SoundId = "rbxassetid://" .. p40
				Sound2:Play()
				Equalizador(true)
				GiroSpeed = GiroBackup
				task.spawn(function()
					local n10 = 0

					while true do
						if Sound2.TimeLength == 0 then
							if n10 < 5 then
								n10 += task.wait(0.1)

								continue
							end

							break
						end

						break
					end

					if CurrentRequestId ~= v273 then
						return
					end

					TimerTotal.Text = v279(Sound2.TimeLength)
				end)
			end)
			BloquearMidia = false
		elseif p39 == "Local" then
			v276(false)

			local MiniMusica_ = Visible and MiniMusica or Musica

			MiniMusica_.Image = "rbxassetid://84131152943912"
			MiniMusica_.ImageRectOffset = Vector2.new(0, 0)
			MiniMusica_.ImageRectSize = Vector2.new(0, 0)
			TituloMusica.Text = "<font color=\"rgb(255,255,255)\">" .. p40 .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.In .. " " .. Traducao.LocalTitle .. "</font>"
			FotoAutor.Image = "rbxassetid://99316239950686"
			pcall(function()
				Sound2.SoundId = getcustomasset("YouTube Music Player/Local Audios/" .. p40 .. ".mp3")
				Sound2:Play()
				Equalizador(true)
				GiroSpeed = GiroBackup
				task.spawn(function()
					local n11 = 0

					while Sound2.TimeLength == 0 and n11 < 5 do
						n11 += task.wait(0.1)
					end

					if CurrentRequestId ~= v273 then
						return
					end

					TimerTotal.Text = v279(Sound2.TimeLength)
				end)
			end)
			BloquearMidia = false
		end
	end

	SetMiniPlayer = function(p48)
		ImageButton2.Visible = p48

		local function v309(p49)
			if p49 then
				pcall(function()
					p49:Pause()
					p49:Stop()
					p49.Video = nil
				end)
			end
		end
		local function v310(p50)
			local u311

			pcall(function()
				u311 = getcustomasset(p50)
			end)

			return u311
		end
		local function v312(p51, p52)
			if not p51 then
				return
			end

			if p52 then
				p51.ImageRectOffset = Vector2.new(0, 45)
				p51.ImageRectSize = Vector2.new(480, 270)
			else
				p51.ImageRectOffset = Vector2.new(0, 0)
				p51.ImageRectSize = Vector2.new(0, 0)
			end
		end
		local function v313(p53)
			if p53 == "rbxassetid://108154884074176" then
				return "loading"
			end

			if p53 == "rbxassetid://110787075859454" then
				return "empty"
			end

			if p53 == "rbxassetid://84131152943912" then
				return "special"
			end

			if p53 == "rbxassetid://109021809317392" then
				return "mini"
			end

			if p53 == "rbxassetid://100415102639682" then
				return "roblox"
			end

			return "default"
		end
		local function v314(p54, p55)
			if p55 == "loading" then
				p54.Image = "rbxassetid://108154884074176"
				v312(p54, false)
			elseif p55 == "empty" then
				p54.Image = "rbxassetid://110787075859454"
				v312(p54, false)
			elseif p55 == "special" then
				p54.Image = "rbxassetid://84131152943912"
				v312(p54, false)
			elseif p55 == "mini" then
				p54.Image = "rbxassetid://109021809317392"
				v312(p54, false)
			elseif p55 == "roblox" then
				p54.Image = "rbxassetid://100415102639682"
				v312(p54, false)
			else
				p54.Image = "rbxassetid://120329190202259"
				v312(p54, false)
			end
		end

		if p48 then
			if Musica then
				Musica.Visible = true

				local v315 = v313(Musica.Image)

				v314(MiniMusica, v315)
				Musica.Image = "rbxassetid://109021809317392"
				v312(Musica, false)
			end

			if MiniMusica then
				MiniMusica.Visible = true

				if thumbAtual then
					MiniMusica.Image = thumbAtual
					v312(MiniMusica, true)
					Musica.Image = "rbxassetid://109021809317392"
					v312(Musica, false)
				end
			end

			if Video and Video.Visible then
				local TimePosition = Video.TimePosition
				local v317 = v310("YouTube Music Player/Videos/" .. CurrentMediaId .. ".webm")

				v309(Video)

				if MiniVideo and v317 then
					v309(MiniVideo)
					MiniVideo.Visible = true
					MiniVideo.Video = v317
					MiniVideo.TimePosition = TimePosition
					MiniVideo:Play()
					MiniVideo_ = MiniVideo
					Play.Image = "rbxassetid://80704722265943"
					MiniPlay.Image = "rbxassetid://110232191351528"
				end

				Video.Visible = false
			elseif MiniVideo and MiniVideo.Visible then
				Video.Visible = false
			end
		else
			if MiniVideo and MiniVideo.Visible then
				local TimePosition = MiniVideo.TimePosition
				local v319 = v310("YouTube Music Player/Videos/" .. CurrentMediaId .. ".webm")

				v309(MiniVideo)

				if Video and v319 then
					v309(Video)
					Video.Visible = true
					Video.Video = v319
					Video.TimePosition = TimePosition
					Video:Play()
					MiniVideo_ = Video
					Play.Image = "rbxassetid://80704722265943"
					MiniPlay.Image = "rbxassetid://110232191351528"
				end
			end

			if Musica then
				Musica.Visible = true

				if MiniMusica then
					MiniMusica.Visible = true
				end

				if MiniMusica then
					local v320 = v313(MiniMusica.Image)

					v314(Musica, v320)

					if thumbAtual then
						Musica.Image = thumbAtual
						v312(Musica, true)
					end
				end
			end
		end
	end
	SortMedia = function(p56, p57)
		local attribute = p56:GetAttribute("Build")
		local attribute2 = p57:GetAttribute("Build")

		if attribute and not attribute2 then
			return true
		end

		if attribute2 and not attribute then
			return false
		end

		local tag = p56:FindFirstChild("tag")
		local tag2 = p57:FindFirstChild("tag")
		local v325 = tag

		if v325 then
			v325 = tag.Text:match("^%s*(.-)%s*$"):lower()
		end

		v325 = v325 or ""

		local v326 = tag2

		if v326 then
			v326 = tag2.Text:match("^%s*(.-)%s*$"):lower()
		end

		return v325 < (v326 or "")
	end
	GetScrollAtual = function()
		for _, v in ipairs(scrolls) do
			if v.Visible then
				return v
			end
		end
	end
	GetLista = function(p58)
		local t16 = {}

		for _, child in ipairs(p58:GetChildren()) do
			if child:IsA("ImageButton") then
				if not child:GetAttribute("Privado") then
					local match, v333 = child.Name:match("(.+):(.+)")

					if match and v333 and (v333 ~= "Video" and v333 ~= "Roblox" or u191) then
						table.insert(t16, child)
					end
				end
			end
		end

		table.sort(t16, SortMedia)

		return t16
	end
	GetSelecionado = function(p59)
		for _, v in ipairs(p59) do
			if v.BackgroundColor3 == Color3.fromRGB(139, 0, 0) then
				return v
			end
		end
	end
	PlayBtn = function(p60)
		local match, v337 = p60.Name:match("(.+):(.+)")

		if match then
			if v337 then
				v272(v337, match)
			end
		end
	end
	Pause = function()
		if not MiniVideo_ or not u56 then
			return
		end

		if not MiniVideo_:IsA("Sound") then
			if MiniVideo_:IsA("VideoFrame") then
				if MiniVideo_.Playing then
					MiniVideo_:Pause()
					Play.Image = "rbxassetid://110560238983134"
					MiniPlay.Image = "rbxassetid://119936293795425"
					SetFreeze(true)
				else
					MiniVideo_:Play()
					Play.Image = "rbxassetid://80704722265943"
					MiniPlay.Image = "rbxassetid://110232191351528"
					SetFreeze(false)
				end
			end
		elseif MiniVideo_.Playing then
			MiniVideo_:Pause()
			Play.Image = "rbxassetid://110560238983134"
			MiniPlay.Image = "rbxassetid://119936293795425"
			SetFreeze(true)
		else
			MiniVideo_:Resume()
			Play.Image = "rbxassetid://80704722265943"
			MiniPlay.Image = "rbxassetid://110232191351528"
			SetFreeze(false)
		end
	end
	Avancar10s = function()
		if not MiniVideo_ or not u56 then
			return
		end

		local v338 = MiniVideo_

		if v338.TimeLength <= 0 then
			return
		end

		local timePosition = v338.TimePosition + 10

		if v338.TimeLength < timePosition then
			timePosition = v338.TimeLength
		end

		v338.TimePosition = timePosition
	end
	Retroceder10s = function()
		if MiniVideo_ then
			if u56 then
				local v340 = MiniVideo_

				if v340.TimeLength <= 0 then
					return
				end

				local timePosition = v340.TimePosition - 10

				if timePosition < 0 then
					timePosition = 0
				end

				v340.TimePosition = timePosition

				return
			end
		end
	end
	Skip = function()
		local v342 = GetScrollAtual()

		if not v342 then
			v132(Traducao.Erro, Traducao.NenhumaMidia, 5)

			return
		end

		local v343 = GetLista(v342)

		if #v343 == 0 then
			v132(Traducao.Erro, Traducao.NenhumaMidia, 5)

			return
		end

		if #v343 == 1 then
			if v343[1].BackgroundColor3 ~= Color3.fromRGB(139, 0, 0) then
				PlayBtn(v343[1])
			end

			return
		end

		local v344 = GetSelecionado(v343)

		if not v344 then
			PlayBtn(v343[1])

			return
		end

		local v345

		for i, v in ipairs(v343) do
			if v == v344 then
				v345 = i

				break
			end
		end

		local v348 = v345 + 1

		if v348 > #v343 then
			v348 = 1
		end

		PlayBtn(v343[v348])
	end
	Back = function()
		local v349 = GetScrollAtual()

		if not v349 then
			v132(Traducao.Erro, Traducao.NenhumaMidia, 5)

			return
		end

		local v350 = GetLista(v349)

		if #v350 == 0 then
			v132(Traducao.Erro, Traducao.NenhumaMidia, 5)

			return
		end

		if #v350 == 1 then
			if v350[1].BackgroundColor3 ~= Color3.fromRGB(139, 0, 0) then
				PlayBtn(v350[1])
			end

			return
		end

		local v351 = GetSelecionado(v350)

		if not v351 then
			PlayBtn(v350[1])

			return
		end

		local v352

		for i, v in ipairs(v350) do
			if v == v351 then
				v352 = i

				break
			end
		end

		local v355 = v352 - 1

		if v355 < 1 then
			v355 = #v350
		end

		PlayBtn(v350[v355])
	end
	EscolherRandom = function(p61)
		local t17 = {}
		local v357 = GetSelecionado(p61)

		for _, v in ipairs(p61) do
			if v ~= v357 and not t5[v] then
				table.insert(t17, v)
			end
		end

		if #t17 == 0 then
			t5 = {}

			for _, v in ipairs(p61) do
				if v ~= v357 then
					table.insert(t17, v)
				end
			end
		end

		if #t17 == 0 then
			return v357
		end

		local v362 = t17[math.random(1, #t17)]

		t5[v362] = true

		return v362
	end
	HandleEnded = function(p62)
		if s2 == "nill" then
			return
		end

		task.wait()
		p62.Looped = false

		local v363 = GetScrollAtual()

		if v363 ~= u55 then
			t5 = {}
			u55 = v363
		end

		if not v363 then
			v132(Traducao.PlayMode, Traducao.PlayModeRepetir, 5)
			MiniVideo_.TimePosition = 0
			MiniVideo_:Play()

			return
		end

		local v364 = GetLista(v363)

		if #v364 == 0 then
			v132(Traducao.PlayMode, Traducao.PlayModeRepetir, 5)
			MiniVideo_.TimePosition = 0
			MiniVideo_:Play()

			return
		end

		local v365 = GetSelecionado(v364)

		if v365 then
			t5[v365] = true
		end

		if #v364 ~= 1 then
			if s2 == "Random" then
				local v366 = EscolherRandom(v364)

				if v366 then
					PlayBtn(v366)
				end

				return
			end

			Skip()

			return
		end

		if v365 then
			v132(Traducao.PlayMode, Traducao.PlayModeRepetir, 5)
			MiniVideo_.TimePosition = 0
			MiniVideo_:Play()
		else
			PlayBtn(v364[1])
		end
	end
	Sound2.Ended:Connect(function()
		HandleEnded(Sound2)
	end)
	Video.Ended:Connect(function()
		if Video then
			if Video.Visible then
				HandleEnded(Video)
			end
		end
	end)
	MiniVideo.Ended:Connect(function()
		if MiniVideo then
			if MiniVideo.Visible then
				HandleEnded(MiniVideo)
			end
		end
	end)
	Deletar = function(p63, p64)
		if BloquearMidia then
			v132(Traducao.Aguarde, Traducao.DownloadFazendo, 5)

			return
		end

		if _G.CurrentPlaying then
			local match, v368 = _G.CurrentPlaying:match("^(.-)%:(.+)$")

			if v368 == p63 then
				v272(match, v368)
			end
		end

		local t18 = {
			"YouTube Music Player/Internal/Cache/author_" .. p63 .. ".png",
			"YouTube Music Player/Internal/Cache/thumb_" .. p63 .. ".png"
		}

		for _, v in ipairs({
			"YouTube Music Player/Musics/" .. p63 .. ".mp3",
			"YouTube Music Player/Videos/" .. p63 .. ".webm",
			"YouTube Music Player/Roblox IDS/" .. p63 .. ".rbx",
			"YouTube Music Player/Local Audios/" .. p63 .. ".mp3"
		}) do
			if isfile(v) then
				delfile(v)
			end
		end

		for _, v in ipairs(t18) do
			if isfile(v) then
				delfile(v)
			end
		end

		for i = #BibliotecaMusicas, 1, -1 do
			if BibliotecaMusicas[i].id == p63 then
				table.remove(BibliotecaMusicas, i)
			end
		end

		for i = #BilbliotecaVideos, 1, -1 do
			if BilbliotecaVideos[i].id == p63 then
				table.remove(BilbliotecaVideos, i)
			end
		end

		for i = #BibliotecaRoblox, 1, -1 do
			if BibliotecaRoblox[i].id == p63 then
				table.remove(BibliotecaRoblox, i)
			end
		end

		for i = #BibliotecaLocal, 1, -1 do
			if BibliotecaLocal[i].name == p63 then
				table.remove(BibliotecaLocal, i)
			end
		end

		DesfavoritarFile(p63)
		v132(Traducao.Excluido, p64, 8)

		local function v378(p65)
			for _, child in ipairs(p65:GetChildren()) do
				if child:IsA("ImageButton") then
					if child.Name and p63 then
						if child.Name:sub(1, #p63 + 1) == p63 .. ":" then
							child:Destroy()
						end
					end
				end
			end
		end

		task.wait(0.1)
		v378(ScrollTodos)
		v378(ScrollMusicas)
		v378(ScrollVideos)
		v378(ScrollRoblox)
		v378(ScrollLocal)
		v378(ScrollFav)
		v378(ScrollPesquisa)
	end

	local function v381(p66, p67, p68, p69)
		local t19 = {}
		local ImageButton3 = Instance.new("ImageButton")

		ImageButton3.Name = p68 .. ":" .. p67
		ImageButton3.Size = UDim2.new(0, 148, 0, 35)
		ImageButton3.Position = UDim2.new(0, 5, 0, 5)
		ImageButton3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageButton3.BackgroundTransparency = 0
		ImageButton3.AutoButtonColor = false

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0, 35, 0, 35)
		ImageLabel.Position = UDim2.new(0, 0, 0, 0)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageLabel.BackgroundTransparency = 0

		local ScrollTodos_ = ScrollTodos

		if p67 == "Musica" then
			ImageLabel.Image = "rbxassetid://136933987460149"

			if s1 == "Musicas" then
				ScrollTodos_ = ScrollMusicas
			end
		elseif p67 == "Video" then
			ImageLabel.Image = "rbxassetid://105308603886068"

			if s1 == "Videos" then
				ScrollTodos_ = ScrollVideos
			end
		elseif p67 == "Roblox" then
			ImageLabel.Image = "rbxassetid://118724747640040"

			if s1 == "Roblox" then
				ScrollTodos_ = ScrollRoblox
			end
		elseif p67 == "Local" then
			ImageLabel.Image = "rbxassetid://93635917640466"

			if s1 == "Local" then
				ScrollTodos_ = ScrollLocal
			end
		end

		ImageButton3.Parent = ScrollTodos_
		ImageLabel.Parent = ImageButton3
		ImageLabel.ImageTransparency = 0

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(0, 107, 1, 0)
		TextLabel.Position = UDim2.new(0, 38, 0, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextScaled = true
		TextLabel.TextWrapped = true
		TextLabel.Name = "tag"
		TextLabel.Text = p66
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.Font = Enum.Font.SourceSansBold
		TextLabel.Parent = ImageButton3

		local ImageButton4 = Instance.new("ImageButton")

		ImageButton4.Size = UDim2.new(0, 35, 0, 35)
		ImageButton4.Position = UDim2.new(1, 8, 0, 0)
		ImageButton4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageButton4.Parent = ImageButton3

		local v388 = false
		local v389 = t6 or {}

		for _, v in ipairs(v389) do
			if v == p68 then
				v388 = true

				break
			end
		end

		if v388 then
			ImageButton4.Image = "rbxassetid://122765197997575"
		else
			ImageButton4.Image = "rbxassetid://102097543764342"
		end

		local ImageButton5 = Instance.new("ImageButton")

		ImageButton5.Size = UDim2.new(0, 35, 0, 35)
		ImageButton5.Position = UDim2.new(1, 51, 0, 0)
		ImageButton5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageButton5.BackgroundTransparency = 0
		ImageButton5.Image = "rbxassetid://125370105968945"
		ImageButton5.Parent = ImageButton3

		if p68 == "LvvrO6JifEA" then
			ImageButton5.ImageTransparency = 0.8
			ImageButton5.Active = false
			ImageButton3:SetAttribute("Build", true)
		end

		Corner(ImageButton3, 5)
		Corner(ImageLabel, 5)
		Corner(ImageButton4, 5)
		Corner(ImageButton5, 5)
		Stroke(ImageButton3, 50, 50, 50, 2)
		Stroke(ImageLabel, 50, 50, 50, 2)
		Stroke(ImageButton4, 50, 50, 50, 2)
		Stroke(ImageButton5, 50, 50, 50, 2)

		if p67 == "Roblox" and p69 == false then
			ImageButton3:SetAttribute("Privado", true)
			ImageButton3.BackgroundTransparency = 0.9
			ImageLabel.BackgroundTransparency = 0.9
			ImageLabel.ImageTransparency = 0.9
			TextLabel.TextColor3 = Color3.fromRGB(20, 20, 20)
		end

		if (p67 == "Video" or p67 == "Roblox") and not u191 then
			ImageButton3.BackgroundTransparency = 0.9
			ImageLabel.BackgroundTransparency = 0.9
			ImageLabel.ImageTransparency = 0.9
			TextLabel.TextColor3 = Color3.fromRGB(20, 20, 20)
		end

		t19[#t19 + 1] = ImageButton3.MouseButton1Click:Connect(function()
			if p67 == "Roblox" and p69 == false then
				v132(Traducao.Erro, Traducao.Privado, 10)

				return
			end

			if (p67 == "Video" or p67 == "Roblox") and not u191 then
				v132(Traducao.OpcaoBloqueadaTitle, Traducao.OpcaoBloqueadaText, 10)
			else
				v272(p67, p68)
			end
		end)
		t19[#t19 + 1] = ImageButton4.MouseButton1Click:Connect(function()
			if ImageButton4.Image == "rbxassetid://122765197997575" then
				ImageButton4.Image = "rbxassetid://102097543764342"
				v132(Traducao.Desfavoritado, p66, 8)
				DesfavoritarFile(p68)

				if s1 == "Favoritos" then
					local ScrollTodos_2 = ScrollTodos

					if p67 == "Musica" then
						ScrollTodos_2 = ScrollMusicas
					elseif p67 == "Video" then
						ScrollTodos_2 = ScrollVideos
					elseif p67 == "Roblox" then
						ScrollTodos_2 = ScrollRoblox
					end

					if ImageButton3.Parent ~= ScrollTodos_2 then
						ImageButton3.Parent = ScrollTodos_2
					end
				end
			else
				ImageButton4.Image = "rbxassetid://122765197997575"
				v132(Traducao.Favoritado, p66, 8)
				FavoritarFile(p68)
			end
		end)
		t19[#t19 + 1] = ImageButton5.MouseButton1Click:Connect(function()
			if not ImageButton5.Active then
				return
			end

			Deletar(p68, TextLabel.Text)
		end)
		ImageButton3.Destroying:Connect(function()
			for _, v in ipairs(t19) do
				pcall(function()
					v:Disconnect()
				end)
			end

			t19 = {}
		end)
	end

	Parent = function(p70)
		local t20 = {}
		local v397 = ({
			Musica = ScrollMusicas,
			Video = ScrollVideos,
			Roblox = ScrollRoblox,
			Local = ScrollLocal,
			Todos = ScrollTodos,
			Favoritos = ScrollFav
		})[p70]

		if not v397 then
			return
		end

		local v398 = #scrolls

		for i = 1, v398 do
			local children = scrolls[i]:GetChildren()

			for i2 = 1, #children do
				local v402 = children[i2]

				if v402:IsA("GuiObject") then
					t20[#t20 + 1] = v402
				end
			end
		end

		local i_0_ = i_0
		local C_0_ = C_0
		local K_0_ = K_0

		if p70 == "Todos" then
			local v406 = #t20

			for i = 1, v406 do
				t20[i].Parent = v397
			end

			v397.CanvasPosition = Vector2.zero
		else
			if p70 == "Favoritos" then
				local v408 = t6
				local v409 = #t20

				for i = 1, v409 do
					local v411 = t20[i]
					local match = v411.Name:match("^(.-):")

					if table.find(v408, match) then
						v411.Parent = v397
					end
				end

				v397.CanvasPosition = Vector2.zero

				return
			end

			local n12 = 1
			local v414 = #t20
			local exitTo, v416, v417, match, v419

			if not (n12 <= v414) then
				v397.CanvasPosition = Vector2.zero

				return
			end

			repeat
				v416 = n12
				exitTo = nil

				while true do
					v417 = t20[v416]
					match, v419 = v417.Name:match("^(.-):(.+)$")

					if v419 == p70 then
						v417.Parent = v397
					end

					i_0_ += K_0_

					if not (K_0_ <= 0) then
						exitTo = 1

						break
					elseif i_0_ >= C_0_ then
						v416 = n12

						continue
					end

					break
				end
			until not (exitTo == 1 and i_0_ <= C_0_)

			v397.CanvasPosition = Vector2.zero
		end
	end
	AtualizarScroll = function(p71)
		if p71 == ScrollLocal then
			if #p71:GetChildren() == 0 then
				p71.Visible = false
				VazioLocal.Visible = true
				ErroPL.Visible = true
				ErroPL.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.LocalTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.LocalText .. "</font>"
				SemResultadoPL.Visible = false
				AguardandoPL.Visible = false
				Vazio.Visible = false

				return
			end
		end

		if #p71:GetChildren() > 0 then
			p71.Visible = true
			Vazio.Visible = false
			VazioLocal.Visible = false
			ErroPL.Visible = false
			SemResultadoPL.Visible = false
			AguardandoPL.Visible = false
		else
			p71.Visible = false
			Vazio.Visible = true
			ErroPL.Visible = true
			ErroPL.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Vazio .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.VazioTexto .. "</font>"
			SemResultadoPL.Visible = false
			AguardandoPL.Visible = false
			VazioLocal.Visible = false
		end
	end
	Abas = {
		Todos = {
			parent = "Todos",
			text = function()
				return Traducao.Todos
			end,
			scroll = ScrollTodos
		},
		Musicas = {
			parent = "Musica",
			text = function()
				return Traducao.Musicas
			end,
			scroll = ScrollMusicas
		},
		Videos = {
			parent = "Video",
			text = function()
				return "Videos"
			end,
			scroll = ScrollVideos
		},
		Roblox = {
			parent = "Roblox",
			text = function()
				return "Roblox IDS"
			end,
			scroll = ScrollRoblox
		},
		Favoritos = {
			parent = "Favoritos",
			text = function()
				return Traducao.Favoritos
			end,
			scroll = ScrollFav
		},
		Local = {
			parent = "Local",
			text = function()
				return Traducao.LocalTitle
			end,
			scroll = ScrollLocal
		}
	}
	Ordem = {
		"Todos",
		"Musicas",
		"Videos",
		"Roblox",
		"Favoritos",
		"Local",
		"Pesquisar"
	}
	OcultarScrolls = function()
		ScrollTodos.Visible = false
		ScrollMusicas.Visible = false
		ScrollVideos.Visible = false
		ScrollRoblox.Visible = false
		ScrollFav.Visible = false
		ScrollLocal.Visible = false
		ScrollPesquisa.Visible = false
	end
	ToTab = function(p72)
		s1 = p72
		OcultarScrolls()

		if p72 == "Pesquisar" then
			AbaPL.Visible = false
			PesquisaPL.Visible = true
			AguardandoPL.Visible = true
			Vazio.Visible = false
			ErroPL.Visible = true
			PesquisaPL.Text = ""
			VazioLocal.Visible = false
			ErroPL.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.PesquiseTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.PesquiseTextPL .. "</font>"

			return
		end

		local v420 = Abas[p72]

		if not v420 then
			return
		end

		Parent(v420.parent)
		AbaPL.Text = v420.text()
		AbaPL.Visible = true
		PesquisaPL.Visible = false
		AtualizarScroll(v420.scroll)
	end
	ProximaAba = function(p73)
		local v421

		for i, v in ipairs(Ordem) do
			if v == s1 then
				v421 = i

				break
			end
		end

		if not v421 then
			return
		end

		local v424 = v421 + p73

		if v424 > #Ordem then
			v424 = 1
		end

		if v424 < 1 then
			v424 = #Ordem
		end

		return Ordem[v424]
	end
	DireitaPL.MouseButton1Click:Connect(function()
		v131("88442833509532")
		ToTab(ProximaAba(1))
	end)
	EsquerdaPL.MouseButton1Click:Connect(function()
		v131("88442833509532")
		ToTab(ProximaAba(-1))
	end)
	OrganizarSF = function(p74)
		task.wait()

		local n13 = 5
		local t21 = {}

		for _, child in ipairs(p74:GetChildren()) do
			if child:IsA("GuiObject") then
				table.insert(t21, child)
			end
		end

		table.sort(t21, SortMedia)

		for _, v in ipairs(t21) do
			v.Position = UDim2.new(0, 5, 0, n13)
			n13 = n13 + v.Size.Y.Offset + 10
		end

		p74.CanvasSize = UDim2.new(0, 243, 0, math.max(n13 - 6, 0))
	end
	Pesquisando = false
	PesquisarPL = function(p75)
		local t22 = {
			ScrollTodos,
			ScrollMusicas,
			ScrollVideos,
			ScrollRoblox,
			ScrollFav,
			ScrollLocal
		}

		ScrollPesquisa.CanvasPosition = Vector2.new(0, 0)
		Pesquisando = true

		for _, child in ipairs(ScrollPesquisa:GetChildren()) do
			if child:IsA("ImageButton") then
				child.Parent = ScrollTodos
			end
		end

		Pesquisando = false

		if not p75 or p75:match("^%s*$") then
			ScrollPesquisa.Visible = false
			SemResultadoPL.Visible = false
			AguardandoPL.Visible = true
			ErroPL.Visible = true
			ErroPL.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.PesquiseTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.PesquiseTextPL .. "</font>"

			return
		end

		local v434 = p75:lower()
		local visible = false

		for _, v in ipairs(t22) do
			for _, child in ipairs(v:GetChildren()) do
				if child:IsA("GuiObject") then
					local tag = child:FindFirstChild("tag")

					if tag and tag.Text then
						if string.find(tag.Text:lower(), v434, 1, true) then
							child.Parent = ScrollPesquisa
							visible = true
						end
					end
				end
			end
		end

		ScrollPesquisa.Visible = visible
		AguardandoPL.Visible = false
		SemResultadoPL.Visible = not visible
		ErroPL.Visible = not visible

		if not visible then
			ErroPL.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.SemResutadoTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.SemResutadoTextPL .. "</font>"
		end
	end
	Scrolls = {
		Todos = ScrollTodos,
		Musicas = ScrollMusicas,
		Videos = ScrollVideos,
		Roblox = ScrollRoblox,
		Favoritos = ScrollFav,
		Local = ScrollLocal
	}
	ConectarScroll = function(p76, p77)
		p77.ChildAdded:Connect(function()
			OrganizarSF(p77)

			if s1 == p76 then
				AtualizarScroll(p77)
			end
		end)
		p77.ChildRemoved:Connect(function()
			OrganizarSF(p77)

			if s1 == p76 then
				AtualizarScroll(p77)
			end
		end)
	end

	for k, v in pairs(Scrolls) do
		ConectarScroll(k, v)
	end

	ScrollPesquisa.ChildAdded:Connect(function()
		OrganizarSF(ScrollPesquisa)
	end)
	ScrollPesquisa.ChildRemoved:Connect(function()
		if ScrollPesquisa.Visible and not Pesquisando then
			PesquisarPL(PesquisaPL.Text)
		end
	end)
	PesquisaPL.Focused:Connect(function()
		PesquisarPL()
	end)
	PesquisaPL.FocusLost:Connect(function()
		local match = PesquisaPL.Text:match("^%s*(.-)%s*$")

		PesquisaPL.Text = match

		if match ~= "" then
			PesquisarPL(match)
		end
	end)
	FixNome = function()
		for _, v in ipairs(listfiles("YouTube Music Player/Local Audios")) do
			pcall(function()
				local match = v:match("[^/\\]+$")

				if match and match:sub(-4) == ".mp3" then
					local v447 = match:sub(1, -5)

					if #v447 > 90 then
						local v448 = "YouTube Music Player/Local Audios" .. "/" .. v447:sub(1, 80) .. "_" .. tostring(math.random(10000, 99999)) .. ".mp3"

						if not isfile(v448) then
							local v449 = readfile(v)

							writefile(v448, v449)
							delfile(v)

							local n14 = 0

							while isfile(v) and n14 < 50 do
								task.wait()
								n14 += 1
							end
						end
					end
				end
			end)
		end
	end
	UpdatePlaylist = function()
		task.spawn(function()
			local t23 = {
				Musics = "YouTube Music Player/Musics",
				Videos = "YouTube Music Player/Videos",
				Roblox = "YouTube Music Player/Roblox IDS",
				Local = "YouTube Music Player/Local Audios"
			}

			FixNome()

			for _, v in pairs(t23) do
				if not isfolder(v) then
					makefolder(v)
				end
			end

			local function v454(p78)
				local ok, result = pcall(listfiles, p78)

				return ok and result or {}
			end
			local function v457(p79)
				return p79:match("[^/\\]+$")
			end
			local function v458(p80, p81)
				return p80:gsub(p81:gsub("%.", "%%."), "")
			end

			local t24 = {
				Musics = {},
				Videos = {},
				Roblox = {},
				Local = {}
			}

			for _, v in pairs(BibliotecaMusicas) do
				t24.Musics[v.id] = true
			end

			for _, v in pairs(BilbliotecaVideos) do
				t24.Videos[v.id] = true
			end

			for _, v in pairs(BibliotecaRoblox) do
				t24.Roblox[v.id] = true
			end

			for _, v in pairs(BibliotecaLocal) do
				t24.Local[v.name] = true
			end

			local t25 = {
				Musics = {},
				Videos = {},
				Roblox = {},
				Local = {}
			}

			for _, v in ipairs(v454(t23.Musics)) do
				local v471 = v458(v457(v), ".mp3")

				t25.Musics[v471] = true

				if not t24.Musics[v471] then
					task.spawn(function()
						local v472, v473, v474, v475 = ApiInfo(v471)

						if not v472 or not v473 or not v474 then
							return
						end

						table.insert(BibliotecaMusicas, {
							id = v471,
							name = v472,
							author = v473,
							thumb = v474,
							authorUrl = v475
						})
						v381(v472, "Musica", v471)
					end)
				end
			end

			for _, v in ipairs(v454(t23.Videos)) do
				local v478 = v458(v457(v), ".webm")

				t25.Videos[v478] = true

				if not t24.Videos[v478] then
					task.spawn(function()
						local v479, v480, v481, v482 = ApiInfo(v478)

						if v479 then
							if v480 and v481 then
								table.insert(BilbliotecaVideos, {
									id = v478,
									name = v479,
									author = v480,
									thumb = v481,
									authorUrl = v482
								})
								v381(v479, "Video", v478)

								return
							end
						end
					end)
				end
			end

			for _, v in ipairs(v454(t23.Roblox)) do
				local v485 = v458(v457(v), ".rbx")

				t25.Roblox[v485] = true

				if not t24.Roblox[v485] then
					task.spawn(function()
						local v486, v487, v488, v489 = ApiRoblox(v485)

						if not v486 or not v487 or not v488 then
							return
						end

						table.insert(BibliotecaRoblox, {
							id = v485,
							name = v486,
							creatorId = v487,
							creatorName = v488
						})
						v381(v486, "Roblox", v485, v489)
					end)
				end
			end

			for _, v in ipairs(v454(t23.Local)) do
				local match = v457(v):match("^(.*)%.mp3$")

				t25.Local[match] = true

				if not t24.Local[match] then
					table.insert(BibliotecaLocal, {
						name = match
					})
					v381(match, "Local", match)
				end
			end

			for i = #BibliotecaMusicas, 1, -1 do
				local v494 = BibliotecaMusicas[i]

				if not t25.Musics[v494.id] then
					Deletar(v494.id)
					table.remove(BibliotecaMusicas, i)
				end
			end

			for i = #BilbliotecaVideos, 1, -1 do
				local v496 = BilbliotecaVideos[i]

				if not t25.Videos[v496.id] then
					Deletar(v496.id)
					table.remove(BilbliotecaVideos, i)
				end
			end

			for i = #BibliotecaRoblox, 1, -1 do
				local v498 = BibliotecaRoblox[i]

				if not t25.Roblox[v498.id] then
					Deletar(v498.id)
					table.remove(BibliotecaRoblox, i)
				end
			end

			for i = #BibliotecaLocal, 1, -1 do
				local v500 = BibliotecaLocal[i]

				if not t25.Local[v500.name] then
					Deletar(v500.name)
					table.remove(BibliotecaLocal, i)
				end
			end
		end)
	end
end

UpdatePlaylist()
CACHE_LINK = nil
KEY_ATUAL = nil
VIDEO_ATUAL = nil
DownloadAtual = nil
DOWNLOAD_SESSION = nil
DOWNLOAD_TOKEN = nil
DOWNLOAD_CLEARANCE = nil
ApiSearchFree = function(p82)
	local v501 = "https://ymp-api.ddns.net" .. "/search/youtube/free/" .. v25:UrlEncode(p82)

	if not CheckRequest() then
		return "error"
	end

	local ok, result = pcall(function()
		return game:HttpGet(v501)
	end)

	if not ok or not result then
		return "error"
	end

	local v504 = string.lower(result)

	if string.find(v504, "too many requests") then
		return "rate"
	end

	if string.find(v504, "no results") then
		return "sem"
	end

	local ok2, result2 = pcall(function()
		return v25:JSONDecode(result)
	end)

	if not ok2 or not result2 or not result2.results then
		return "error"
	end

	return result2.results
end
ApiSearchPremium = function(p83, p84, p85, p86, p87, p88, p89)
	local v507 = "https://ymp-api.ddns.net" .. "/search/youtube/premium/" .. tostring(p83) .. "/" .. tostring(p84) .. "/" .. tostring(p85) .. "/" .. tostring(p86) .. "/" .. tostring(p87) .. "/" .. tostring(YmpHwid()) .. "/" .. v25:UrlEncode(p89)

	if not CheckRequest() then
		return "error"
	end

	local ok, result = pcall(function()
		return game:HttpGet(v507)
	end)

	if not ok or not result then
		return "error"
	end

	local v510 = string.lower(result)

	if string.find(v510, "no results") then
		return "sem"
	end

	if string.find(v510, "request denied") then
		return "denied"
	end

	if string.find(v510, "too many requests") then
		return "rate"
	end

	local ok2, result2 = pcall(function()
		return v25:JSONDecode(result)
	end)

	if not ok2 or not result2 or not result2.results then
		return "error"
	end

	return result2.results
end

do
	DownloadLog = function(p90, p91)
		if not CheckRequest() then
			return
		end

		task.spawn(function()
			pcall(function()
				YmpRequest({
					Url = "https://ymp-api.ddns.net/dl",
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					},
					Body = v25:JSONEncode({
						tipo = p91,
						link = p90
					})
				})
			end)
		end)
	end
end

do
	local t26 = {
		1116352408,
		1899447441,
		3049323471,
		3921009573,
		961987163,
		1508970993,
		2453635748,
		2870763221,
		3624381080,
		310598401,
		607225278,
		1426881987,
		1925078388,
		2162078206,
		2614888103,
		3248222580,
		3835390401,
		4022224774,
		264347078,
		604807628,
		770255983,
		1249150122,
		1555081692,
		1996064986,
		2554220882,
		2821834349,
		2952996808,
		3210313671,
		3336571891,
		3584528711,
		113926993,
		338241895,
		666307205,
		773529912,
		1294757372,
		1396182291,
		1695183700,
		1986661051,
		2177026350,
		2456956037,
		2730485921,
		2820302411,
		3259730800,
		3345764771,
		3516065817,
		3600352804,
		4094571909,
		275423344,
		430227734,
		506948616,
		659060556,
		883997877,
		958139571,
		1322822218,
		1537002063,
		1747873779,
		1955562222,
		2024104815,
		2227730452,
		2361852424,
		2428436474,
		2756734187,
		3204031479,
		3329325298
	}
	local v514 = v29:gsub("^(%a+)%-(%a+)$", function(p92, p93)
		return p92 .. "-" .. p93:upper()
	end) .. "," .. (v29:match("^(%a+)") or "en") .. ";q=0.9,en-US;q=0.8,en;q=0.7"
	local u515
	local n15 = 0
	local u517 = false

	local function v518(p94, p95)
		return bit32.rrotate(p94, p95)
	end
	local function v519(...)
		local n16 = 0

		for i = 1, select("#", ...) do
			n16 = bit32.band(n16 + select(i, ...), 4294967295)
		end

		return n16
	end
	local function v522(p96)
		local _
		local state = 1
		local t27, v543, v544, v545, forIndex, forLimit, forStep, v549, forIndex2, forLimit2, forStep2, v553, n17, n18, n19, n20, n21, n22, n23, n24, v562, n25, v564, v565, forIndex3, forLimit3, forStep3, v569, t28, n26, n27, v573, forIndex4, forLimit4, forStep4, v577, n28, n29, v580, v581, v582, v583, v584, v585, v586, v587, n30, v589, v590, forIndex5, forLimit5, forStep5, v594, n31, v596, n32, v598, forIndex6, forLimit6, forStep6, v602

		while true do
			if state <= 2 then
				if state == 1 then
					local v603 = p96
					local v604 = #v603

					t27 = { string.byte(v603, 1, v604) }
					v543 = v604 * 8
					t27[#t27 + 1] = 128
					state = 2
				elseif state == 2 then
					if #t27 % 64 == 56 then
						state = 4
					else
						state = 3
					end
				end
			elseif state <= 4 then
				if state == 3 then
					t27[#t27 + 1] = 0
					state = 2
				elseif state == 4 then
					v544 = math.floor(v543 / 4294967296)
					v545 = v543 % 4294967296

					local n33 = -8

					state = 5
				end
			elseif state <= 6 then
				if state == 5 then
					forIndex, forLimit, forStep = 24, 0, -8

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v549 = forIndex
						state = 68
					else
						state = 7
					end
				elseif state == 6 then
					forIndex += forStep

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v549 = forIndex
						state = 68
					else
						state = 7
					end
				end
			elseif state <= 8 then
				if state == 7 then
					local n34 = -8

					state = 8
				elseif state == 8 then
					forIndex2, forLimit2, forStep2 = 24, 0, -8

					if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
						v553 = forIndex2
						state = 67
					else
						state = 10
					end
				end
			elseif state <= 10 then
				if state == 9 then
					forIndex2 += forStep2

					if forStep2 > 0 and forIndex2 <= forLimit2 or forStep2 <= 0 and forIndex2 >= forLimit2 then
						v553 = forIndex2
						state = 67
					else
						state = 10
					end
				elseif state == 10 then
					n17 = 1779033703
					n18 = 3144134277
					n19 = 1013904242
					n20 = 2773480762
					n21 = 1359893119
					n22 = 2600822924
					n23 = 528734635
					n24 = 1541459225
					v562 = #t27
					n25 = 64
					v564 = v562 + 0
					v565 = 1 - n25
					state = 11
				end
			elseif state <= 12 then
				if state == 11 then
					forIndex3, forLimit3, forStep3 = 1, v562, 64

					if forStep3 > 0 and forIndex3 <= forLimit3 or forStep3 <= 0 and forIndex3 >= forLimit3 then
						v569 = forIndex3
						state = 14
					else
						state = 13
					end
				elseif state == 12 then
					forIndex3 += forStep3

					if forStep3 > 0 and forIndex3 <= forLimit3 or forStep3 <= 0 and forIndex3 >= forLimit3 then
						v569 = forIndex3
						state = 14
					else
						state = 13
					end
				end
			elseif state <= 14 then
				if state == 13 then
					return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", n17, n18, n19, n20, n21, n22, n23, n24)
				elseif state == 14 then
					t28 = {}
					n26 = 1
					n27 = 15
					v573 = 0 - n26
					state = 15
				end
			elseif state <= 16 then
				if state == 15 then
					forIndex4, forLimit4, forStep4 = 0, 15, 1

					if forStep4 > 0 and forIndex4 <= forLimit4 or forStep4 <= 0 and forIndex4 >= forLimit4 then
						v577 = forIndex4
						state = 66
					else
						state = 17
					end
				elseif state == 16 then
					forIndex4 += forStep4

					if forStep4 > 0 and forIndex4 <= forLimit4 or forStep4 <= 0 and forIndex4 >= forLimit4 then
						v577 = forIndex4
						state = 66
					else
						state = 17
					end
				end
			elseif state <= 18 then
				if state == 17 then
					n28 = 17
					n29 = 64
					state = 19
				elseif state == 18 then
					if n28 >= n29 then
						state = 44
					else
						state = 20
					end
				end
			elseif state <= 20 then
				if state == 19 then
					if n28 <= n29 then
						state = 40
					else
						state = 20
					end
				elseif state == 20 then
					v580 = n17
					v581 = n18
					v582 = n19
					v583 = n20
					v584 = n21
					v585 = n22
					v586 = n23
					v587 = n24
					n30 = 1
					n26 = 1
					n27 = 64
					v573 = v580 + v582

					if n26 <= 0 then
						state = 21
					else
						state = 22
					end
				end
			elseif state <= 22 then
				if state == 21 then
					if v573 >= n27 then
						state = 48
					else
						state = 65
					end
				elseif state == 22 then
					if v573 <= n27 then
						state = 23
					else
						state = 65
					end
				end
			elseif state <= 24 then
				if state == 23 then
					v589 = n30
					state = 24
				elseif state == 24 then
					local v607 = v519(v587, bit32.bxor(v518(v584, 6), v518(v584, 11), v518(v584, 25)), bit32.bxor(bit32.band(v584, v585), bit32.band(bit32.bnot(v584), v586)), t26[v589], t28[v589])
					local v608 = bit32.bxor(v518(v580, 2), v518(v580, 13), v518(v580, 22))
					local v609 = bit32.bxor(bit32.band(v580, v581), bit32.band(v580, v582), bit32.band(v581, v582))
					local v610 = v519(v608, v609)

					v587 = v586
					v586 = v585
					v585 = v584
					v584 = v519(v583, v607)
					v583 = v582
					v582 = v581
					v581 = v580
					v580 = v519(v607, v610)
					state = 25
				end
			elseif state <= 26 then
				if state == 25 then
					v573 += n26

					if n26 <= 0 then
						state = 26
					else
						state = 27
					end
				elseif state == 26 then
					if v573 >= n27 then
						state = 48
					else
						state = 28
					end
				end
			elseif state <= 28 then
				if state == 27 then
					if v573 <= n27 then
						state = 23
					else
						state = 28
					end
				elseif state == 28 then
					n17 = v519(n17, v580)
					n18 = v519(n18, v581)
					n19 = v519(n19, v582)
					n20 = v519(n20, v583)
					n21 = v519(n21, v584)
					n22 = v519(n22, v585)
					n23 = v519(n23, v586)
					n24 = v519(n24, v587)
					v565 += n25

					if n25 <= 0 then
						state = 29
					else
						state = 32
					end
				end
			elseif state <= 30 then
				if state == 29 then
					if v565 >= v564 then
						state = 30
					else
						state = 31
					end
				elseif state == 30 then
					v590 = v565
					state = 34
				end
			elseif state <= 32 then
				if state == 31 then
					return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", n17, n18, n19, n20, n21, n22, n23, n24)
				elseif state == 32 then
					if v565 <= v564 then
						state = 33
					else
						state = 64
					end
				end
			elseif state <= 34 then
				if state == 33 then
					v590 = v565
					state = 34
				elseif state == 34 then
					t28 = {}
					n26 = 1
					n27 = 15
					v573 = 0 - n26
					state = 35
				end
			elseif state <= 36 then
				if state == 35 then
					forIndex5, forLimit5, forStep5 = 0, 15, 1

					if forStep5 > 0 and forIndex5 <= forLimit5 or forStep5 <= 0 and forIndex5 >= forLimit5 then
						v594 = forIndex5
						state = 63
					else
						state = 37
					end
				elseif state == 36 then
					forIndex5 += forStep5

					if forStep5 > 0 and forIndex5 <= forLimit5 or forStep5 <= 0 and forIndex5 >= forLimit5 then
						v594 = forIndex5
						state = 63
					else
						state = 37
					end
				end
			elseif state <= 38 then
				if state == 37 then
					n28 = 17
					n31 = 64
					state = 39
				elseif state == 38 then
					if n28 >= n31 then
						state = 44
					else
						state = 62
					end
				end
			elseif state <= 40 then
				if state == 39 then
					if n28 <= n31 then
						state = 40
					else
						state = 62
					end
				elseif state == 40 then
					v596 = n28
					state = 41
				end
			elseif state <= 42 then
				if state == 41 then
					local v611 = t28[v596 - 15]
					local v612 = t28[v596 - 2]
					local v613 = bit32.bxor(v518(v611, 7), v518(v611, 18), bit32.rshift(v611, 3))
					local v614 = bit32.bxor(v518(v612, 17), v518(v612, 19), bit32.rshift(v612, 10))

					t28[v596] = v519(t28[v596 - 16], v613, t28[v596 - 7], v614)
					state = 42
				elseif state == 42 then
					v573 += n26

					if n26 <= 0 then
						state = 43
					else
						state = 45
					end
				end
			elseif state <= 44 then
				if state == 43 then
					if v573 >= n27 then
						state = 44
					else
						state = 46
					end
				elseif state == 44 then
					v596 = n28
					state = 41
				end
			elseif state <= 46 then
				if state == 45 then
					if v573 <= n27 then
						state = 40
					else
						state = 46
					end
				elseif state == 46 then
					v580 = n17
					v581 = n18
					v582 = n19
					v583 = n20
					v584 = n21
					v585 = n22
					v586 = n23
					v587 = n24
					n30 = 1
					n32 = 64
					state = 49
				end
			elseif state <= 48 then
				if state == 47 then
					if n30 >= n32 then
						state = 48
					else
						state = 50
					end
				elseif state == 48 then
					v589 = n30
					state = 24
				end
			elseif state <= 50 then
				if state == 49 then
					if n30 <= n32 then
						state = 23
					else
						state = 50
					end
				elseif state == 50 then
					n17 = v519(n17, v580)
					n18 = v519(n18, v581)
					n19 = v519(n19, v582)
					n20 = v519(n20, v583)
					n21 = v519(n21, v584)
					n22 = v519(n22, v585)
					n23 = v519(n23, v586)
					n24 = v519(n24, v587)
					v565 += n25

					if n25 <= 0 then
						state = 51
					else
						state = 54
					end
				end
			elseif state <= 52 then
				if state == 51 then
					if v565 >= v564 then
						state = 52
					else
						state = 53
					end
				elseif state == 52 then
					v598 = v565
					state = 56
				end
			elseif state <= 54 then
				if state == 53 then
					return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", n17, n18, n19, n20, n21, n22, n23, n24)
				elseif state == 54 then
					if v565 <= v564 then
						state = 55
					else
						state = 61
					end
				end
			elseif state <= 56 then
				if state == 55 then
					v598 = v565
					state = 56
				elseif state == 56 then
					t28 = {}
					state = 57
				end
			elseif state <= 58 then
				if state == 57 then
					forIndex6, forLimit6, forStep6 = 0, 15, 1

					if forStep6 > 0 and forIndex6 <= forLimit6 or forStep6 <= 0 and forIndex6 >= forLimit6 then
						v602 = forIndex6
						state = 60
					else
						state = 59
					end
				elseif state == 58 then
					forIndex6 += forStep6

					if forStep6 > 0 and forIndex6 <= forLimit6 or forStep6 <= 0 and forIndex6 >= forLimit6 then
						v602 = forIndex6
						state = 60
					else
						state = 59
					end
				end
			elseif state <= 60 then
				if state == 59 then
					n28 = 17
					n26 = 1
					n27 = 64
					v573 = n28 - n26
					state = 42
				elseif state == 60 then
					local v615 = v598 + v602 * 4

					t28[v602 + 1] = bit32.bor(bit32.lshift(t27[v615], 24), bit32.lshift(t27[v615 + 1], 16), bit32.lshift(t27[v615 + 2], 8), t27[v615 + 3])
					state = 58
				end
			elseif state <= 62 then
				if state == 61 then
					return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", n17, n18, n19, n20, n21, n22, n23, n24)
				elseif state == 62 then
					v580 = n17
					v581 = n18
					v582 = n19
					v583 = n20
					v584 = n21
					v585 = n22
					v586 = n23
					v587 = n24
					n26 = 1
					n27 = 64
					v573 = n30 - v582
					state = 25
				end
			elseif state <= 64 then
				if state == 63 then
					local v616 = v590 + v594 * 4

					t28[v594 + 1] = bit32.bor(bit32.lshift(t27[v616], 24), bit32.lshift(t27[v616 + 1], 16), bit32.lshift(t27[v616 + 2], 8), t27[v616 + 3])
					state = 36
				elseif state == 64 then
					return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", n17, n18, n19, n20, n21, n22, n23, n24)
				end
			elseif state <= 66 then
				if state == 65 then
					n17 = v519(n17, v580)
					n18 = v519(n18, v581)
					n19 = v519(n19, v582)
					n20 = v519(n20, v583)
					n21 = v519(n21, v584)
					n22 = v519(n22, v585)
					n23 = v519(n23, v586)
					n24 = v519(n24, v587)
					state = 12
				elseif state == 66 then
					local v617 = v569 + v577 * 4

					t28[v577 + 1] = bit32.bor(bit32.lshift(t27[v617], 24), bit32.lshift(t27[v617 + 1], 16), bit32.lshift(t27[v617 + 2], 8), t27[v617 + 3])
					state = 16
				end
			elseif state == 67 then
				t27[#t27 + 1] = bit32.band(bit32.rshift(v545, v553), 255)
				state = 9
			elseif state == 68 then
				t27[#t27 + 1] = bit32.band(bit32.rshift(v544, v549), 255)
				state = 6
			end
		end
	end
	local function v618(p97, p98)
		local v619 = tonumber(p98)

		if not v619 then
			return nil
		end

		local v620 = string.rep("0", v619)
		local v621 = #v620
		local v622 = tostring(p97) .. ":"
		local n35 = 0

		while true do
			local now = os.clock()
			local exitTo

			while v522(v622 .. tostring(n35)):sub(1, v621) ~= v620 do
				n35 += 1

				if os.clock() - now >= 0.001 then
					exitTo = 1

					break
				end
			end

			if exitTo == 1 then
				task.wait()

				continue
			end

			break
		end

		return tostring(n35)
	end
	local function v626(p99, p100)
		local t29 = {
			accept = "*/*",
			["accept-language"] = v514,
			referer = "https://en.loader.to/",
			["sec-ch-ua"] = "\"Chromium\";v=\"137\", \"Not/A)Brand\";v=\"24\"",
			["sec-ch-ua-mobile"] = "?1",
			["sec-ch-ua-platform"] = "\"Android\"",
			["sec-fetch-dest"] = "empty",
			["sec-fetch-mode"] = "cors",
			["sec-fetch-site"] = "cross-site"
		}

		if p100 then
			t29["content-type"] = "application/json"
		end

		if p99 then
			t29.authorization = "Bearer " .. p99
		end

		return t29
	end
	local function v628(p101)
		if not p101 then
			return nil
		end

		local Body = p101.Body or p101.body

		if type(Body) ~= "string" then
			return nil
		end

		local ok, result = pcall(v25.JSONDecode, v25, Body)

		if ok and type(result) == "table" then
			return result
		end

		return nil
	end
	local function v632()
		local now = os.time()

		if u515 and now < n15 - 30 then
			return u515
		end

		if u517 then
			local now2 = os.clock()

			while u517 and not (os.clock() - now2 >= 10) do
				task.wait()
			end

			local now3 = os.time()

			if u515 and now3 < n15 - 30 then
				return u515
			end
		end

		u517 = true

		local ok, result, result2 = pcall(function()
			local v639 = YmpRequest({
				Url = "https://p.savenow.to/api/pow/challenge",
				Method = "GET",
				Headers = v626()
			})
			local v640 = v628(v639)

			if not v640 then
				return nil
			end

			if v640.salt == nil or v640.difficulty == nil or v640.expires_at == nil or v640.signature == nil then
				return nil
			end

			local v641 = v618(v640.salt, v640.difficulty)

			if not v641 then
				return nil
			end

			local v642 = YmpRequest({
				Url = "https://p.savenow.to/api/pow/verify",
				Method = "POST",
				Headers = v626(nil, true),
				Body = v25:JSONEncode({
					salt = v640.salt,
					difficulty = v640.difficulty,
					expires_at = v640.expires_at,
					signature = v640.signature,
					nonce = v641
				})
			})
			local v643 = v628(v642)

			if not v643 or v643.success ~= true or type(v643.token) ~= "string" then
				return nil
			end

			local v644 = tonumber(v643.expires_at) or tonumber(v640.expires_at)

			return v643.token, v644 or os.time() + 300
		end)

		u517 = false

		if not ok or type(result) ~= "string" then
			return nil
		end

		u515 = result
		n15 = tonumber(result2) or os.time() + 300

		return u515
	end
	local function v645(p102, p103, p104)
		local now = os.clock()
		local v647 = v632()
		local v648 = "https://p.savenow.to" .. "/api/v2/download?format=" .. v25:UrlEncode(p103) .. "&url=" .. v25:UrlEncode(p102) .. "&apikey=dfcb6d76f2f6a9894gjkege8a4ab232222"
		local v649 = v626(v647)
		local ok, result = pcall(function()
			return YmpRequest({
				Url = v648,
				Method = "GET",
				Headers = v649
			})
		end)

		if not ok then
			return "error"
		end

		local v652 = v628(result)

		if not v652 or v652.success == false or type(v652.progress_url) ~= "string" then
			return "error"
		end

		local progress_url = v652.progress_url
		local v654

		task.wait(2)

		while os.clock() - now <= 200 do
			local ok2, result2 = pcall(function()
				return YmpRequest({
					Url = progress_url,
					Method = "GET",
					Headers = v649
				})
			end)

			if ok2 then
				local v657 = v628(result2)

				if v657 and v657.progress == 1000 and type(v657.download_url) == "string" then
					v654 = v657

					break
				else
					task.wait(2)
				end
			else
				task.wait(2)
			end
		end

		if not v654 then
			return "error"
		end

		local t30 = {}

		if type(v654.download_url) == "string" then
			t30[#t30 + 1] = v654.download_url
		end

		if type(v654.alternative_download_urls) == "table" then
			for _, alternativeDownloadUrl in ipairs(v654.alternative_download_urls) do
				if #t30 >= 4 then
					break
				end

				if type(alternativeDownloadUrl) == "table" and type(alternativeDownloadUrl.url) == "string" and alternativeDownloadUrl.url ~= v654.download_url then
					t30[#t30 + 1] = alternativeDownloadUrl.url
				end
			end
		end

		if #t30 == 0 then
			return "error"
		end

		DownloadLog(p102, p104)

		local v661 = table.create(math.min(#t30, 4))

		for i = 1, math.min(#t30, 4) do
			v661[i] = "Download" .. i .. ": " .. t30[i]
		end

		return table.concat(v661, "\n")
	end

	DownloadMusic = function(p105)
		return v645(p105, "mp3", "music")
	end
	DownloadVideo = function(p106)
		return v645(p106, "360", "video")
	end
end

do
	DesativarBusca = function(p107)
		if p107 then
			PesquisarBox.Text = Traducao.Processando
			PesquisarBox.Active = false
			PaginaFrame.Visible = false
			PaginaEsperandoFrame.Visible = true
		else
			PesquisarBox.Text = text
			PesquisarBox.Active = true
			PaginaFrame.Visible = true
			PaginaEsperandoFrame.Visible = false
		end
	end
end

CancelarBusca = function()
	ScrollDownload.Visible = false
	ScrollDownload.CanvasPosition = Vector2.new(0, 0)
	Aguardando.Visible = true
	DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.PesquiseTitle .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.PesquiseText .. "</font>"
	DownloadFrameTexto.Visible = true
	Concluido.Visible = false
	PaginaFrame.Visible = false
	PaginaEsperandoFrame.Visible = true
	SemResultado.Visible = false
	Erro.Visible = false
	Tutorial.Visible = false
	Novamente.Visible = false
	FiltroFrame.Visible = false
	Formato.Visible = false
	ScrollDownload.Visible = false
	TextoTituloFor.Text = ""
	Thumbfor.Image = "rbxassetid://0"
	DownloadAtual = nil

	for _, child in ipairs(ScrollDownload:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
end
Carregando = function(p108)
	if p108 then
		u61 = true
		Loading.Visible = true
		ScrollDownload.Visible = false
		Aguardando.Visible = false
		task.spawn(function()
			while u61 do
				local Loading_ = Loading

				Loading_.Rotation += 5
				task.wait(0.04)
			end
		end)
	else
		u61 = false
		Loading.Visible = false
	end
end

do
	CarregandoRoblox = function(p109)
		if p109 then
			if u62 then
				return
			end

			u62 = true
			Baixando.Visible = true
			task.spawn(function()
				while u62 do
					local v666 = Baixando.Rotation + 360

					tween = v31:Create(Baixando, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
						Rotation = v666
					})
					tween:Play()
					tween.Completed:Wait()

					local n36 = 0

					while n36 < 0.35 and u62 do
						n36 += task.wait()
					end
				end
			end)
		else
			u62 = false

			if tween then
				tween:Cancel()
				tween = nil
			end

			Baixando.Visible = false
			Baixando.Rotation = 0
		end
	end
end

do
	AddRoblox = function(p110)
		local v668 = "YouTube Music Player/Roblox IDS" .. "/" .. tostring(p110) .. ".rbx"

		pcall(function()
			if not isfolder("YouTube Music Player/Roblox IDS") then
				makefolder("YouTube Music Player/Roblox IDS")
			end

			writefile(v668, "")
		end)
		CancelarBusca()
		UpdatePlaylist()
	end
end

TelaDownload = function(p111, p112, p113)
	VIDEO_ATUAL = p111
	ScrollDownload.Visible = false
	Formato.Visible = true

	local v669 = "Youtube Music Player/Internal/Cache/Search_" .. tostring(p111) .. ".jpg"

	if isfile and isfile(v669) then
		Thumbfor.Image = getcustomasset(v669)
		Thumbfor.ImageRectOffset = Vector2.new(0, 45)
		Thumbfor.ImageRectSize = Vector2.new(480, 270)
	else
		Thumbfor.Image = "rbxassetid://110787075859454"
		Thumbfor.ImageRectOffset = Vector2.new(0, 0)
		Thumbfor.ImageRectSize = Vector2.new(0, 0)
	end

	local v670 = "Youtube Music Player/Musics/" .. tostring(p111) .. ".mp3"
	local v671 = "Youtube Music Player/Videos/" .. tostring(p111) .. ".webm"
	local isfile_ = isfile and isfile(v670)
	local isfile_2 = u191 and isfile

	isfile_2 = isfile_2 and isfile(v671)

	if isfile_ then
		BotaoMp3.BackgroundTransparency = 0.9
		BotaoMp3.AutoButtonColor = false
		NomeMp3.TextColor3 = Color3.fromRGB(20, 20, 20)
	else
		BotaoMp3.BackgroundTransparency = 0
		BotaoMp3.AutoButtonColor = true
		NomeMp3.TextColor3 = Color3.fromRGB(0, 191, 255)
	end

	if u191 then
		if isfile_2 then
			BotaoMp4.BackgroundTransparency = 0.9
			BotaoMp4.AutoButtonColor = false
			NomeMp4.TextColor3 = Color3.fromRGB(20, 20, 20)
		else
			BotaoMp4.BackgroundTransparency = 0
			BotaoMp4.AutoButtonColor = true
			NomeMp4.TextColor3 = Color3.fromRGB(154, 205, 50)
		end
	end

	TextoTituloFor.Text = "<font color=\"rgb(255,255,255)\">" .. p112 .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. p113 .. "</font>"
end

do
	CriarResultado = function(p114, p115, p116, p117, p118, p119)
		local t31 = {}
		local u675 = false
		local v676 = "Youtube Music Player/Internal/Cache/Search_" .. p115 .. ".jpg"
		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.new(0, 221, 0, 43)
		Frame2.Position = UDim2.new(0, 7, 0, 5)
		Frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		Frame2.BorderSizePixel = 0
		Frame2.Parent = ScrollDownload

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0, 60, 0, 43)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageLabel.Parent = Frame2

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(0, 25, 0, 10)
		Frame3.Position = UDim2.new(0, 3, 0, 3)
		Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame3.BackgroundTransparency = 0.5
		Frame3.BorderSizePixel = 0
		Frame3.Visible = p119 ~= nil
		Frame3.Parent = ImageLabel

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = tostring(p119 or "00:00")
		TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel.Font = Enum.Font.SourceSansBold
		TextLabel.TextScaled = true
		TextLabel.Parent = Frame3

		local Frame4 = Instance.new("Frame")

		Frame4.Size = UDim2.new(0, 2, 1, 0)
		Frame4.Position = UDim2.new(0, 60, 0, 0)
		Frame4.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		Frame4.BorderSizePixel = 0
		Frame4.Parent = Frame2

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(0, 108, 1, -6)
		TextLabel2.Position = UDim2.new(0, 65, 0, 3)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.RichText = true
		TextLabel2.Font = Enum.Font.SourceSansBold
		TextLabel2.TextScaled = true
		TextLabel2.Text = string.format("<font color=\"rgb(255,255,255)\">%s</font>\n<font color=\"rgb(192,192,192)\">%s %s</font>", p116, Traducao.De, p117)
		TextLabel2.Parent = Frame2

		local Frame5 = Instance.new("Frame")

		Frame5.Size = UDim2.new(0, 2, 1, 0)
		Frame5.Position = UDim2.new(0, 176, 0, 0)
		Frame5.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		Frame5.BorderSizePixel = 0
		Frame5.Parent = Frame2

		local ImageButton3 = Instance.new("ImageButton")

		ImageButton3.Size = UDim2.new(0, 33, 0, 33)
		ImageButton3.Position = UDim2.new(0, 183, 0, 5)
		ImageButton3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageButton3.AutoButtonColor = false
		ImageButton3.Parent = Frame2
		Corner(Frame2, 5)
		Corner(ImageLabel, 5)
		Corner(Frame3, 5)
		Corner(ImageButton3, 5)
		Stroke(Frame2, 50, 50, 50, 2)
		Stroke(ImageLabel, 50, 50, 50, 2)
		Stroke(ImageButton3, 50, 50, 50, 2)

		if p114 == "Roblox" then
			local v685 = tostring(p115) .. ".rbx"

			pcall(function()
				if isfolder then
					if isfolder("YouTube Music Player/Roblox IDS") then
						for _, v in ipairs(listfiles("YouTube Music Player/Roblox IDS")) do
							if string.find(v, v685) then
								u675 = true

								break
							end
						end
					end
				end
			end)
			ImageButton3.Image = u675 and "rbxassetid://75203635436406" or "rbxassetid://125446601626694"
			ImageLabel.Image = "rbxassetid://112075012925512"
		else
			ImageButton3.Image = "rbxassetid://126311565377599"
			task.spawn(function()
				local ok = pcall(function()
					if not isfolder("Youtube Music Player/Internal/Cache") then
						makefolder("Youtube Music Player/Internal/Cache")
					end

					local response = game:HttpGet(p118)

					writefile(v676, response)
					ImageLabel.Image = getcustomasset(v676)
					ImageLabel.ImageRectOffset = Vector2.new(0, 45)
					ImageLabel.ImageRectSize = Vector2.new(480, 270)
				end)

				if not ok then
					ImageLabel.Image = "rbxassetid://110787075859454"
				end
			end)
		end

		table.insert(t31, ImageButton3.MouseButton1Click:Connect(function()
			if p114 == "Roblox" then
				if not u191 then
					return
				end

				if u675 then
					v132(Traducao.Erro, Traducao.JaTemRoblox, 5)
				else
					AddRoblox(p115)
				end
			else
				TelaDownload(p115, p116, p117)
			end
		end))
		Frame2.Destroying:Connect(function()
			for _, v in ipairs(t31) do
				v:Disconnect()
			end

			if p114 ~= "Roblox" then
				pcall(function()
					if delfile then
						if isfile(v676) then
							delfile(v676)
						end
					end
				end)
			end
		end)
	end
end

organizarItens = function()
	n3 = 0

	for _, child in ipairs(ScrollDownload:GetChildren()) do
		if child:IsA("Frame") then
			child.Position = UDim2.new(0, 7, 0, n3 + 5)
			n3 += 58
		end
	end

	ScrollDownload.CanvasSize = UDim2.new(0, 0, 0, n3 - 3)
end

do
	Buscar = function(p120)
		for _, child in ipairs(ScrollDownload:GetChildren()) do
			if child:IsA("Frame") then
				child:Destroy()
			end
		end

		DesativarBusca(true)
		Carregando(true)
		DownloadFrameTexto.Visible = false
		FiltroFrame.Visible = false

		local function v697()
			DesativarBusca(false)
			Carregando(false)
		end
		local function v698(p121, p122, p123)
			ScrollDownload.Visible = false

			if p123 then
				SemResultado.Visible = true
			else
				Erro.Visible = true
				Tutorial.Visible = true
			end

			DownloadFrameTexto.Text = string.format("<font color=\"rgb(255,255,255)\">%s</font>\n<font color=\"rgb(192,192,192)\">%s</font>", p121, p122)
			DownloadFrameTexto.Visible = true
			v697()
		end

		if not CheckRequest() then
			v698(Traducao.ErroTitle, Traducao.ErroText)

			return
		end

		local u699
		local u700 = false

		task.spawn(function()
			if u191 then
				u699 = ApiSearchPremium(t1.Ordem or "relevance", t1.Data or "any", t1.Duracao or "any", t1.Pagina or 1, KEY_ATUAL, YmpHwid(), p120)
			else
				u699 = ApiSearchFree(p120)
			end

			u700 = true
		end)

		local now = tick()

		while true do
			task.wait(0.1)

			if u700 then
				break
			elseif tick() - now > 15 then
				break
			end
		end

		if not u700 or u699 == "error" or not u699 then
			v698(Traducao.ErroTitle, Traducao.ErroText)

			return
		end

		if u699 == "denied" then
			v698(Traducao.ErroCrackTitle, Traducao.ErroCrackText)

			return
		end

		if u699 == "rate" then
			v698(Traducao.TooMany, Traducao.RateLi)

			return
		end

		if u699 == "sem" then
			v698(Traducao.SemResutadoTitle, Traducao.SemResutadoText, true)

			return
		end

		for _, v in ipairs(u699) do
			if u191 and v.type == "roblox" then
				CriarResultado("Roblox", v.id, v.Name, v.CreatorName, nil, nil)
			else
				CriarResultado("YouTube", v.id, v.name, v.author, v.thumbnail, v.duration)
			end
		end

		v697()
		ScrollDownload.Visible = true
	end
end

do
	SetPag = function(p124)
		if not u191 then
			return
		end

		if t1.Pagina == p124 then
			return
		end

		t1.Pagina = p124
		ScrollDownload.CanvasPosition = Vector2.new(0, 0)

		for _, child in ipairs(ScrollPagina:GetChildren()) do
			if child:IsA("ImageButton") then
				local UIStroke = child:FindFirstChildOfClass("UIStroke")

				if child.Name == tostring(p124) then
					child.BackgroundColor3 = Color3.fromRGB(139, 0, 0)

					if UIStroke then
						UIStroke.Color = Color3.fromRGB(255, 0, 0)
					end
				else
					child.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

					if UIStroke then
						UIStroke.Color = Color3.fromRGB(50, 50, 50)
					end
				end
			end
		end
	end
end

do
	Baixar = function(p125)
		Formato.Visible = false
		FiltroFrame.Visible = false
		Erro.Visible = false
		Tutorial.Visible = false
		Novamente.Visible = false
		DesativarBusca(true)
		CarregandoRoblox(true)
		DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Aguarde .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.Dados .. "</font>"
		DownloadFrameTexto.Visible = true

		local v707 = "https://youtu.be/" .. tostring(VIDEO_ATUAL)

		local function v708(p126)
			if type(p126) ~= "string" then
				return nil
			end

			local t32 = {}

			for match in string.gmatch(p126, "[^\n]+") do
				local v711, v712 = string.match(match, "Download(%d+):%s*(.+)")

				if v711 and v712 then
					t32[tonumber(v711)] = v712
				end
			end

			return t32
		end

		local v713

		if p125 == "Musica" then
			v713 = DownloadMusic(v707)
		elseif p125 == "Video" then
			v713 = DownloadVideo(v707)
		end

		if v713 ~= "error" and v713 ~= "rate" and v713 ~= "denied" then
			if CheckRequest() then
				local v714 = v708(v713)

				if not v714 then
					CarregandoRoblox(false)
					DesativarBusca(false)
					Erro.Visible = true
					Tutorial.Visible = true
					Novamente.Visible = true

					if not Frame.Visible or not Tela4.Visible then
						v132(Traducao.ErroTitle, Traducao.ErroText, 10)
					end

					DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.ErroTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.ErroText .. "</font>"

					return
				end

				DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.MaisUmPauco .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.Baixando .. "</font>"

				local v715

				for i = 1, 4 do
					local v717 = v714[i]

					if v717 and type(v717) == "string" then
						for i2 = 1, 2 do
							local ok, result = pcall(function()
								return game:HttpGet(v717)
							end)

							if ok and result then
								v715 = result

								break
							else
								task.wait(0.5)
							end
						end

						if v715 then
							break
						else
						end
					else
					end
				end

				if not v715 then
					CarregandoRoblox(false)
					DesativarBusca(false)
					Erro.Visible = true
					Tutorial.Visible = true
					Novamente.Visible = true

					if not Frame.Visible or not Tela4.Visible then
						v132(Traducao.ErroTitle, Traducao.ErroText, 10)
					end

					DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.ErroTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.ErroText .. "</font>"

					return
				end

				local v721 = "YouTube Music Player/" .. (p125 == "Video" and "Videos" or "Musics")
				local v722 = p125 == "Video" and ".webm" or ".mp3"
				local v723 = v721 .. "/" .. tostring(VIDEO_ATUAL) .. v722

				pcall(function()
					if not isfolder(v721) then
						makefolder(v721)
					end

					writefile(v723, v715)
				end)
				task.wait(1)
				UpdatePlaylist()
				CarregandoRoblox(false)
				DesativarBusca(false)
				Concluido.Visible = true

				if not Frame.Visible or not Tela4.Visible then
					v132(Traducao.Baixado, Traducao.Terminou, 10)
				end

				DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.Baixado .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.Terminou .. "</font>"

				return
			end
		end

		CarregandoRoblox(false)
		DesativarBusca(false)
		Erro.Visible = true
		Tutorial.Visible = true
		Novamente.Visible = true

		if not Frame.Visible or not Tela4.Visible then
			v132(Traducao.ErroTitle, Traducao.ErroText, 10)
		end

		DownloadFrameTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.ErroTitle .. "</font>\n" .. "<font color=\"rgb(192,192,192)\">" .. Traducao.ErroText .. "</font>"
	end
end

do
	for i = 1, 10 do
		local ImageButton3 = Instance.new("ImageButton")

		ImageButton3.Size = UDim2.new(0, 21, 0, 21)
		ImageButton3.Position = UDim2.new(0, 3 + (i - 1) * 28, 0, 3)
		ImageButton3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		ImageButton3.BackgroundTransparency = 0.9
		ImageButton3.Name = i
		ImageButton3.Parent = ScrollPagina

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.Position = UDim2.new(0, 0, 0, 0)
		TextLabel.TextColor3 = Color3.fromRGB(20, 20, 20)
		TextLabel.BackgroundTransparency = 1
		TextLabel.BorderSizePixel = 0
		TextLabel.Text = tostring(i)
		TextLabel.Parent = ImageButton3
		Corner(ImageButton3, 20)
		Stroke(ImageButton3, 50, 50, 50, 1)

		local UIStroke = ImageButton3:FindFirstChildOfClass("UIStroke")

		if i == 1 then
			ImageButton3.BackgroundTransparency = 0
			ImageButton3.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
			TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

			if UIStroke then
				UIStroke.Color = Color3.fromRGB(255, 0, 0)
			end
		end

		ImageButton3.MouseButton1Click:Connect(function()
			if i == t1.Pagina then
				return
			end

			if not u191 then
				v132(Traducao.OpcaoBloqueadaTitle, Traducao.OpcaoBloqueadaText, 10)

				return
			end

			if Loading.Visible or Baixando.Visible then
				return
			end

			SetPag(i)
			Concluido.Visible = false
			DownloadFrameTexto.Visible = false
			SemResultado.Visible = false
			Erro.Visible = false
			Tutorial.Visible = false
			Novamente.Visible = false
			Buscar(text)
		end)
	end
end

AplicarFiltro.MouseButton1Click:Connect(function()
	if not u191 then
		v132(Traducao.OpcaoBloqueadaTitle, Traducao.OpcaoBloqueadaText, 10)

		return
	end

	if not PaginaFrame.Visible then
		v132(Traducao.Erro, Traducao.NaoPodeFiltro, 10)

		return
	end

	t1.Ordem = ordem
	t1.Data = data
	t1.Duracao = duracao
	DownloadFrameTexto.Visible = false
	SemResultado.Visible = false
	Erro.Visible = false
	Tutorial.Visible = false
	Novamente.Visible = false
	Formato.Visible = false
	ScrollDownload.Visible = true
	TextoTituloFor.Text = ""
	Thumbfor.Image = "rbxassetid://0"
	SetPag(1)
	Buscar(text)
end)
RemoverFiltro.MouseButton1Click:Connect(function()
	if not u191 then
		v132(Traducao.OpcaoBloqueadaTitle, Traducao.OpcaoBloqueadaText, 10)

		return
	end

	if ordem == "relevance" and data == "any" and duracao == "any" then
		v132(Traducao.Erro, Traducao.FiltrosJaPadrao, 10)

		return
	end

	ordem = "relevance"
	data = "any"
	duracao = "any"
	t1.Ordem = ordem
	t1.Data = data
	t1.Duracao = duracao
	RelevanciaTexto.Text = Traducao.Order .. "\n" .. Traducao.Relevance
	DataUploadTexto.Text = Traducao.UploaDate .. "\n" .. Traducao.Any
	DuracaoTexto.Text = Traducao.Duration .. "\n" .. Traducao.Any
	DownloadFrameTexto.Visible = false
	SemResultado.Visible = false
	Erro.Visible = false
	Tutorial.Visible = false
	Novamente.Visible = false
	v132(Traducao.Sucesso, Traducao.FiltrosRemovidos, 5)

	if PaginaFrame.Visible then
		Formato.Visible = false
		ScrollDownload.Visible = true
		TextoTituloFor.Text = ""
		Thumbfor.Image = "rbxassetid://0"
		SetPag(1)
		Buscar(text)
	end
end)
Relevancia.MouseButton1Click:Connect(function()
	for i, v in ipairs(t2) do
		if v == ordem then
			ordem = t2[i % #t2 + 1]

			break
		end
	end

	RelevanciaTexto.Text = Traducao.Order .. "\n" .. Traducao[ordem:gsub("^%l", string.upper)]
end)
DataUpload.MouseButton1Click:Connect(function()
	for i, v in ipairs(t3) do
		if v == data then
			data = t3[i % #t3 + 1]

			break
		end
	end

	DataUploadTexto.Text = Traducao.UploaDate .. "\n" .. Traducao[data:gsub("^%l", string.upper)]
end)
Duracao.MouseButton1Click:Connect(function()
	for i, v in ipairs(t4) do
		if v ~= duracao then
			continue
		end

		duracao = t4[i % #t4 + 1]
		DuracaoTexto.Text = Traducao.Duration .. "\n" .. Traducao[duracao:gsub("^%l", string.upper)]

		return
	end

	DuracaoTexto.Text = Traducao.Duration .. "\n" .. Traducao[duracao:gsub("^%l", string.upper)]
end)

do
	Filtro.MouseButton1Click:Connect(function()
		if Loading.Visible or Baixando.Visible then
			return
		end

		if FiltroFrame.Visible then
			for _, v in ipairs(t10) do
				if v then
					v.Visible = true
				end
			end

			t10 = {}
			FiltroFrame.Visible = false
		else
			t10 = {}

			for _, v in ipairs({
				DownloadFrameTexto,
				Aguardando,
				Loading,
				SemResultado,
				Formato,
				ScrollDownload,
				Concluido,
				SemResultado,
				Erro
			}) do
				if v.Visible then
					table.insert(t10, v)
					v.Visible = false
				end
			end

			FiltroFrame.Visible = true
		end
	end)
end

ClearSearch = function()
	pcall(function()
		if isfolder("Youtube Music Player/Internal/Cache") then
			local Cache = listfiles("Youtube Music Player/Internal/Cache")

			for _, v in ipairs(Cache) do
				if string.find(v, "Search_") then
					delfile(v)
				end
			end
		end
	end)
end

do
	PesquisarBox.FocusLost:Connect(function()
		local match = PesquisarBox.Text:match("^%s*(.-)%s*$")

		if match == "" then
			PesquisarBox.Text = ""

			return
		end

		ClearSearch()
		text = tostring(match)
		SetPag(1)
		Buscar(text)
	end)
end

PesquisarBox.Focused:Connect(function()
	CancelarBusca()
end)

do
	Lupa.MouseButton1Down:Connect(function()
		if not PesquisarBox.Active then
			return
		end

		u66 = PesquisarBox:IsFocused()
	end)
end

Lupa.MouseButton1Click:Connect(function()
	if not PesquisarBox.Active then
		return
	end

	if u66 then
		PesquisarBox:ReleaseFocus()
	else
		PesquisarBox:CaptureFocus()
	end
end)

do
	BotaoMp3.MouseButton1Click:Connect(function()
		if isfile("YouTube Music Player/Musics" .. "/" .. tostring(VIDEO_ATUAL) .. ".mp3") then
			v132(Traducao.Erro, Traducao.JaTemMusica, 5)

			return
		end

		Baixar("Musica")
		DownloadAtual = "M"
	end)
end

do
	BotaoMp4.MouseButton1Click:Connect(function()
		if not u191 then
			v132(Traducao.OpcaoBloqueadaTitle, Traducao.OpcaoBloqueadaText, 10)

			return
		end

		if isfile("YouTube Music Player/Videos" .. "/" .. tostring(VIDEO_ATUAL) .. ".webm") then
			v132(Traducao.Erro, Traducao.JaTemVideo, 5)

			return
		end

		Baixar("Video")
		DownloadAtual = "V"
	end)
end

BotaoCancelar.MouseButton1Click:Connect(function()
	Formato.Visible = false
	ScrollDownload.Visible = true
	TextoTituloFor.Text = ""
	Thumbfor.Image = "rbxassetid://0"
end)

do
	Novamente.MouseButton1Click:Connect(function()
		if DownloadAtual == "M" then
			v132(Traducao.Tentando, Traducao.TentandoTexto, 7)
			Baixar("Musica")
		elseif DownloadAtual == "V" then
			v132(Traducao.Tentando, Traducao.TentandoTexto, 7)
			Baixar("Video")
		end
	end)
end

do
	Tutorial.MouseButton1Click:Connect(function()
		v132(Traducao.LinkCopiado, Traducao.Tutorial, 8)
		YmpClipboard("https://raw.githubusercontent.com/Dan41/Roblox-Scripts/refs/heads/main/Youtube%20Music%20Player/Tutorial.txt")
	end)
end

ScrollDownload.ChildAdded:Connect(function(child)
	if not child:IsA("Frame") then
		return
	end

	organizarItens()
end)

do
	ScrollDownload.ChildRemoved:Connect(function(child)
		if child:IsA("Frame") then
			organizarItens()

			return
		end
	end)
end

SetVolume = function(p127)
	Sound2.Volume = p127
	Video.Volume = p127
	MiniVideo.Volume = p127
	VolumeBox.Text = tostring(p127)
end

do
	SetPitch = function(p128)
		Sound2.PlaybackSpeed = p128
		GiroSpeed = p128
		GiroBackup = p128
		PitchBox.Text = tostring(p128)
	end
end

SetEqualizer = function(p129, p130, p131)
	Equalizer.LowGain = p129
	Equalizer.MidGain = p130
	Equalizer.HighGain = p131
	GravesBox.Text = tostring(p129)
	MediosBox.Text = tostring(p130)
	AgudosBox.Text = tostring(p131)
end
EquaValue = function(p132, p133)
	local v742 = string.match(string.gsub(string.gsub(p132, "^%s+", ""), "%s+$", ""), "-?%d+%.?%d*")

	if not v742 then
		return p133
	end

	local v743 = tonumber(v742)

	if v743 then
		return (math.clamp(v743, -1000, 1000))
	end

	return p133
end
SetEffect = function(p134)
	for _, child in pairs(Sound2:GetChildren()) do
		if child:IsA("SoundEffect") then
			child:Destroy()
		end
	end

	SetPitch(1)
	SetEqualizer(1, 1, 1)

	if p134 == "Nenhum" then
		return
	end

	if p134 == "Reverb" then
		local ReverbSoundEffect = Instance.new("ReverbSoundEffect", Sound2)

		ReverbSoundEffect.DecayTime = 2.6
		ReverbSoundEffect.Density = 0.75
		ReverbSoundEffect.Diffusion = 0.9
		ReverbSoundEffect.WetLevel = -9
		ReverbSoundEffect.DryLevel = 0
		SetEqualizer(-1, 0, -3)
	elseif p134 == "Echo" then
		local EchoSoundEffect = Instance.new("EchoSoundEffect", Sound2)

		EchoSoundEffect.Delay = 0.7
		EchoSoundEffect.Feedback = 0.5
		EchoSoundEffect.WetLevel = -6
		EchoSoundEffect.DryLevel = 0
	elseif p134 == "Distortion" then
		Instance.new("DistortionSoundEffect", Sound2).Level = 0.4
		SetEqualizer(-4, 2, -2)
	elseif p134 == "Chorus" then
		local ChorusSoundEffect = Instance.new("ChorusSoundEffect", Sound2)

		ChorusSoundEffect.Depth = 0.25
		ChorusSoundEffect.Rate = 1.2
		ChorusSoundEffect.Mix = 0.6
	elseif p134 == "Flanger" then
		local FlangeSoundEffect = Instance.new("FlangeSoundEffect", Sound2)

		FlangeSoundEffect.Depth = 0.4
		FlangeSoundEffect.Rate = 2
		FlangeSoundEffect.Mix = 0.5
	elseif p134 == "Tremolo" then
		local TremoloSoundEffect = Instance.new("TremoloSoundEffect", Sound2)

		TremoloSoundEffect.Depth = 0.5
		TremoloSoundEffect.Frequency = 8
	elseif p134 == "Compressor" then
		local CompressorSoundEffect = Instance.new("CompressorSoundEffect", Sound2)

		CompressorSoundEffect.Threshold = -25
		CompressorSoundEffect.Ratio = 15
		CompressorSoundEffect.Attack = 0.02
		CompressorSoundEffect.Release = 0.1
	elseif p134 == "Radio" then
		Instance.new("DistortionSoundEffect", Sound2).Level = 0.25

		local CompressorSoundEffect = Instance.new("CompressorSoundEffect", Sound2)

		CompressorSoundEffect.Threshold = -10
		CompressorSoundEffect.Ratio = 12
		CompressorSoundEffect.Attack = 0.02
		CompressorSoundEffect.Release = 0.08

		local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect", Sound2)

		EqualizerSoundEffect.LowGain = -10
		EqualizerSoundEffect.MidGain = 10
		EqualizerSoundEffect.HighGain = -12
		SetPitch(0.97)
	elseif p134 == "Cinema" then
		local ReverbSoundEffect = Instance.new("ReverbSoundEffect", Sound2)

		ReverbSoundEffect.DecayTime = 5
		ReverbSoundEffect.Density = 0.7
		ReverbSoundEffect.WetLevel = -15
		ReverbSoundEffect.DryLevel = 0
		SetEqualizer(6, -2, 2)
	elseif p134 == "Underwater" then
		local ReverbSoundEffect = Instance.new("ReverbSoundEffect", Sound2)

		ReverbSoundEffect.DecayTime = 1.5
		ReverbSoundEffect.Density = 1
		ReverbSoundEffect.WetLevel = -6
		ReverbSoundEffect.DryLevel = -4
		SetEqualizer(4, -12, -25)
	elseif p134 == "Kid" then
		SetPitch(1.45)
		SetEqualizer(-5, 2, 4)
	elseif p134 == "Robot" then
		local FlangeSoundEffect = Instance.new("FlangeSoundEffect", Sound2)

		FlangeSoundEffect.Depth = 0.5
		FlangeSoundEffect.Rate = 3

		local TremoloSoundEffect = Instance.new("TremoloSoundEffect", Sound2)

		TremoloSoundEffect.Depth = 1
		TremoloSoundEffect.Frequency = 4
		SetEqualizer(-5, 5, 2)
	elseif p134 == "Slowed" then
		SetPitch(0.72)
		Instance.new("DistortionSoundEffect", Sound2).Level = 0.35

		local ReverbSoundEffect = Instance.new("ReverbSoundEffect", Sound2)

		ReverbSoundEffect.DecayTime = 4
		ReverbSoundEffect.WetLevel = -10
		SetEqualizer(8, -2, -12)
	end
end

do
	SelecionarEqua = function(p135)
		local children = ScrollEqua:GetChildren()

		local function v760(p136)
			if not p136:IsA("ImageButton") or p136.Name == "Resetar" then
				return
			end

			local ImageLabel = p136:FindFirstChildOfClass("ImageLabel")

			p136.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
			Stroke(p136, 50, 50, 50, 2)

			if ImageLabel then
				Stroke(ImageLabel, 50, 50, 50, 2)
			end
		end

		for _, child in ipairs(children) do
			v760(child)
		end

		local ImageLabel = p135:FindFirstChildOfClass("ImageLabel")

		p135.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
		Stroke(p135, 255, 0, 0, 2)

		if ImageLabel then
			Stroke(ImageLabel, 255, 0, 0, 2)
		end

		if p135.Name == "Nenhum" then
			SetEffect("Nenhum")
		elseif p135.Name == "Reverb" then
			SetEffect("Reverb")
		elseif p135.Name == "Echo" then
			SetEffect("Echo")
		elseif p135.Name == "Distortion" then
			SetEffect("Distortion")
		elseif p135.Name == "Chorus" then
			SetEffect("Chorus")
		elseif p135.Name == "Flanger" then
			SetEffect("Flanger")
		elseif p135.Name == "Tremolo" then
			SetEffect("Tremolo")
		elseif p135.Name == "Compressor" then
			SetEffect("Compressor")
		elseif p135.Name == "Radio" then
			SetEffect("Radio")
		elseif p135.Name == "Cinema" then
			SetEffect("Cinema")
		elseif p135.Name == "Underwater" then
			SetEffect("Underwater")
		elseif p135.Name == "Kid" then
			SetEffect("Kid")
		elseif p135.Name == "Robot" then
			SetEffect("Robot")
		elseif p135.Name == "Slowed" then
			SetEffect("Slowed")
		end
	end
end

do
	VolumeBox.FocusLost:Connect(function()
		SetVolume(EquaValue(VolumeBox.Text, 1))
	end)
end

PitchBox.FocusLost:Connect(function()
	SetPitch(EquaValue(PitchBox.Text, 1))
end)

do
	GravesBox.FocusLost:Connect(function()
		SetEqualizer(EquaValue(GravesBox.Text, 1), EquaValue(MediosBox.Text, 1), EquaValue(AgudosBox.Text, 1))
	end)
end

do
	MediosBox.FocusLost:Connect(function()
		SetEqualizer(EquaValue(GravesBox.Text, 1), EquaValue(MediosBox.Text, 1), EquaValue(AgudosBox.Text, 1))
	end)
end

AgudosBox.FocusLost:Connect(function()
	SetEqualizer(EquaValue(GravesBox.Text, 1), EquaValue(MediosBox.Text, 1), EquaValue(AgudosBox.Text, 1))
end)

for _, child in ipairs(ScrollEqua:GetChildren()) do
	if child:IsA("ImageButton") and child.Name ~= "Resetar" then
		child.MouseButton1Click:Connect(function()
			SelecionarEqua(child)
		end)
	end
end

ResetarEqua.MouseButton1Click:Connect(function()
	SetVolume(1)
	SetPitch(1)
	SelecionarEqua(Nenhum)
	v132(Traducao.Sucesso, Traducao.RsetadoEqua, 5)
end)
NumeroGC = function(p137)
	if p137 == false then
		ContadorJA.Visible = false
		ContadorJABO.Visible = false
		ContadorJANU.Text = "0"
		ContadorJANUBO.Text = "0"

		return
	end

	ContadorJA.Visible = not u73
	ContadorJABO.Visible = true

	if ContadorJANUBO.Text == "9+" then
		return
	end

	local v767 = tonumber(ContadorJANUBO.Text) or 1

	if v767 < 9 then
		local v768 = v767 + 1

		ContadorJANU.Text = tostring(v768)
		ContadorJANUBO.Text = tostring(v768)
	else
		ContadorJANU.Text = "9+"
		ContadorJANUBO.Text = "9+"
	end
end

if WebSocket_ then
	Botao5.BackgroundTransparency = 0
	Icone5.BackgroundTransparency = 0
	Icone5.ImageTransparency = 0
	Nome5.TextColor3 = Color3.fromRGB(255, 255, 255)
	Stroke(Nome5, 0, 0, 0, 1.5)
end

Tela = function(p138)
	if p138 == n1 then
		return
	end

	local t33 = {
		Tela1,
		Tela2,
		Tela3,
		Tela4,
		Tela5,
		Tela6
	}
	local v770 = ScrollNave:FindFirstChild("Botao" .. p138)

	if p138 == 5 and v770 and v770.BackgroundTransparency > 0 then
		v132(Traducao.Erro, Traducao.ExploitIcomGC, 5)

		return
	end

	n1 = p138

	if p138 == 5 then
		NumeroGC(false)
	end

	for i = 1, #t33 do
		t33[i].Visible = false
	end

	v131("102702078778790")

	for _, child in ipairs(ScrollNave:GetChildren()) do
		if child:IsA("ImageButton") then
			child.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

			local UIStroke = child:FindFirstChild("UIStroke")

			if UIStroke then
				UIStroke.Color = Color3.fromRGB(50, 50, 50)
			end

			local ImageLabel = child:FindFirstChildWhichIsA("ImageLabel")

			if ImageLabel then
				local UIStroke2 = ImageLabel:FindFirstChild("UIStroke")

				if UIStroke2 then
					UIStroke2.Color = Color3.fromRGB(50, 50, 50)
				end
			end
		end
	end

	if t33[p138] then
		t33[p138].Visible = true
	end

	if v770 then
		local color3 = Color3.fromRGB(139, 0, 0)
		local color32 = Color3.fromRGB(255, 0, 0)

		if p138 == 6 then
			color3 = Color3.fromRGB(255, 215, 0)
			color32 = Color3.fromRGB(184, 134, 11)
		end

		v770.BackgroundColor3 = color3

		local UIStroke = v770:FindFirstChild("UIStroke")

		if UIStroke then
			UIStroke.Color = color32
		end

		local ImageLabel = v770:FindFirstChildWhichIsA("ImageLabel")

		if ImageLabel then
			local UIStroke2 = ImageLabel:FindFirstChild("UIStroke")

			if UIStroke2 then
				UIStroke2.Color = color32
			end
		end
	end
end
Botao1.MouseButton1Click:Connect(function()
	Tela(1)
end)

do
	Botao2.MouseButton1Click:Connect(function()
		Tela(2)
	end)
end

do
	Botao3.MouseButton1Click:Connect(function()
		Tela(3)
	end)
end

Botao4.MouseButton1Click:Connect(function()
	Tela(4)
end)
Botao5.MouseButton1Click:Connect(function()
	Tela(5)
end)

do
	Botao6.MouseButton1Click:Connect(function()
		Tela(6)
	end)
end

Tela(5)

do
	Discord.MouseButton1Click:Connect(function()
		if u42 then
			return
		end

		u42 = true

		local tween4 = v31:Create(UIScaleDis, tweenInfo, {
			Scale = 0.9
		})
		local tween5 = v31:Create(IconeDiscord, tweenInfo, {
			Rotation = -6
		})

		tween4:Play()
		tween5:Play()
		tween4.Completed:Wait()

		local tween6 = v31:Create(UIScaleDis, tweenInfo2, {
			Scale = 1
		})
		local tween7 = v31:Create(IconeDiscord, tweenInfo2, {
			Rotation = 0
		})

		tween6:Play()
		tween7:Play()
		v132(Traducao.LinkCopiado, "https://discord.gg/kbh2dEdnYP", 10)
		YmpClipboard("https://discord.gg/kbh2dEdnYP")
		tween6.Completed:Wait()
		u42 = false
	end)
end

You.MouseButton1Click:Connect(function()
	if u43 then
		return
	end

	u43 = true

	local tween4 = v31:Create(UIScaleYou, tweenInfo, {
		Scale = 0.9
	})
	local tween5 = v31:Create(IconeYou, tweenInfo, {
		Rotation = -6
	})

	tween4:Play()
	tween5:Play()
	tween4.Completed:Wait()

	local tween6 = v31:Create(UIScaleYou, tweenInfo2, {
		Scale = 1
	})
	local tween7 = v31:Create(IconeYou, tweenInfo2, {
		Rotation = 0
	})

	tween6:Play()
	tween7:Play()
	v132("YouTube", "@Termux_404", 10)
	tween6.Completed:Wait()
	u43 = false
end)
tweensMostrar = {
	v31:Create(TempoAtual, tweenInfo4, {
		Position = UDim2.new(0, 6, 0, 6)
	}),
	v31:Create(TempoTotal, tweenInfo4, {
		Position = UDim2.new(0, 174, 0, 6)
	}),
	v31:Create(Repetir, tweenInfo4, {
		Position = UDim2.new(0.5, -35, 0.5, -54)
	}),
	v31:Create(Miniplayer, tweenInfo4, {
		Position = UDim2.new(0.5, 5, 0.5, -54)
	}),
	v31:Create(BarraProgresso, tweenInfo4, {
		Position = UDim2.new(0, 6, 0, 103)
	})
}
tweensOcultar = {
	v31:Create(TempoAtual, tweenInfo4, {
		Position = UDim2.new(0, -60, 0, 6)
	}),
	v31:Create(TempoTotal, tweenInfo4, {
		Position = UDim2.new(0, 235, 0, 6)
	}),
	v31:Create(Repetir, tweenInfo4, {
		Position = UDim2.new(0.5, -35, 0.5, -120)
	}),
	v31:Create(Miniplayer, tweenInfo4, {
		Position = UDim2.new(0.5, 5, 0.5, -120)
	}),
	v31:Create(BarraProgresso, tweenInfo4, {
		Position = UDim2.new(0, 6, 0, 125)
	})
}
infoTweenMini = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
listaControlesMini = {
	MiniBack,
	MiniRetroceder,
	MiniPlay,
	MiniAvancar,
	MiniSkip,
	TelaCheia,
	FecharMini
}
Exibir = function()
	if u50 then
		return
	end

	u50 = true
	v131("123430321654900")
	task.wait(0.1)
	u49 = not u49

	local tweensMostrar_ = u49 and tweensMostrar or tweensOcultar

	for _, v in ipairs(tweensMostrar_) do
		v:Play()
	end

	tweensMostrar_[1].Completed:Wait()
	u50 = false
end

do
	BotaoTela.MouseButton1Click:Connect(function()
		Exibir()
	end)
end

Repetir.MouseButton1Click:Connect(function()
	if Repetir.Image == "rbxassetid://72571947341676" then
		Repetir.Image = "rbxassetid://133261841375114"
		v132(Traducao.PlayMode, Traducao.Repetir, 8)
		s2 = "nill"
		Sound2.Looped = true
		Video.Looped = true
		MiniVideo.Looped = true
	elseif Repetir.Image == "rbxassetid://133261841375114" then
		Repetir.Image = "rbxassetid://70388482182322"
		v132(Traducao.PlayMode, Traducao.Random, 8)
		s2 = "Random"
		Sound2.Looped = false
		Video.Looped = false
		MiniVideo.Looped = false
	else
		Repetir.Image = "rbxassetid://72571947341676"
		v132(Traducao.PlayMode, Traducao.Auto, 8)
		s2 = "Auto"
		Sound2.Looped = false
		Video.Looped = false
		MiniVideo.Looped = false
	end
end)

do
	Miniplayer.MouseButton1Click:Connect(function()
		if not u191 then
			v132(Traducao.OpcaoBloqueadaTitle, Traducao.OpcaoBloqueadaText, 10)

			return
		end

		if BloquearMidia then
			v132(Traducao.Aguarde, Traducao.DownloadFazendo, 5)

			return
		end

		if Miniplayer.Image == "rbxassetid://102723588572082" then
			Miniplayer.Image = "rbxassetid://84519235983477"
			v131("85730811347567")
			SetMiniPlayer(true)
		elseif Miniplayer.Image == "rbxassetid://84519235983477" then
			Miniplayer.Image = "rbxassetid://102723588572082"
			v131("85730811347567")
			SetMiniPlayer(false)
		end
	end)
end

do
	aplicarVisibilidadeMini = function(p139)
		u60 = true

		local u793 = #listaControlesMini

		for _, v in ipairs(listaControlesMini) do
			if p139 then
				v.Visible = true
			end

			local t34 = {}

			if v:IsA("ImageButton") or v:IsA("ImageLabel") then
				t34.ImageTransparency = p139 and 0 or 1
			end

			if v:IsA("TextButton") or v:IsA("TextLabel") then
				t34.TextTransparency = p139 and 0 or 1
			end

			if v.BackgroundTransparency ~= nil then
				t34.BackgroundTransparency = p139 and 0 or 1
			end

			local tween4 = v31:Create(v, infoTweenMini, t34)

			tween4:Play()
			tween4.Completed:Once(function()
				u793 -= 1

				if not p139 then
					v.Visible = false
				end

				if u793 <= 0 then
					u60 = false
				end
			end)
		end
	end
end

do
	ImageButton2.MouseButton1Click:Connect(function()
		if u60 then
			return
		end

		if ImageButton2:GetAttribute("Blocked") then
			return
		end

		if not ImageButton2:GetAttribute("Moved") then
			estadoMiniUI = not estadoMiniUI
			aplicarVisibilidadeMini(estadoMiniUI)

			return
		end

		ImageButton2:SetAttribute("Moved", false)
	end)
end

ImageButton.MouseButton1Click:Connect(function()
	if ImageButton:GetAttribute("Blocked") then
		return
	end

	if ImageButton:GetAttribute("Moved") then
		ImageButton:SetAttribute("Moved", false)

		return
	end

	ImageButton.Visible = false
	Frame.Visible = true

	if Tela5.Visible then
		NumeroGC(false)
	end

	v131("122954374321453")
end)
BotaoFechar.MouseButton1Click:Connect(function()
	Frame.Visible = false
	task.wait(0.2)
	ImageButton.Visible = true
end)
animar = function(p140)
	if t8[p140] then
		return
	end

	t8[p140] = true

	local Size = p140.Size
	local Position = p140.Position
	local tween4, tween5, tween6, v803, Play_

	if t9[p140] then
		for _, v in ipairs(t9[p140]) do
			v:Cancel()
		end

		t9[p140] = {}
		v131("136328893130485")

		local tween7 = v31:Create(p140, tweenInfo5, {
			Size = Size - UDim2.new(0, 6, 0, 6),
			Position = Position + UDim2.new(0, 3, 0, 3)
		})
		local tween8 = v31:Create(p140, tweenInfo6, {
			Size = Size,
			Position = Position
		})

		tween4 = v31:Create(p140, TweenInfo.new(0.05), {
			Rotation = 6
		})
		tween5 = v31:Create(p140, TweenInfo.new(0.05), {
			Rotation = -6
		})
		tween6 = v31:Create(p140, TweenInfo.new(0.05), {
			Rotation = 0
		})
		table.insert(t9[p140], tween7)
		table.insert(t9[p140], tween8)
		table.insert(t9[p140], tween4)
		table.insert(t9[p140], tween5)
		table.insert(t9[p140], tween6)
		tween7:Play()
		tween7.Completed:Wait()
		tween8:Play()
		v803 = tween4
		Play_ = tween4.Play
	else
		t9[p140] = {}
		v131("136328893130485")

		local tween7 = v31:Create(p140, tweenInfo5, {
			Size = Size - UDim2.new(0, 6, 0, 6),
			Position = Position + UDim2.new(0, 3, 0, 3)
		})
		local tween8 = v31:Create(p140, tweenInfo6, {
			Size = Size,
			Position = Position
		})

		tween4 = v31:Create(p140, TweenInfo.new(0.05), {
			Rotation = 6
		})
		tween5 = v31:Create(p140, TweenInfo.new(0.05), {
			Rotation = -6
		})
		tween6 = v31:Create(p140, TweenInfo.new(0.05), {
			Rotation = 0
		})
		table.insert(t9[p140], tween7)
		table.insert(t9[p140], tween8)
		table.insert(t9[p140], tween4)
		table.insert(t9[p140], tween5)
		table.insert(t9[p140], tween6)
		tween7:Play()
		tween7.Completed:Wait()
		tween8:Play()
		v803 = tween4
		Play_ = tween4.Play
	end

	Play_(v803)
	tween4.Completed:Wait()
	tween5:Play()
	tween5.Completed:Wait()
	tween6:Play()
	tween6.Completed:Wait()
	t8[p140] = nil
end

do
	FecharMini.MouseButton1Click:Connect(function()
		v131("85730811347567")
		Miniplayer.Image = "rbxassetid://102723588572082"
		SetMiniPlayer(false)
	end)
end

do
	Voltar.MouseButton1Click:Connect(function()
		Back()
		animar(Voltar)
	end)
end

Retroceder.MouseButton1Click:Connect(function()
	Retroceder10s()
	animar(Retroceder)
end)

do
	Play.MouseButton1Click:Connect(function()
		Pause()
		animar(Play)
	end)
end

do
	Adiantar.MouseButton1Click:Connect(function()
		Avancar10s()
		animar(Adiantar)
	end)
end

do
	Pular.MouseButton1Click:Connect(function()
		Skip()
		animar(Pular)
	end)
end

do
	MiniBack.MouseButton1Click:Connect(function()
		Back()
		animar(MiniBack)
	end)
end

do
	MiniRetroceder.MouseButton1Click:Connect(function()
		Retroceder10s()
		animar(MiniRetroceder)
	end)
end

MiniPlay.MouseButton1Click:Connect(function()
	Pause()
	animar(MiniPlay)
end)
MiniAvancar.MouseButton1Click:Connect(function()
	Avancar10s()
	animar(MiniAvancar)
end)
MiniSkip.MouseButton1Click:Connect(function()
	Skip()
	animar(MiniSkip)
end)
TelaCheia.MouseButton1Click:Connect(function()
	if isAnimating then
		return
	end

	isAnimating = true
	u59 = not u59

	local uDim24

	if u59 then
		uDim24 = UDim2.new(uDim2.X.Scale * 1.4, 0, uDim2.Y.Scale * 1.4, 0)
		TelaCheia.Image = "rbxassetid://104681366724942"
		v131("125296945528316")
		MiniBack.Size = UDim2.new(0.18, -8, 0.29, 0)
		MiniRetroceder.Size = UDim2.new(0.18, -8, 0.29, 0)
		MiniPlay.Size = UDim2.new(0.18, -8, 0.29, 0)
		MiniAvancar.Size = UDim2.new(0.18, -8, 0.29, 0)
		MiniSkip.Size = UDim2.new(0.18, -8, 0.29, 0)
		TelaCheia.Size = UDim2.new(0.18, -8, 0.29, 0)
		FecharMini.Size = UDim2.new(0.18, -8, 0.29, 0)
	else
		uDim24 = uDim2
		TelaCheia.Image = "rbxassetid://73952228795506"
		v131("125296945528316")
		MiniBack.Size = UDim2.new(0.18, -8, 0.27, 0)
		MiniRetroceder.Size = UDim2.new(0.18, -8, 0.27, 0)
		MiniPlay.Size = UDim2.new(0.18, -8, 0.27, 0)
		MiniAvancar.Size = UDim2.new(0.18, -8, 0.27, 0)
		MiniSkip.Size = UDim2.new(0.18, -8, 0.27, 0)
		TelaCheia.Size = UDim2.new(0.18, -8, 0.27, 0)
		FecharMini.Size = UDim2.new(0.18, -8, 0.27, 0)
	end

	local tween4 = v31:Create(ImageButton2, TweenInfo.new(0.6, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
		Size = uDim24
	})

	tween4:Play()
	tween4.Completed:Connect(function()
		isAnimating = false
	end)
end)
REPORT_ID = nil
REPORT_MOTIVO = nil

do
	local function v813(p141)
		if REPORT_MOTIVO == nil then
			v132(Traducao.ReportErro, Traducao.ReportErro10, 8)

			return
		end

		local v814 = #REPORT_MOTIVO

		if v814 < 10 or v814 > 200 then
			v132(Traducao.ReportErro, Traducao.ReportErro11, 8)

			return
		end

		Denunciar.Active = false
		CancelarReport.Active = false
		DenunciarTexto.Text = "..."
		CancelarReportTexto.Text = "..."

		local ok, result = pcall(function()
			return YmpRequest({
				Url = "https://ymp-api.ddns.net/report",
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = v25:JSONEncode({
					key = KEY_ATUAL,
					hwid = YmpHwid(),
					msgid = tostring(p141),
					reason = REPORT_MOTIVO
				})
			})
		end)

		if ok then
			local v817 = tostring(result.Body or result):gsub("^\"", ""):gsub("\"$", "")

			if v817 == "request denied" then
				v132(Traducao.ReportErro, Traducao.ReportErro1, 8)
			elseif v817 == "invalid report" then
				v132(Traducao.ReportErro, Traducao.ReportErro2, 8)
			elseif v817 == "server error" then
				v132(Traducao.ReportErro, Traducao.ReportErro3, 8)
			elseif v817 == "too many reports" then
				v132(Traducao.ReportErro, Traducao.ReportErro4, 8)
			elseif v817 == "reporting to oneself is not allowed" then
				v132(Traducao.ReportErro, Traducao.ReportErro5, 8)
			elseif v817 == "already reported by you" then
				v132(Traducao.ReportErro, Traducao.ReportErro6, 8)
			elseif v817 == "already reported by another" then
				v132(Traducao.ReportErro, Traducao.ReportErro7, 8)
			elseif v817 == "banned" then
				v132(Traducao.ReportErro, Traducao.ReportErro8, 8)
			elseif string.find(tostring(v817), "reported") then
				v132(Traducao.ReportSucesso, Traducao.ReportSucesso2, 8)
				task.wait(0.5)
				REPORT_ID = nil
				REPORT_MOTIVO = nil
				TextoReportFrame.Text = ""
				MotivoBox.Text = ""
				FotoReport.Image = ""
				ReportFrame.Visible = false
				Frame.Visible = true
			else
				v132(Traducao.ReportErro, Traducao.ReportErro3, 8)
			end
		else
			v132(Traducao.ReportErro, Traducao.ReportErro3, 8)
		end

		task.wait(0.5)
		Denunciar.Active = true
		CancelarReport.Active = true
		DenunciarTexto.Text = "Report"
		CancelarReportTexto.Text = Traducao.Cancelar
	end

	Reportar = function(p142, p143, p144)
		REPORT_ID = p143
		TextoReportFrame.Text = Traducao.AvisoReport1 .. " '{" .. p142 .. "}' " .. Traducao.AvisoReport2
		FotoReport.Image = p144
		ReportFrame.Visible = true
		Frame.Visible = false
	end

	local function v818(p145)
		if Warn.Visible then
			return
		end

		if MiniVideo_ and MiniVideo_.Playing then
			Pause()
		end

		if Frame.Visible then
			Frame.Visible = false
		end

		if ImageButton.Visible then
			ImageButton.Visible = false
		end

		if ReportFrame.Visible then
			REPORT_ID = nil
			TextoReportFrame.Text = ""
			FotoReport.Image = ""
			ReportFrame.Visible = false
		end

		task.wait(0.1)
		CloseWarn.BackgroundTransparency = 0.7
		CloseWarnTexto.TextColor3 = Color3.fromRGB(20, 20, 20)
		Warn.Visible = true
		BlurEffect.Size = 56
		v131("107089652181213")
		TextoWarn.Text = Traducao.MsgMod .. " " .. p145
		task.wait(5)
		CloseWarn.BackgroundTransparency = 0
		CloseWarnTexto.TextColor3 = Color3.fromRGB(255, 255, 255)
	end

	ProFinal = function()
		local v819 = ScrollGC.AbsoluteCanvasSize.Y - ScrollGC.AbsoluteWindowSize.Y

		if tween3 then
			tween3:Cancel()
		end

		tween3 = v31:Create(ScrollGC, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			CanvasPosition = Vector2.new(0, v819)
		})
		tween3:Play()
	end
	ChekFinal = function()
		local Y = ScrollGC.CanvasPosition.Y

		return math.max(ScrollGC.AbsoluteCanvasSize.Y - ScrollGC.AbsoluteWindowSize.Y, 0) - Y <= 5
	end

	local function v821(p146, p147, p148, p149)
		layoutOrder += 1
		task.wait()

		local function v822(p150)
			if not FotoTradu or FotoTradu.Image ~= "rbxassetid://72657045512999" then
				return p150
			end

			local function v823()
				return TraduzirMsg(p150)
			end

			local ok, result = pcall(v823)
			local v826 = ok and result or p150

			return v826
		end

		local v827 = v822(p148 or "")
		local v828
		local v829, Frame2, UIListLayout

		if p146 == "ymp" then
			if not Tela5.Visible or ImageButton.Visible == true then
				NumeroGC()
			end

			v829 = ChekFinal()
			Frame2 = Instance.new("Frame")
			Frame2.Size = UDim2.new(0.9, 0, 0, 0)
			Frame2.AutomaticSize = Enum.AutomaticSize.Y
			Frame2.BackgroundTransparency = 1
			Frame2.BorderSizePixel = 0
			Frame2.LayoutOrder = layoutOrder
			Frame2.Parent = ScrollGC
			UIListLayout = Instance.new("UIListLayout")
		else
			local v832 = tonumber(p146)

			if not v832 then
				return
			end

			if t11[v832] then
				v828 = t11[v832]

				if not Tela5.Visible or ImageButton.Visible == true then
					NumeroGC()
				end

				v829 = ChekFinal()
				Frame2 = Instance.new("Frame")
				Frame2.Size = UDim2.new(0.9, 0, 0, 0)
				Frame2.AutomaticSize = Enum.AutomaticSize.Y
				Frame2.BackgroundTransparency = 1
				Frame2.BorderSizePixel = 0
				Frame2.LayoutOrder = layoutOrder
				Frame2.Parent = ScrollGC
				UIListLayout = Instance.new("UIListLayout")
			else
				local ok, result = pcall(function()
					local response = game:HttpGet("https://users.roblox.com/v1/users/" .. v832)

					return {
						displayName = game:GetService("HttpService"):JSONDecode(response).displayName,
						image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. v832 .. "&width=420&height=420&format=png"
					}
				end)

				if not ok or not result or not result.displayName then
					return
				end

				t11[v832] = result
				v828 = result

				if not Tela5.Visible or ImageButton.Visible == true then
					NumeroGC()
				end

				v829 = ChekFinal()
				Frame2 = Instance.new("Frame")
				Frame2.Size = UDim2.new(0.9, 0, 0, 0)
				Frame2.AutomaticSize = Enum.AutomaticSize.Y
				Frame2.BackgroundTransparency = 1
				Frame2.BorderSizePixel = 0
				Frame2.LayoutOrder = layoutOrder
				Frame2.Parent = ScrollGC
				UIListLayout = Instance.new("UIListLayout")
			end
		end

		UIListLayout.Parent = Frame2
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 10)

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0, 40, 0, 40)
		ImageLabel.Position = UDim2.new(0, 1, 0, 1)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Parent = Frame2

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(0, 60, 0, 15)
		Frame3.Position = UDim2.new(0, 47, 0, 12)
		Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
		Frame3.BorderSizePixel = 0
		Frame3.Parent = ImageLabel

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.TextColor3 = Color3.fromRGB(192, 192, 192)
		TextLabel.Font = Enum.Font.SourceSansBold
		TextLabel.TextScaled = true
		TextLabel.Parent = Frame3

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingLeft = UDim.new(0, 1)
		UIPadding.PaddingTop = UDim.new(0, 1)
		UIPadding.PaddingRight = UDim.new(0, 1)
		UIPadding.PaddingBottom = UDim.new(0, 1)
		UIPadding.Parent = TextLabel

		local Frame4 = Instance.new("Frame")

		Frame4.Size = UDim2.new(0, 60, 0, 15)
		Frame4.Position = UDim2.new(0, 112, 0, 12)
		Frame4.BackgroundColor3 = Color3.fromRGB(30, 30, 32)
		Frame4.BorderSizePixel = 0
		Frame4.Parent = ImageLabel

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, -7, 1, 0)
		TextLabel2.Position = UDim2.new(0, 4, 0, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.TextColor3 = Color3.fromRGB(192, 192, 192)
		TextLabel2.Font = Enum.Font.SourceSansBold
		TextLabel2.TextScaled = true
		TextLabel2.Parent = Frame4

		local ImageButton3 = Instance.new("ImageButton")

		ImageButton3.Size = UDim2.new(0, 17, 0, 17)
		ImageButton3.Position = UDim2.new(0, 177, 0, 12)
		ImageButton3.BackgroundTransparency = 1
		ImageButton3.BorderSizePixel = 0
		ImageButton3.Parent = ImageLabel

		local TextLabel3 = Instance.new("TextLabel")

		TextLabel3.Size = UDim2.new(1, 0, 1, 0)
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Font = Enum.Font.SourceSansBold
		TextLabel3.TextScaled = true
		TextLabel3.TextColor3 = Color3.fromRGB(192, 192, 192)
		TextLabel3.Text = "C"
		TextLabel3.Parent = ImageButton3

		local ImageButton4 = Instance.new("ImageButton")

		ImageButton4.Size = UDim2.new(0, 17, 0, 17)
		ImageButton4.Position = UDim2.new(0, 200, 0, 12)
		ImageButton4.BackgroundTransparency = 1
		ImageButton4.BorderSizePixel = 0
		ImageButton4.Visible = p146 ~= tostring(UserId) and p146 ~= "ymp"
		ImageButton4.Parent = ImageLabel

		local ImageLabel2 = Instance.new("ImageLabel")

		ImageLabel2.Size = UDim2.new(0, 10, 0, 10)
		ImageLabel2.Position = UDim2.new(0, 4, 0, 4)
		ImageLabel2.BackgroundTransparency = 1
		ImageLabel2.Image = "rbxassetid://74995247007994"
		ImageLabel2.Parent = ImageButton4

		local textSize = game:GetService("TextService"):GetTextSize(v827, 16, Enum.Font.SourceSansBold, Vector2.new(170, math.huge))
		local Frame5 = Instance.new("Frame")

		Frame5.Size = UDim2.new(0, 180, 0, textSize.Y + 10)
		Frame5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame5.BackgroundTransparency = 0.7
		Frame5.BorderSizePixel = 0
		Frame5.Parent = Frame2

		local TextLabel4 = Instance.new("TextLabel")

		TextLabel4.Size = UDim2.new(0, 170, 0, textSize.Y)
		TextLabel4.BackgroundTransparency = 1
		TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
		TextLabel4.Font = Enum.Font.SourceSansBold
		TextLabel4.TextWrapped = true
		TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
		TextLabel4.TextYAlignment = Enum.TextYAlignment.Top
		TextLabel4.TextSize = 14
		TextLabel4.Text = v827
		TextLabel4.Parent = Frame5

		local UIPadding2 = Instance.new("UIPadding")

		UIPadding2.PaddingLeft = UDim.new(0, 5)
		UIPadding2.PaddingRight = UDim.new(0, 5)
		UIPadding2.PaddingTop = UDim.new(0, 5)
		UIPadding2.PaddingBottom = UDim.new(0, 5)
		UIPadding2.Parent = Frame5
		ImageButton3.MouseButton1Click:Connect(function()
			v132(Traducao.TextoCopiado, v827, 5)
			YmpClipboard(v827)
		end)

		if p146 == "ymp" then
			ImageLabel.Image = "rbxassetid://83758613781843"
			ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
			TextLabel.Text = "YMP OFFICIAL"
			TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
			TextLabel2.Text = Traducao.Sistema
			TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 0, 0)
			Stroke(ImageLabel, 255, 255, 255, 1)
			Stroke(Frame3, 255, 255, 255, 1)
			Stroke(Frame4, 255, 255, 255, 1)
			Stroke(ImageButton3, 255, 255, 255, 1)
			Stroke(ImageButton4, 255, 255, 255, 1)
			Stroke(TextLabel2, 255, 255, 255, 0.5)
			Stroke(TextLabel3, 255, 255, 255, 0.5)
			Stroke(TextLabel, 255, 255, 255, 0.5)
		else
			ImageLabel.Image = v828.image and v828.image ~= "" and v828.image or "rbxassetid://106804518898726"
			TextLabel.Text = v828.displayName
			TextLabel2.Text = p147
			Stroke(ImageLabel, 50, 50, 50, 1)
			Stroke(Frame3, 50, 50, 50, 1)
			Stroke(Frame4, 50, 50, 50, 1)
			Stroke(ImageButton3, 50, 50, 50, 1)
			Stroke(ImageButton4, 50, 50, 50, 1)
			Stroke(TextLabel, 50, 50, 50, 0.5)
		end

		Corner(ImageLabel, 30)
		Corner(Frame3, 30)
		Corner(Frame4, 30)
		Corner(ImageButton3, 30)
		Corner(ImageButton4, 30)
		Corner(Frame5, 5)
		Stroke(Frame5, 50, 50, 50, 0.2)
		ImageButton4.MouseButton1Click:Connect(function()
			if not u191 then
				v132(Traducao.ReportErro, Traducao.ReportErro1, 10)

				return
			end

			Reportar(p147, p149, ImageLabel.Image)
		end)

		if v829 then
			task.wait()
			ProFinal()
		end
	end
	local function v850(p151, p152, p153, p154, p155)
		layoutOrder += 1
		task.wait()

		local v851 = p155 or ""

		local function v852(p156)
			local t35 = {}
			local n37 = 1

			if n37 <= #p156 then
				repeat
					local v855, v856, _, v858 = string.find(p156, "<:([%w_]+):(%d+)>", n37)

					if not v855 then
						table.insert(t35, {
							tipo = "texto",
							valor = string.sub(p156, n37)
						})

						break
					end

					if n37 < v855 then
						table.insert(t35, {
							tipo = "texto",
							valor = string.sub(p156, n37, v855 - 1)
						})
					end

					table.insert(t35, {
						tipo = "emoji",
						id = v858
					})
					n37 = v856 + 1
				until not (n37 <= #p156)
			end

			return t35
		end
		local function v859(p157)
			if not FotoTradu or FotoTradu.Image ~= "rbxassetid://72657045512999" then
				return p157
			end

			local ok, result = pcall(function()
				return TraduzirMsg(p157)
			end)
			local v862 = ok and result or p157

			return v862
		end

		local v863 = v852(v851)

		for _, v in ipairs(v863) do
			if v.tipo == "texto" then
				v.valor = v859(v.valor)
			end
		end

		local t36 = {}

		for _, v in ipairs(v863) do
			if v.tipo == "emoji" then
				local id = v.id
				local v870 = "YouTube Music Player/internal/Cache/emoji_" .. id .. ".png"

				if isfile and isfile(v870) then
					t36[id] = getcustomasset(v870)
				else
					local s4 = "rbxassetid://110787075859454"
					local ok, result = pcall(function()
						return game:HttpGet("https://cdn.discordapp.com/emojis/" .. id .. ".png")
					end)

					if ok and result and writefile and pcall(function()
						writefile(v870, result)
					end) and getcustomasset then
						s4 = getcustomasset(v870)
					end

					t36[id] = s4
				end
			end
		end

		local v874 = "YouTube Music Player/internal/Cache/Dc_" .. tostring(p151) .. ".jpg"
		local image = "rbxassetid://106804518898726"

		if isfile and isfile(v874) then
			image = getcustomasset(v874)
		else
			local ok, result = pcall(function()
				return game:HttpGet(p154)
			end)

			if ok and writefile then
				if pcall(function()
					writefile(v874, result)
				end) and getcustomasset then
					image = getcustomasset(v874)
				end
			end
		end

		if not Tela5.Visible or ImageButton.Visible == true then
			NumeroGC()
		end

		local v878 = ChekFinal()
		local Frame2 = Instance.new("Frame")

		Frame2.Size = UDim2.new(0.9, 0, 0, 0)
		Frame2.AutomaticSize = Enum.AutomaticSize.Y
		Frame2.BackgroundTransparency = 1
		Frame2.BorderSizePixel = 0
		Frame2.LayoutOrder = layoutOrder
		Frame2.Parent = ScrollGC

		local UIListLayout = Instance.new("UIListLayout")

		UIListLayout.Parent = Frame2
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 10)

		local ImageLabel = Instance.new("ImageLabel")

		ImageLabel.Size = UDim2.new(0, 40, 0, 40)
		ImageLabel.Position = UDim2.new(0, 4, 0, 4)
		ImageLabel.BackgroundTransparency = 1
		ImageLabel.Image = image
		ImageLabel.Parent = Frame2

		local Frame3 = Instance.new("Frame")

		Frame3.Size = UDim2.new(0, 60, 0, 15)
		Frame3.Position = UDim2.new(0, 47, 0, 12)
		Frame3.Parent = ImageLabel

		local TextLabel = Instance.new("TextLabel")

		TextLabel.Size = UDim2.new(1, 0, 1, 0)
		TextLabel.Position = UDim2.new(0, 0, 0, 0)
		TextLabel.BackgroundTransparency = 1
		TextLabel.Text = p152 or ""
		TextLabel.Font = Enum.Font.SourceSansBold
		TextLabel.TextScaled = true
		TextLabel.Parent = Frame3

		local UIPadding = Instance.new("UIPadding")

		UIPadding.PaddingLeft = UDim.new(0, 1)
		UIPadding.PaddingTop = UDim.new(0, 1)
		UIPadding.PaddingRight = UDim.new(0, 1)
		UIPadding.PaddingBottom = UDim.new(0, 1)
		UIPadding.Parent = TextLabel

		local Frame4 = Instance.new("Frame")

		Frame4.Size = UDim2.new(0, 60, 0, 15)
		Frame4.Position = UDim2.new(0, 112, 0, 12)
		Frame4.BorderSizePixel = 0
		Frame4.Parent = ImageLabel

		local TextLabel2 = Instance.new("TextLabel")

		TextLabel2.Size = UDim2.new(1, -7, 1, 0)
		TextLabel2.Position = UDim2.new(0, 4, 0, 0)
		TextLabel2.BackgroundTransparency = 1
		TextLabel2.Font = Enum.Font.SourceSansBold
		TextLabel2.TextScaled = true
		TextLabel2.Parent = Frame4

		local Frame5 = Instance.new("Frame")

		Frame5.Size = UDim2.new(1, -10, 0, 0)
		Frame5.AutomaticSize = Enum.AutomaticSize.Y
		Frame5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		Frame5.BackgroundTransparency = 0.7
		Frame5.Parent = Frame2

		local UIPadding2 = Instance.new("UIPadding")

		UIPadding2.PaddingLeft = UDim.new(0, 5)
		UIPadding2.PaddingRight = UDim.new(0, 5)
		UIPadding2.PaddingTop = UDim.new(0, 5)
		UIPadding2.PaddingBottom = UDim.new(0, 5)
		UIPadding2.Parent = Frame5

		local ImageButton3 = Instance.new("ImageButton")

		ImageButton3.Size = UDim2.new(0, 17, 0, 17)
		ImageButton3.Position = UDim2.new(0, 177, 0, 12)
		ImageButton3.BorderSizePixel = 0
		ImageButton3.Parent = ImageLabel

		local TextLabel3 = Instance.new("TextLabel")

		TextLabel3.Size = UDim2.new(1, -7, 1, 0)
		TextLabel3.Position = UDim2.new(0, 3, 0, 0)
		TextLabel3.BackgroundTransparency = 1
		TextLabel3.Font = Enum.Font.SourceSansBold
		TextLabel3.TextScaled = true
		TextLabel3.Text = "C"
		TextLabel3.Parent = ImageButton3

		local UIListLayout2 = Instance.new("UIListLayout")

		UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
		UIListLayout2.Wraps = true
		UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout2.Padding = UDim.new(0, 2)
		UIListLayout2.Parent = Frame5

		local UIPadding3 = Instance.new("UIPadding")

		UIPadding3.PaddingLeft = UDim.new(0, 5)
		UIPadding3.PaddingTop = UDim.new(0, 5)
		UIPadding3.PaddingRight = UDim.new(0, 5)
		UIPadding3.PaddingBottom = UDim.new(0, 5)
		UIPadding3.Parent = Frame5
		ImageButton3.MouseButton1Click:Connect(function()
			v132(Traducao.TextoCopiado, p155, 5)
			YmpClipboard(p155)
		end)

		local function v893(p158)
			if p158 == "" then
				return
			end

			local TextLabel4 = Instance.new("TextLabel")

			TextLabel4.BackgroundTransparency = 1
			TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel4.Font = Enum.Font.SourceSansBold
			TextLabel4.TextSize = 14
			TextLabel4.TextWrapped = true
			TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
			TextLabel4.TextYAlignment = Enum.TextYAlignment.Top
			TextLabel4.Text = p158

			local textSize = game:GetService("TextService"):GetTextSize(p158, 16, Enum.Font.SourceSansBold, Vector2.new(170, math.huge))

			TextLabel4.Size = UDim2.new(0, math.min(textSize.X, 170), 0, math.max(textSize.Y, 21))
			TextLabel4.Parent = Frame5
		end
		local function v896(p159)
			local ImageLabel2 = Instance.new("ImageLabel")

			ImageLabel2.Size = UDim2.new(0, 21, 0, 21)
			ImageLabel2.BackgroundTransparency = 1
			ImageLabel2.Image = t36[p159]
			ImageLabel2.Parent = Frame5
		end

		for _, v in ipairs(v863) do
			if v.tipo == "texto" then
				v893(v.valor)
			else
				v896(v.id)
			end
		end

		if p153 == "Mod" then
			TextLabel.TextColor3 = Color3.fromRGB(255, 160, 122)
			Frame3.BackgroundColor3 = Color3.fromRGB(255, 99, 71)
			Frame4.BackgroundColor3 = Color3.fromRGB(255, 99, 71)
			ImageButton3.BackgroundColor3 = Color3.fromRGB(255, 99, 71)
			TextLabel2.Text = "Mod"
			TextLabel2.TextColor3 = Color3.fromRGB(255, 160, 122)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 160, 122)
			Stroke(Frame3, 255, 160, 122, 1)
			Stroke(ImageLabel, 255, 160, 122, 1.5)
			Stroke(Frame4, 255, 160, 122, 1)
			Stroke(ImageButton3, 255, 160, 122, 1)
			Stroke(TextLabel, 0, 0, 0, 1)
			Stroke(TextLabel2, 0, 0, 0, 1)
			Stroke(TextLabel3, 0, 0, 0, 1)
		elseif p153 == "Admin" then
			TextLabel.TextColor3 = Color3.fromRGB(220, 20, 60)
			Frame3.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
			Frame4.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
			ImageButton3.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
			TextLabel2.Text = "Admin"
			TextLabel2.TextColor3 = Color3.fromRGB(220, 20, 60)
			TextLabel3.TextColor3 = Color3.fromRGB(220, 20, 60)
			Stroke(Frame3, 220, 20, 60, 1)
			Stroke(ImageLabel, 220, 20, 60, 1)
			Stroke(Frame4, 220, 20, 60, 1)
			Stroke(ImageButton3, 220, 20, 60, 1)
			Stroke(TextLabel, 0, 0, 0, 1)
			Stroke(TextLabel2, 0, 0, 0, 1)
			Stroke(TextLabel3, 0, 0, 0, 1)
		elseif p153 == "Dev" then
			TextLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
			Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
			Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
			ImageButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
			TextLabel2.Text = "Dev"
			TextLabel2.TextColor3 = Color3.fromRGB(255, 215, 0)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 215, 0)
			Stroke(Frame3, 0, 0, 0, 1.5)
			Stroke(ImageLabel, 0, 0, 0, 1.5)
			Stroke(TextLabel, 0, 0, 0, 1)
			Stroke(Frame4, 0, 0, 0, 1.5)
			Stroke(ImageButton3, 0, 0, 0, 1.5)
			Stroke(TextLabel2, 0, 0, 0, 1)
			Stroke(TextLabel3, 0, 0, 0, 1)
		else
			TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			Frame3.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
			Frame4.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
			ImageButton3.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
			TextLabel2.Text = "Discord"
			TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
			TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			Stroke(Frame3, 255, 255, 255, 1)
			Stroke(ImageLabel, 255, 255, 255, 1)
			Stroke(TextLabel, 0, 0, 0, 0.5)
			Stroke(Frame4, 255, 255, 255, 1)
			Stroke(ImageButton3, 255, 255, 255, 1)
			Stroke(TextLabel2, 0, 0, 0, 0.5)
			Stroke(TextLabel3, 0, 0, 0, 0.5)
		end

		Corner(ImageLabel, 30)
		Corner(Frame3, 30)
		Corner(Frame4, 30)
		Corner(ImageButton3, 30)
		Corner(Frame5, 5)
		Stroke(Frame5, 50, 50, 50, 0.2)

		if v878 then
			task.wait()
			ProFinal()
		end
	end

	IndoFinal = function(p160)
		if p160 == nil then
			return
		end

		estadoAtual = p160
		tween2 = v31:Create(FinalGC, tweenInfo3, {
			Position = p160 and uDim23 or uDim22
		})
		tween2:Play()
	end
	ScrollGC:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		local Y = ScrollGC.CanvasPosition.Y
		local v901 = math.max(ScrollGC.AbsoluteCanvasSize.Y - ScrollGC.AbsoluteWindowSize.Y, 0) - Y <= 120

		if v901 ~= u70 then
			u70 = v901
			IndoFinal(v901)
		end
	end)
	FinalGC.MouseButton1Click:Connect(function()
		ProFinal()
	end)
	ScrollGC.ChildAdded:Connect(function()
		local t37 = {}

		EsperandoIMG.Visible = false
		ScrollGC.Visible = true

		for _, child in ipairs(ScrollGC:GetChildren()) do
			if child:IsA("Frame") then
				table.insert(t37, child)
			end
		end

		if #t37 > 30 then
			table.sort(t37, function(p161, p162)
				return p161.LayoutOrder < p162.LayoutOrder
			end)
			task.wait()
			t37[1]:Destroy()
		end
	end)

	local u905 = false
	local u906 = false
	local u907
	local n38 = 0
	local u909 = false
	local auth

	local function v911()
		u905 = false
		u906 = false
		u907 = nil
		n38 = 0
		u909 = false
		auth = nil
		GCLogin.Visible = true
		GCFrame.Visible = false
		u905 = false
		v132(Traducao.Banido, Traducao.TomouBan, 10)
	end
	local function v912()
		u905 = false
		u906 = false
		u907 = nil
		n38 = 0
		u909 = false
		auth = nil
		GCLogin.Visible = true
		GCFrame.Visible = false
		u905 = false
		v132(Traducao.GCerroTitle, Traducao.GCerroText, 10)
	end
	local function v913(p163)
		u905 = p163 == true

		if not u905 then
			if u907 then
				local v914 = u907

				u907 = nil
				pcall(function()
					if v914.Close then
						v914:Close()
					elseif v914.close then
						v914:close()
					end
				end)
			end

			return
		end

		if not WebSocket_ or type(auth) ~= "string" or type("wss://ymp-api.ddns.net/gc") ~= "string" then
			return
		end

		local function v915()
			if not u905 or not WebSocket_ then
				return
			end

			if type(auth) ~= "string" or type("wss://ymp-api.ddns.net/gc") ~= "string" then
				return
			end

			if u906 or u907 then
				return
			end

			u906 = true

			local ok, result = pcall(function()
				local connect = WebSocket_.connect

				connect = connect or WebSocket_.Connect or WebSocket_.new or WebSocket_.New

				if type(connect) == "function" then
					return connect("wss://ymp-api.ddns.net/gc" .. "?auth=" .. auth)
				end

				return nil
			end)

			u906 = false

			if not ok or not result or not u905 then
				if result then
					pcall(function()
						if result.Close then
							result:Close()
						elseif result.close then
							result:close()
						end
					end)
				end

				return
			end

			u907 = result

			if result.OnClose then
				result.OnClose:Connect(function()
					if u907 == result then
						u907 = nil
					end

					n38 = 0
				end)
			end

			local OnMessage = result.OnMessage or result.onmessage or result.MessageReceived

			if OnMessage then
				OnMessage:Connect(function(p164)
					if not u905 or type(p164) ~= "string" then
						return
					end

					if p164:sub(1, 6) == "banned" then
						p164:match("banned:%s*(%S*)")
						v911()

						return
					end

					if p164:sub(1, 6) == "warned" then
						v818(p164:match("reason:%s*(.+)") or "")

						return
					end

					if p164:sub(1, 6) == "system" then
						local match = p164:match("message:%s*(.+)")

						if match then
							v821("ymp", "a", match, "0")
							v132(Traducao.Sistema, match, 15)
						else
							local match2 = p164:match("system\n(.+)")

							if match2 then
								v821("ymp", "a", match2, "0")
							end
						end

						return
					end

					if p164:sub(1, 7) ~= "discord" then
						local match = p164:match("UserId:%s*(%d+)")
						local match2 = p164:match("id:%s*(%S+)")
						local match3 = p164:match("message:%s*(.+)")
						local match4 = p164:match("msgid:%s*(%d+)")

						if match and match2 and match3 then
							v821(match, match2, match3, match4)
						end

						return
					end

					local match = p164:match("id:%s*([^\n]+)")
					local match2 = p164:match("name:%s*([^\n]+)")
					local match3 = p164:match("rank:%s*([^\n]+)")
					local match4 = p164:match("image:%s*([^\n]*)")
					local match5 = p164:match("message:%s*(.+)")

					if match and match2 and match3 and match5 then
						v850(match, match2, match3, match4 ~= "" and match4 or nil, match5)
					end
				end)
			end
		end

		if not u909 then
			u909 = true
			task.spawn(function()
				while task.wait(2) do
					if u905 and WebSocket_ and not u906 and not u907 and not (os.clock() - n38 < 3) then
						n38 = os.clock()
						v915()
					end
				end
			end)
		end

		v915()
	end
	local function v931(p165)
		GCVerifyButton.Active = false
		GCVerifyButton.Text = "..."

		local ok = pcall(function()
			local v933 = YmpRequest({
				Url = "https://ymp-api.ddns.net/verify",
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json"
				},
				Body = game:GetService("HttpService"):JSONEncode({
					userid = tostring(p165)
				})
			})

			if not v933 or type(v933.Body) ~= "string" then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro5, 10)

				return
			end

			local Body = v933.Body

			if string.find(string.lower(Body), "too many request") then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro2, 10)

				return
			end

			local ok, result = pcall(function()
				return game:GetService("HttpService"):JSONDecode(Body)
			end)

			if not ok or type(result) ~= "table" then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro5, 10)

				return
			end

			local v937 = type(result.error) == "string" and string.lower(result.error) or ""

			if v937 == "invalid userid" then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro0, 10)
			elseif v937 == "this account is banned" then
				v132(Traducao.VerifyErroTitle, Traducao.TomouBan, 10)
			elseif v937 == "this account does not belong to you" then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro3, 10)
			elseif v937 == "failed to complete the verification" then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro4, 10)
			elseif v937 == "an error occurred in the api" then
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro5, 10)
			elseif result.success == true and type(result.auth) == "string" then
				if #result.auth == 32 then
					auth = result.auth
					GCLogin.Visible = false
					GCFrame.Visible = true
					v132(Traducao.VerifyOkTitle, Traducao.VerifyOkText, 10)
					v913(true)
				else
					v132(Traducao.VerifyErroTitle, Traducao.VerifyErro5, 10)
				end
			else
				v132(Traducao.VerifyErroTitle, Traducao.VerifyErro5, 10)

				return
			end
		end)

		GCVerifyButton.Active = true
		GCVerifyButton.Text = Traducao.Verificar

		if not ok then
			v132(Traducao.VerifyErroTitle, Traducao.VerifyErro5, 10)
		end
	end

	Joingrupo = function(p166)
		Frame.Visible = false

		local ok, result = pcall(function()
			return v35:PromptJoinAsync(tonumber(p166))
		end)

		Frame.Visible = true

		if not ok then
			v132(Traducao.VerifyErroTitle, Traducao.GrupoErro1, 10)

			return
		end

		if result == Enum.GroupMembershipStatus.JoinRequestPending then
			v931(v27.LocalPlayer.UserId)
		elseif result == Enum.GroupMembershipStatus.Joined then
			v132(Traducao.VerifyErroTitle, Traducao.GrupoErro1, 10)
		elseif result == Enum.GroupMembershipStatus.AlreadyMember then
			v132(Traducao.VerifyErroTitle, Traducao.GrupoErro2, 10)
		else
			v132(Traducao.VerifyErroTitle, Traducao.GrupoErro1, 10)
		end
	end
	GCVerifyButton.MouseButton1Click:Connect(function()
		if not GCVerifyButton.Active then
			return
		end

		Joingrupo(33315954)
	end)

	local function v940(p167)
		if not p167 or p167 == "" then
			return
		end

		if not CheckRequest() then
			return
		end

		if not auth then
			return
		end

		local v941 = YmpRequest({
			Url = "https://ymp-api.ddns.net/sendgc",
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json"
			},
			Body = v25:JSONEncode({
				auth = auth,
				msg = p167
			})
		})

		if v941 and v941.Body then
			local ok, result = pcall(function()
				return v25:JSONDecode(v941.Body)
			end)

			if ok and type(result) == "table" then
				if result.error == "invalid authentication" then
					v912()

					return v941
				end

				if result.error == "banned" then
					v911()

					return v941
				end

				if result.error == "long" then
					v132(Traducao.GCerroTitle, Traducao.GcErroText2, 10)

					return v941
				end
			end
		end

		return v941
	end

	SendGC.MouseButton1Click:Connect(function()
		if Aviao.ImageTransparency ~= 0 then
			return
		end

		if GCBox.Text and GCBox.Text ~= "" then
			GCBox.Text = ""
			Aviao.ImageTransparency = 0.7
			v940(GCBox.Text)
			task.wait(3)
			Aviao.ImageTransparency = 0
		end
	end)
	GCBox.FocusLost:Connect(function()
		local match = GCBox.Text:gsub("[\r\n]", ""):match("^%s*(.-)%s*$")

		if match == "" then
			GCBox.Text = ""

			return
		end

		if #match > 200 then
			match = match:sub(1, 200)
		end

		GCBox.Text = match
	end)
	Regras.MouseButton1Click:Connect(function()
		v132(Traducao.RegrasTi, Traducao.Regras, 10)
	end)
	NotificarGC.MouseButton1Click:Connect(function()
		if Sino.Image == "rbxassetid://115374069603142" then
			Sino.Image = "rbxassetid://89973491623305"
			v132(Traducao.GCmudo, Traducao.GCmudoTexto, 6)
			u73 = true
		else
			Sino.Image = "rbxassetid://115374069603142"
			v132(Traducao.GCunmudo, Traducao.GCunmudoTexto, 6)
			u73 = false
		end
	end)
	Denunciar.MouseButton1Click:Connect(function()
		if not Denunciar.Active then
			return
		end

		v813(REPORT_ID)
	end)
end

MotivoBox.FocusLost:Connect(function()
	local match = MotivoBox.Text:match("^%s*(.-)%s*$")

	if match == "" then
		MotivoBox.Text = ""
		REPORT_MOTIVO = nil
	else
		REPORT_MOTIVO = match
	end
end)
CancelarReport.MouseButton1Click:Connect(function()
	if not CancelarReport.Active then
		return
	end

	REPORT_ID = nil
	REPORT_MOTIVO = nil
	TextoReportFrame.Text = ""
	MotivoBox.Text = ""
	FotoReport.Image = ""
	ReportFrame.Visible = false
	Frame.Visible = true
end)

do
	CloseWarn.MouseButton1Click:Connect(function()
		if CloseWarn.BackgroundTransparency ~= 0 then
			return
		end

		Warn.Visible = false
		BlurEffect.Size = 0
		ImageButton.Visible = true
		v131("88442833509532")
	end)
end

Traduzir.MouseButton1Click:Connect(function()
	if FotoTradu.Image == "rbxassetid://84867288877251" then
		FotoTradu.Image = "rbxassetid://72657045512999"
		v132(Traducao.TraducaoSystem, Traducao.TraduOn, 5)
	else
		FotoTradu.Image = "rbxassetid://84867288877251"
		v132(Traducao.TraducaoSystem, Traducao.TraduOff, 5)
	end
end)

do
	Priv1.MouseButton1Click:Connect(function()
		v132(Traducao.PP, Traducao.SobrePri1, 8)
	end)
end

do
	Priv2.MouseButton1Click:Connect(function()
		v132(Traducao.PP, Traducao.SobrePri2, 8)
	end)
end

do
	Priv3.MouseButton1Click:Connect(function()
		v132(Traducao.PP, Traducao.SobrePri3, 8)
	end)
end

Priv4.MouseButton1Click:Connect(function()
	v132(Traducao.PP, Traducao.SobrePri4, 8)
end)

do
	Priv5.MouseButton1Click:Connect(function()
		v132(Traducao.PP, Traducao.SobrePri5, 8)
	end)
end

do
	Priv6.MouseButton1Click:Connect(function()
		v132(Traducao.PP, Traducao.SobrePri6, 8)
	end)
end

do
	local function v946()
		pcall(function()
			game:GetService("Players").LocalPlayer:Kick("[Sussy Activity]\nPlease do not attempt to crack the script!")
		end)
		pcall(function()
			game:GetService("Players").LocalPlayer:Remove()
		end)
		pcall(function()
			game:GetService("Players").LocalPlayer:Destroy()
		end)
		pcall(function()
			game:GetService("Players").LocalPlayer.Parent = nil
		end)
		task.wait(2)

		while true do
		end
	end

	LockedUIS = {
		Video,
		ImageButton2,
		PremiumOnFrame
	}

	for _, v in ipairs(LockedUIS) do
		if v:IsA("GuiObject") then
			v:GetPropertyChangedSignal("Visible"):Connect(function()
				if v.Visible == true and u191 == false then
					v946()
				end
			end)
		end
	end
end

SetKey = function(p168)
	task.spawn(function()
		table.insert(t7, function()
			local ok, result = pcall(function()
				return v25:JSONDecode(readfile("YouTube Music Player/Internal/Data.json"))
			end)
			local v951 = ok and result

			if not v951 then
				v951 = { {
					Key = "",
					Favorites = t6 or {}
				} }
			end

			local v952 = v951

			v952[1] = v952[1] or {
				Key = "",
				Favorites = {}
			}
			v952[1].Key = p168 or ""
			pcall(function()
				writefile("YouTube Music Player/Internal/Data.json", v25:JSONEncode(v952))
			end)
		end)
		processQueue()
	end)
end

local function v953()
	if u191 == true then
		return
	end

	u191 = true
	KeyFrame.Visible = false
	GetKey.Visible = false
	PremiumOkTexto.Text = "<font color=\"rgb(255,255,255)\">" .. Traducao.VocePremium .. "</font>\n<font color=\"rgb(192,192,192)\">" .. Traducao.VocePremiumTexto .. "</font>"
	PremiumOnFrame.Visible = true
	ImageButton2.Parent = ScreenGui
	Video.Parent = Tela2
	BotaoMp4.BackgroundTransparency = 0
	NomeMp4.TextColor3 = Color3.fromRGB(154, 205, 50)
	BotaoMp4.AutoButtonColor = true
	AplicarFiltro.BackgroundTransparency = 0
	RemoverFiltro.BackgroundTransparency = 0
	NomeAplicarFiltro.TextColor3 = Color3.fromRGB(154, 205, 50)
	NomeRemoverFiltro.TextColor3 = Color3.fromRGB(178, 34, 34)
	AplicarFiltro.AutoButtonColor = true
	RemoverFiltro.AutoButtonColor = true
	PesquisarBox.PlaceholderText = Traducao.Pesquisar2
	ImageButton.Image = "rbxassetid://76673896881913"
	v132(Traducao.VocePremium, Traducao.VocePremiumTexto, 15)
	ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	Stroke(ImageButton, 255, 215, 0, 3)

	for _, child in ipairs(ScrollPagina:GetChildren()) do
		if child:IsA("ImageButton") and child.Name ~= "1" then
			child.BackgroundTransparency = 0

			local TextLabel = child:FindFirstChildOfClass("TextLabel")

			if TextLabel then
				TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			end
		end
	end

	for _, v in ipairs(scrolls) do
		for _, child in ipairs(v:GetChildren()) do
			if child:IsA("ImageButton") and not child:GetAttribute("Privado") then
				local match = child.Name:match(":(.+)$")

				child.Name:match("^(.-):")

				local tag = child:FindFirstChild("tag")
				local ImageLabel = child:FindFirstChildWhichIsA("ImageLabel")

				if match and tag and ImageLabel and (match == "Video" or match == "Roblox") then
					child.BackgroundTransparency = 0
					ImageLabel.BackgroundTransparency = 0
					ImageLabel.ImageTransparency = 0
					tag.TextColor3 = Color3.fromRGB(255, 255, 255)
				end
			end
		end
	end
end

Token = nil

local function v964()
	pcall(function()
		local function v965(p169, p170)
			local v966 = p170 or {}
			local kind = typeof(p169)

			if kind == "nil" then
				return "nil"
			end

			if kind == "string" then
				return p169
			end

			if kind ~= "number" then
				if kind == "boolean" then
					if p169 then
						return "true"
					end

					return "false"
				end

				if kind == "table" then
					if v966[p169] then
						return "{cycle}"
					end

					v966[p169] = true

					local t38 = {}

					for k, v in pairs(p169) do
						table.insert(t38, "[" .. v965(k, v966) .. "]=" .. v965(v, v966))
					end

					return "{ " .. table.concat(t38, ", ") .. " }"
				end

				return "<" .. kind .. ">"
			end

			if p169 ~= p169 then
				return "nan"
			end

			local v971 = p169
			local s5 = ""

			if v971 < 0 then
				s5 = "-"
				v971 = -v971
			end

			local v973 = math.floor(v971)
			local v974 = v971 - v973
			local s6 = ""

			repeat
				s6 = string.char(48 + v973 % 10) .. s6
				v973 = math.floor(v973 / 10)
			until v973 == 0

			if v974 > 0 then
				s6 ..= "."

				local n39 = 0

				while v974 > 0 and n39 < 6 do
					local v977 = v974 * 10
					local v978 = math.floor(v977)

					s6 ..= string.char(48 + v978)
					v974 = v977 - v978
					n39 += 1
				end
			end

			return s5 .. s6
		end

		local n40 = 2166136261
		local s7 = ""
		local v981 = v25:GenerateGUID(false) .. v25:GenerateGUID(false) .. game.JobId .. tick() .. os.clock() .. os.time() .. os.date("%Y%m%d%H%M%S") .. math.random() .. v965({})

		for i = 1, #v981 do
			local v983 = string.byte(v981, i)
			local v984 = bit32.bxor(n40, v983) * 16777619 % 4294967296

			n40 = bit32.bxor(v984, bit32.rshift(v984, 13)) * 2246822519 % 4294967296
		end

		math.randomseed(n40)

		local n41 = 1

		while true do
			local v986 = math.random(1, 62)

			s7 ..= string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789", v986, v986)

			local v987 = bit32.bxor(n40, v986 * n41) * 3266489917 % 4294967296

			n40 = bit32.bxor(v987, bit32.lshift(v987, 11))

			if #s7 > 10 and bit32.band(n40, 3) == 0 then
				local v988 = math.floor(#s7 / 2)
				local v989 = string.sub(s7, 1, v988)

				s7 = string.sub(s7, v988 + 1) .. v989
			end

			if #s7 > 15 and bit32.band(n40, 7) == 1 then
				local s8 = ""

				for i = #s7, 1, -1 do
					s8 ..= string.sub(s7, i, i)
				end

				s7 = s8
			end

			local v992 = bit32.band(n40, 15)

			if (not (#s7 > 110) or v992 ~= 0) and not (#s7 > 111) then
				n41 += 1

				continue
			end

			break
		end

		Token = s7
	end)
end
local function v993(p171)
	local t39 = {
		bit32.bxor,
		bit32.lrotate,
		string.byte,
		string.format,
		tostring
	}

	if typeof(ishooked) == "function" and typeof(restorefunction) == "function" then
		local ok, result = pcall(ishooked, ishooked)

		if ok and result then
			pcall(restorefunction, ishooked)
		end

		local ishooked_ = ishooked

		for _, v in ipairs(t39) do
			local ok2, result2 = pcall(ishooked_, v)

			if not ok2 or result2 then
				return
			end
		end
	end

	if p171 == (function(p172)
		local v1002 = tostring(p172 or "nil")
		local n42 = 2246822507
		local n43 = 3266489909
		local n44 = 2146245185

		for i = 1, #v1002 do
			local v1007 = string.byte(v1002, i)

			n42 = (bit32.lrotate(bit32.bxor(n42, v1007 + i), 13) * 5 + 3864292196) % 4294967296
			n43 = (bit32.lrotate(bit32.bxor(n43, n42 + v1007), 17) * 3 + 2246822507) % 4294967296
			n44 = (bit32.lrotate(bit32.bxor(n44, n43 + i), 19) * 7 + 2815685321) % 4294967296
		end

		local v1008 = bit32.bxor(n42, n43, n44, 2674666769)
		local v1009 = string.format("%08x%08x%08x%08x%08x", n42, n43, n44, 2674666769, v1008)

		return (v1009 .. string.reverse(v1009)):sub(1, 40)
	end)(Token) and #Token > 110 then
		v953()
	else
		SetKey("")
	end
end
local function v1010(p173)
	local now = os.clock()
	local u1012 = false
	local s9

	task.spawn(function()
		local v1014 = "https://ymp-api.ddns.net" .. "/check/" .. p173 .. "/" .. YmpHwid() .. "/" .. v25:UrlEncode(Token)
		local ok, result = pcall(function()
			return game:HttpGet(v1014)
		end)

		if not CheckRequest() then
			v132(Traducao.Erro, Traducao.FalhaAoChekar, 10)
			KeyBox.Active = true
			s9 = "error"
			u1012 = true

			return
		end

		if not ok or not result then
			v132(Traducao.Erro, Traducao.FalhaAoChekar, 10)
			KeyBox.Active = true
			s9 = "error"
			u1012 = true

			return
		end

		local v1017 = string.lower(result)

		if string.find(v1017, "request denied") then
			s9 = "invalid"
			u1012 = true

			return
		end

		if string.find(v1017, "too many request") then
			s9 = "too"
			u1012 = true

			return
		end

		if string.find(v1017, "already registered") then
			s9 = "already"
			u1012 = true

			return
		end

		local v1018 = string.match(result, "Ok:%s*(.+)")

		if not v1018 then
			s9 = "error"
			u1012 = true

			return
		end

		task.wait(1)
		v993(v1018)
		SetKey(p173)
		s9 = "ok"
		u1012 = true
	end)

	while true do
		if not u1012 then
			if not (os.clock() - now > 10) then
				task.wait()

				continue
			end

			return "error"
		end

		break
	end

	local v1019 = s9 or "error"

	return v1019
end
local function v1020()
	if CACHE_LINK ~= nil then
		YmpClipboard(CACHE_LINK)
		v132(Traducao.LinkCopiado, Traducao.Navegador, 10)

		return CACHE_LINK
	end

	if not CheckRequest() then
		return nil
	end

	local ok, result = pcall(function()
		return game:HttpGet("https://ymp-api.ddns.net" .. "/getkey?hwid=" .. tostring(YmpHwid()))
	end)

	if not ok or not result then
		v132("Premium Key", Traducao.KeyError, 5)

		return nil
	end

	local data2

	pcall(function()
		data2 = game:GetService("HttpService"):JSONDecode(result)
	end)

	if not data2 or not data2.success or not data2.url then
		v132("Premium Key", Traducao.KeyError, 5)

		return nil
	end

	CACHE_LINK = data2.url
	YmpClipboard(CACHE_LINK)
	v132(Traducao.LinkCopiado, Traducao.Navegador, 10)

	return CACHE_LINK
end

SetaES.MouseButton1Click:Connect(function()
	if GetKey.BackgroundColor3 == Color3.fromRGB(47, 79, 79) then
		GetKey.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
		SetaES.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
		SetaDI.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
		GetKeyTexto.Text = Traducao.Robux
		GetKeyTexto.TextColor3 = Color3.fromRGB(255, 255, 153)
	elseif GetKey.BackgroundColor3 == Color3.fromRGB(255, 215, 0) then
		GetKey.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
		SetaES.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
		SetaDI.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
		GetKeyTexto.Text = Traducao.Link
		GetKeyTexto.TextColor3 = Color3.fromRGB(70, 130, 180)
	end
end)
SetaDI.MouseButton1Click:Connect(function()
	if GetKey.BackgroundColor3 == Color3.fromRGB(47, 79, 79) then
		GetKey.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
		SetaES.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
		SetaDI.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
		GetKeyTexto.Text = Traducao.Robux
		GetKeyTexto.TextColor3 = Color3.fromRGB(255, 255, 153)
	elseif GetKey.BackgroundColor3 == Color3.fromRGB(255, 215, 0) then
		GetKey.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
		SetaES.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
		SetaDI.BackgroundColor3 = Color3.fromRGB(47, 79, 79)
		GetKeyTexto.Text = Traducao.Link
		GetKeyTexto.TextColor3 = Color3.fromRGB(70, 130, 180)
	end
end)

local function v1024(p174)
	v132("Premium Key", p174, 5)
	KeyBox.Active = false
	KeyBox.TextColor3 = Color3.fromRGB(255, 0, 0)
	KeyBox.Text = p174
	task.wait(2)
	KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	KeyBox.Text = ""
	KeyBox.Active = true
end
local function v1025()
	if KEY_ATUAL and KEY_ATUAL ~= "" then
		KeyBox.Active = false
		v964()

		if not KEY_ATUAL:match("^KEY_") then
			if not KEY_ATUAL:match("^FREE_") then
				v1024(Traducao.KeyInvalida)
				SetKey("")

				return
			end
		end

		local v1026 = v1010(KEY_ATUAL)

		if v1026 == true then
			return
		end

		if v1026 == "invalid" then
			v1024(Traducao.KeyInvalida)
			SetKey("")
		elseif v1026 == "error" then
			v1024(Traducao.KeyErro)
		elseif v1026 == "already" then
			v1024(Traducao.JaTemKey)
		elseif v1026 == "too" then
			v1024(Traducao.RateLi)
		end
	end
end

KeyBox.FocusLost:Connect(function()
	if KeyBox.Active and KeyBox.Text then
		local match = KeyBox.Text:match("^%s*(.-)%s*$")

		if match == "" then
			KeyBox.Text = ""

			return
		end

		KEY_ATUAL = match
		v1025()
	end
end)
GetKey.MouseButton1Click:Connect(function()
	if GetKey.BackgroundColor3 == Color3.fromRGB(255, 215, 0) then
		v132(Traducao.LinkCopiado, "https://www.roblox.com/games/113089627618447/CHAOTIC-Purchase", 8)
		YmpClipboard("https://www.roblox.com/games/113089627618447/CHAOTIC-Purchase")
	elseif GetKey.BackgroundColor3 == Color3.fromRGB(47, 79, 79) then
		v1020()
	end
end)
uiScale = Frame:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", Frame)

do
	Resize = function()
		local ViewportSize = CurrentCamera.ViewportSize

		uiScale.Scale = math.min(ViewportSize.X * 0.8 / (Frame.AbsoluteSize.X / uiScale.Scale), ViewportSize.Y * 0.8 / (Frame.AbsoluteSize.Y / uiScale.Scale), 1)
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		task.defer(function()
			if u53 then
				return
			end

			local v1029 = MiniVideo_

			if v1029 then
				if v1029.TimeLength > 0 then
					setProgress(v1029.TimePosition / v1029.TimeLength)
				end
			end
		end)
	end
end

ResizeJa = function()
	ImageButton.AnchorPoint = Vector2.new(0.5, 0)
	ImageButton.Position = UDim2.new(0.5, 0, 0, 20)
end
ResizeMiniPlayer = function()
	local ViewportSize = CurrentCamera.ViewportSize

	if ViewportSize.Y > ViewportSize.X then
		uDim2 = UDim2.new(0.45, 0, 0.1, 0)
	else
		uDim2 = UDim2.new(0.27, 0, 0.37, 0)
	end

	local uDim24

	if u59 then
		uDim24 = UDim2.new(uDim2.X.Scale * 1.4, 0, uDim2.Y.Scale * 1.4, 0)
	else
		uDim24 = uDim2
	end

	ImageButton2.Size = uDim24
	ImageButton2.Position = UDim2.new(1, -20, 1, -20)
end
CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
	Resize()
	ResizeJa()
	ResizeMiniPlayer()
end)
Resize()
ResizeJa()
ResizeMiniPlayer()
game:GetService("GuiService").MenuOpened:Connect(function()
	if u37 or not Frame.Visible then
		return
	end

	Frame.Visible = false
	ImageButton.Visible = true
end)
v30.MessageOut:Connect(function(p175)
	if type(p175) ~= "string" then
		return
	end

	local v1032 = p175:lower():gsub("%s+", "")

	if v1032:match("^failedtoloadrbxasset://.+%.mp3$") or v1032:match("^failedtoloadrbxasset://.+%.webm$") then
		v132(Traducao.MidiaErro, Traducao.MidiaErroMsg, 10)
	end
end)
Corner(Frame, 5)
Corner(ImageButton, 30)
Corner(ContadorJA, 30)
Corner(ContadorJABO, 30)
Corner(Titulo, 30)
Corner(Mutar, 30)
Corner(BotaoFechar, 22)
Corner(Welcome, 5)
Corner(Navegacao, 5)
Corner(Playlist, 5)
Corner(TituloNave, 32)
Corner(FotoNave, 32)
Corner(TituloPlayL, 32)
Corner(FotoPlayL, 32)
Corner(Botao1, 5)
Corner(Botao2, 5)
Corner(Botao3, 5)
Corner(Botao4, 5)
Corner(Botao5, 5)
Corner(Botao6, 5)
Corner(Icone1, 5)
Corner(Icone2, 5)
Corner(Icone3, 5)
Corner(Icone4, 5)
Corner(Icone5, 5)
Corner(Icone6, 5)
Corner(EsquerdaPL, 5)
Corner(FrameAbaPL, 5)
Corner(DireitaPL, 5)
Corner(ErroPL, 5)
Corner(Dev, 5)
Corner(FotoDev, 50)
Corner(Social, 5)
Corner(SocialTitulo, 5)
Corner(You, 32)
Corner(IconeYou, 32)
Corner(Discord, 32)
Corner(IconeDiscord, 32)
Corner(Musica, 5)
Corner(Video, 5)
Corner(TempoAtual, 5)
Corner(TempoTotal, 5)
Corner(Repetir, 30)
Corner(Novamente, 30)
Corner(Miniplayer, 30)
Corner(BarraProgresso, 30)
Corner(Rastro, 30)
Corner(BolaProgresso, 30)
Corner(MicroBola, 10)
Corner(PlayerInfo, 5)
Corner(FotoAutor, 50)
Corner(Disco, 50)
Corner(Controles, 5)
Corner(Voltar, 40)
Corner(Retroceder, 40)
Corner(Play, 40)
Corner(Adiantar, 40)
Corner(Pular, 40)
Corner(MiniMusica, 10)
Corner(MiniVideo, 10)
Corner(MiniBack, 2, 0)
Corner(MiniRetroceder, 2, 0)
Corner(MiniPlay, 1, 0)
Corner(MiniAvancar, 1, 0)
Corner(MiniSkip, 1, 0)
Corner(TelaCheia, 1, 0)
Corner(FecharMini, 1, 0)
Corner(TituloEqua, 5)
Corner(EquaFrame, 5)
Corner(NoEquaFrame, 5)
Corner(ErroEqua, 5)
Corner(Volume, 5)
Corner(IconeVolume, 5)
Corner(Pitch, 5)
Corner(IconePitch, 5)
Corner(FrequenciaTitulo, 5)
Corner(Graves, 5)
Corner(IconeGraves, 5)
Corner(Medios, 5)
Corner(IconeMedios, 5)
Corner(Agudos, 5)
Corner(IconeAgudos, 5)
Corner(EfeitosTitulo, 5)
Corner(Nenhum, 5)
Corner(IconeNenhum, 5)
Corner(Reverb, 5)
Corner(IconeReverb, 5)
Corner(Echo, 5)
Corner(IconeEcho, 5)
Corner(Distortion, 5)
Corner(IconeDistortion, 5)
Corner(Chorus, 5)
Corner(IconeChorus, 5)
Corner(Flanger, 5)
Corner(IconeFlanger, 5)
Corner(Tremolo, 5)
Corner(IconeTremolo, 5)
Corner(Compressor, 5)
Corner(IconeCompressor, 5)
Corner(Radio, 5)
Corner(IconeRadio, 5)
Corner(Cinema, 5)
Corner(IconeCinema, 5)
Corner(Underwater, 5)
Corner(IconeUnderwater, 5)
Corner(Kid, 5)
Corner(IconeKid, 5)
Corner(Robot, 5)
Corner(IconeRobot, 5)
Corner(Slowed, 5)
Corner(IconeSlowed, 5)
Corner(ResetarEqua, 5)
Corner(Pesquisa, 5)
Corner(Lupa, 5)
Corner(Filtro, 5)
Corner(DownloadFrame, 5)
Corner(PaginaFrame, 5)
Corner(PaginaEsperandoFrame, 5)
Corner(PaginaEsperandoIcon, 5)
Corner(SemResultadoTexto, 5)
Corner(ErroTexto, 5)
Corner(Tutorial, 30)
Corner(BaixandoTexto, 5)
Corner(DownloadFrameTexto, 5)
Corner(Relevancia, 5)
Corner(DataUpload, 5)
Corner(Duracao, 5)
Corner(IconeRelevancia, 5)
Corner(IconeDataUpload, 5)
Corner(IconeDuracao, 5)
Corner(AplicarFiltro, 5)
Corner(RemoverFiltro, 5)
Corner(Thumbfor, 5)
Corner(Titulofor, 5)
Corner(TituloFiltro, 30)
Corner(TituloFormato, 30)
Corner(BotaoMp3, 5)
Corner(BotaoMp4, 5)
Corner(BotaoCancelar, 5)
Corner(TituloGC, 5)
Corner(GCFrame, 5)
Corner(GCLogin, 5)
Corner(Traduzir, 5)
Corner(SendGC, 5)
Corner(MsgFrame, 5)
Corner(AvisoGC, 30)
Corner(FinalGC, 32)
Corner(TituloPremium, 5)
Corner(Privilegios, 5)
Corner(Priv1, 35)
Corner(Priv2, 35)
Corner(Priv3, 35)
Corner(Priv4, 35)
Corner(Priv5, 35)
Corner(Priv6, 35)
Corner(IconePriv1, 35)
Corner(IconePriv2, 35)
Corner(IconePriv3, 35)
Corner(IconePriv4, 35)
Corner(IconePriv5, 35)
Corner(IconePriv6, 35)
Corner(PremiumOnFrame, 5)
Corner(PremiumOkTexto, 5)
Corner(KeyFrame, 5)
Corner(SendKey, 5)
Corner(GetKey, 5)
Corner(SetaES, 5)
Corner(SetaDI, 5)
Corner(ReportFrame, 5)
Corner(TituloReportFrame, 30)
Corner(TextoReportFrameFrame, 5)
Corner(Motivo, 5)
Corner(CancelarReport, 7)
Corner(FotoReport, 50)
Corner(Denunciar, 7)
Corner(Warn, 5)
Corner(TituloWarn, 30)
Corner(TextoWarnFrame, 5)
Corner(CloseWarn, 7)
Corner(GCVerifyButton, 5)
Corner(SobreVerifyFrame, 5)
Stroke(Frame, 255, 0, 0, 5)
Stroke(ImageButton, 255, 255, 255, 3)
Stroke(ContadorJA, 255, 255, 255, 1)
Stroke(ContadorJANU, 255, 255, 255, 0.5)
Stroke(ContadorJABO, 255, 255, 255, 1)
Stroke(ContadorJANUBO, 255, 255, 255, 0.5)
Stroke(Mutar, 255, 255, 255, 1)
Stroke(BotaoFechar, 255, 255, 255, 1)
Stroke(Titulo, 50, 50, 50, 1.5)
Stroke(TextoTitulo, 0, 0, 0, 1.5)
Stroke(Welcome, 50, 50, 50, 1.5)
Stroke(NomeWelcome, 255, 255, 255, 1)
Stroke(Navegacao, 50, 50, 50, 1.5)
Stroke(Playlist, 50, 50, 50, 1.5)
Stroke(TituloNave, 255, 255, 255, 1)
Stroke(FotoNave, 255, 255, 255, 1)
Stroke(NomeNave, 255, 255, 255, 1)
Stroke(TituloPlayL, 255, 255, 255, 1)
Stroke(FotoPlayL, 255, 255, 255, 1)
Stroke(NomePlayL, 255, 255, 255, 1)
Stroke(AbaPL, 255, 255, 255, 1)
Stroke(Botao1, 50, 50, 50, 2)
Stroke(Botao2, 50, 50, 50, 2)
Stroke(Botao3, 50, 50, 50, 2)
Stroke(Botao4, 50, 50, 50, 2)
Stroke(Botao5, 255, 0, 0, 2)
Stroke(Botao6, 50, 50, 50, 2)
Stroke(Icone1, 50, 50, 50, 2)
Stroke(Icone2, 50, 50, 50, 2)
Stroke(Icone3, 50, 50, 50, 2)
Stroke(Icone4, 50, 50, 50, 2)
Stroke(Icone5, 255, 0, 0, 2)
Stroke(Icone6, 50, 50, 50, 2)
Stroke(Nome1, 0, 0, 0, 1.5)
Stroke(Nome2, 0, 0, 0, 1.5)
Stroke(Nome3, 0, 0, 0, 1.5)
Stroke(Nome4, 0, 0, 0, 1.5)
Stroke(Nome6, 0, 0, 0, 1.5)
Stroke(EsquerdaPL, 255, 255, 255, 1)
Stroke(FrameAbaPL, 255, 255, 255, 1)
Stroke(DireitaPL, 255, 255, 255, 1)
Stroke(Dev, 50, 50, 50, 1.5)
Stroke(FotoDev, 178, 34, 34, 1.5)
Stroke(TextoDev, 0, 0, 0, 2)
Stroke(Social, 50, 50, 50, 1.5)
Stroke(SocialTitulo, 50, 50, 50, 1.5)
Stroke(SocialTexto, 0, 0, 0, 2)
Stroke(Discord, 0, 0, 0, 1.5)
Stroke(IconeDiscord, 0, 0, 0, 1.5)
Stroke(TextoDiscord, 0, 0, 0, 1.5)
Stroke(You, 255, 255, 255, 1.5)
Stroke(IconeYou, 255, 255, 255, 1.5)
Stroke(TextoYou, 0, 0, 0, 1.5)
Stroke(Musica, 50, 50, 50, 1.5)
Stroke(Video, 50, 50, 50, 1.5)
Stroke(TempoAtual, 50, 50, 50, 1)
Stroke(TempoTotal, 50, 50, 50, 1)
Stroke(Repetir, 50, 50, 50, 1)
Stroke(Novamente, 50, 50, 50, 1)
Stroke(Miniplayer, 50, 50, 50, 1)
Stroke(BolaProgresso, 255, 255, 255, 1)
Stroke(BarraProgresso, 50, 50, 50, 1.5)
Stroke(PlayerInfo, 50, 50, 50, 1.5)
Stroke(FotoAutor, 178, 34, 34, 1.5)
Stroke(Disco, 178, 34, 34, 1.5)
Stroke(Controles, 178, 34, 34, 1.5)
Stroke(Voltar, 255, 255, 255, 1)
Stroke(Retroceder, 255, 255, 255, 1)
Stroke(Play, 255, 255, 255, 1)
Stroke(Adiantar, 255, 255, 255, 1)
Stroke(Pular, 255, 255, 255, 1)
Stroke(TituloMusica, 0, 0, 0, 1)
Stroke(MiniMusica, 255, 255, 255, 1, 0.5)
Stroke(MiniVideo, 255, 255, 255, 1, 0.5)
Stroke(TituloEqua, 50, 50, 50, 1.5)
Stroke(NomeEqua, 255, 255, 255, 1)
Stroke(EquaFrame, 50, 50, 50, 1.5)
Stroke(NoEquaFrame, 50, 50, 50, 1.5)
Stroke(Volume, 50, 50, 50, 2)
Stroke(IconeVolume, 50, 50, 50, 2)
Stroke(VolumeBox, 0, 0, 0, 1)
Stroke(Pitch, 50, 50, 50, 2)
Stroke(IconePitch, 50, 50, 50, 2)
Stroke(PitchBox, 0, 0, 0, 1)
Stroke(FrequenciaTitulo, 50, 50, 50, 2)
Stroke(TextoFrenquencia, 255, 255, 255, 0.4)
Stroke(Graves, 50, 50, 50, 2)
Stroke(IconeGraves, 50, 50, 50, 2)
Stroke(GravesBox, 0, 0, 0, 1)
Stroke(Medios, 50, 50, 50, 2)
Stroke(IconeMedios, 50, 50, 50, 2)
Stroke(MediosBox, 0, 0, 0, 1)
Stroke(Agudos, 50, 50, 50, 2)
Stroke(IconeAgudos, 50, 50, 50, 2)
Stroke(AgudosBox, 0, 0, 0, 1)
Stroke(EfeitosTitulo, 50, 50, 50, 2)
Stroke(Nenhum, 255, 0, 0, 2)
Stroke(IconeNenhum, 255, 0, 0, 2)
Stroke(NenhumTexto, 0, 0, 0, 1)
Stroke(Reverb, 50, 50, 50, 2)
Stroke(IconeReverb, 50, 50, 50, 2)
Stroke(ReverbTexto, 0, 0, 0, 1)
Stroke(Echo, 50, 50, 50, 2)
Stroke(IconeEcho, 50, 50, 50, 2)
Stroke(EchoTexto, 0, 0, 0, 1)
Stroke(Distortion, 50, 50, 50, 2)
Stroke(IconeDistortion, 50, 50, 50, 2)
Stroke(DistortionTexto, 0, 0, 0, 1)
Stroke(Chorus, 50, 50, 50, 2)
Stroke(IconeChorus, 50, 50, 50, 2)
Stroke(ChorusTexto, 0, 0, 0, 1)
Stroke(Flanger, 50, 50, 50, 2)
Stroke(IconeFlanger, 50, 50, 50, 2)
Stroke(FlangerTexto, 0, 0, 0, 1)
Stroke(Tremolo, 50, 50, 50, 2)
Stroke(IconeTremolo, 50, 50, 50, 2)
Stroke(TremoloTexto, 0, 0, 0, 1)
Stroke(Compressor, 50, 50, 50, 2)
Stroke(IconeCompressor, 50, 50, 50, 2)
Stroke(CompressorTexto, 0, 0, 0, 1)
Stroke(Radio, 50, 50, 50, 2)
Stroke(IconeRadio, 50, 50, 50, 2)
Stroke(RadioTexto, 0, 0, 0, 1)
Stroke(Cinema, 50, 50, 50, 2)
Stroke(IconeCinema, 50, 50, 50, 2)
Stroke(CinemaTexto, 0, 0, 0, 1)
Stroke(Underwater, 50, 50, 50, 2)
Stroke(IconeUnderwater, 50, 50, 50, 2)
Stroke(UnderwaterTexto, 0, 0, 0, 1)
Stroke(Kid, 50, 50, 50, 2)
Stroke(IconeKid, 50, 50, 50, 2)
Stroke(KidTexto, 0, 0, 0, 1)
Stroke(Robot, 50, 50, 50, 2)
Stroke(IconeRobot, 50, 50, 50, 2)
Stroke(RobotTexto, 0, 0, 0, 1)
Stroke(Slowed, 50, 50, 50, 2)
Stroke(IconeSlowed, 50, 50, 50, 2)
Stroke(SlowedTexto, 0, 0, 0, 1)
Stroke(ResetarEqua, 20, 20, 20, 2)
Stroke(ResetarTexto, 255, 255, 255, 1)
Stroke(TextoEfeitos, 255, 255, 255, 0.4)
Stroke(Pesquisa, 50, 50, 50, 1.5)
Stroke(Lupa, 50, 50, 50, 1.5)
Stroke(PesquisarBox, 255, 0, 0, 0.3)
Stroke(Filtro, 50, 50, 50, 2)
Stroke(Tutorial, 50, 50, 50, 1.5)
Stroke(TutoTexto, 255, 255, 255, 0.5)
Stroke(DownloadFrame, 50, 50, 50, 1.5)
Stroke(PaginaFrame, 50, 50, 50, 1.5)
Stroke(PaginaEsperandoFrame, 50, 50, 50, 1.5)
Stroke(PaginaEsperandoIcon, 50, 50, 50, 1.5)
Stroke(Relevancia, 50, 50, 50, 2)
Stroke(DataUpload, 50, 50, 50, 2)
Stroke(Duracao, 50, 50, 50, 2)
Stroke(IconeRelevancia, 50, 50, 50, 2)
Stroke(IconeDataUpload, 50, 50, 50, 2)
Stroke(IconeDuracao, 50, 50, 50, 2)
Stroke(AplicarFiltro, 50, 50, 50, 2)
Stroke(RemoverFiltro, 50, 50, 50, 2)
Stroke(Thumbfor, 50, 50, 50, 1.5)
Stroke(Titulofor, 50, 50, 50, 1.5)
Stroke(BotaoMp3, 50, 50, 50, 1.5)
Stroke(BotaoMp4, 50, 50, 50, 1.5)
Stroke(BotaoCancelar, 50, 50, 50, 1.5)
Stroke(TituloGC, 50, 50, 50, 1.5)
Stroke(NomeGC, 255, 255, 255, 1)
Stroke(GCFrame, 50, 50, 50, 1.5)
Stroke(GCLogin, 50, 50, 50, 1.5)
Stroke(MsgFrame, 50, 50, 50, 1)
Stroke(Traduzir, 50, 50, 50, 1)
Stroke(SendGC, 50, 50, 50, 1)
Stroke(FinalGC, 255, 255, 255, 1)
Stroke(TituloPremium, 50, 50, 50, 1.5)
Stroke(NomePremium, 0, 0, 200, 1)
Stroke(Privilegios, 50, 50, 50, 1.5)
Stroke(Priv1, 0, 0, 0, 2)
Stroke(Priv2, 0, 0, 0, 2)
Stroke(Priv3, 0, 0, 0, 2)
Stroke(Priv4, 0, 0, 0, 2)
Stroke(Priv5, 0, 0, 0, 2)
Stroke(Priv6, 0, 0, 0, 2)
Stroke(IconePriv1, 0, 0, 0, 2)
Stroke(IconePriv2, 0, 0, 0, 2)
Stroke(IconePriv3, 0, 0, 0, 2)
Stroke(IconePriv4, 0, 0, 0, 1.5)
Stroke(IconePriv5, 0, 0, 0, 2)
Stroke(IconePriv6, 0, 0, 0, 2)
Stroke(TextoPriv1, 0, 0, 0, 1)
Stroke(TextoPriv2, 0, 0, 0, 1)
Stroke(TextoPriv3, 0, 0, 0, 1)
Stroke(TextoPriv4, 0, 0, 0, 1)
Stroke(TextoPriv5, 0, 0, 0, 1)
Stroke(TextoPriv6, 0, 0, 0, 1)
Stroke(PremiumOnFrame, 50, 50, 50, 1.5)
Stroke(KeyFrame, 50, 50, 50, 1.5)
Stroke(SendKey, 50, 50, 50, 1.5)
Stroke(KeyBox, 0, 0, 0, 1.5)
Stroke(GetKey, 0, 0, 0, 1.5)
Stroke(SetaES, 0, 0, 0, 1.5)
Stroke(SetaDI, 0, 0, 0, 1.5)
Stroke(GetKeyTexto, 0, 0, 0, 1.5)
Stroke(ReportFrame, 255, 0, 0, 5)
Stroke(TituloReportFrame, 50, 50, 50, 1.5)
Stroke(TextoTituloReportFrame, 0, 0, 0, 1.5)
Stroke(TextoReportFrameFrame, 50, 50, 50, 1.5)
Stroke(CancelarReport, 0, 0, 0, 1.5)
Corner(Regras, 30)
Corner(NotificarGC, 30)
Stroke(Motivo, 50, 50, 50, 1)
Stroke(FotoReport, 50, 50, 50, 1.5)
Stroke(Denunciar, 0, 0, 0, 1.5)
Stroke(DenunciarTexto, 0, 0, 0, 1.5)
Stroke(CancelarReportTexto, 0, 0, 0, 1.5)
Stroke(Warn, 255, 0, 0, 5)
Stroke(TituloWarn, 50, 50, 50, 1.5)
Stroke(TextoTituloWarn, 0, 0, 0, 1.5)
Stroke(TextoWarnFrame, 50, 50, 50, 1.5)
Stroke(CloseWarn, 0, 0, 0, 1.5)
Stroke(CloseWarnTexto, 0, 0, 0, 1.5)
Stroke(GCVerifyButton, 0, 0, 0, 1.5)
pcall(function()
	local data2 = v25:JSONDecode(readfile("YouTube Music Player/Internal/Data.json"))

	if data2[1] and data2[1].Key and data2[1].Key ~= "" then
		KEY_ATUAL = data2[1].Key
		KeyBox.Text = KEY_ATUAL
		v1025()
	end
end)
Carregar()
task.wait(0.5)
Frame.Visible = true
