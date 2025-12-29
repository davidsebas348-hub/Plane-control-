if not game:IsLoaded() then game.Loaded:Wait() end

local _P=game:GetService(string.char(80,108,97,121,101,114,115))
local _R=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _U=game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _L=_P.LocalPlayer

local _H

local function _S()
	local c=_L.Character or _L.CharacterAdded:Wait()
	_H=c:WaitForChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
end
_S()
_L.CharacterAdded:Connect(_S)

local _G=Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_G.Name=string.char(77,111,118,101,67,111,110,116,114,111,108,71,117,105)
_G.ResetOnSpawn=false
_G.Parent=game.CoreGui

local _F=Instance.new(string.char(70,114,97,109,101),_G)
_F.Size=UDim2.new(0,300,0,260)
_F.Position=UDim2.new(.5,-150,.55,-130)
_F.BackgroundColor3=Color3.fromRGB(30,30,30)
_F.Active=true
_F.Draggable=true

local _E=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110),_G)
_E.Size=UDim2.new(0,40,0,40)
_E.Position=UDim2.new(1,-50,1,-50)
_E.Text=string.char(45)
_E.BackgroundColor3=Color3.fromRGB(80,80,80)
_E.TextColor3=Color3.new(1,1,1)
_E.TextSize=24
_E.Active=true
_E.Draggable=true

local _LP=_E.Position
local _M=false

_E.InputEnded:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1
	or i.UserInputType==Enum.UserInputType.Touch then
		_LP=_E.Position
	end
end)

local function _B(t,p,c)
	local b=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110),_F)
	b.Text=t
	b.Size=UDim2.new(0,120,0,40)
	b.Position=p
	b.BackgroundColor3=c
	b.TextColor3=Color3.new(1,1,1)
	b.TextSize=16
	return b
end

local _U1=_B(string.char(85,80),UDim2.new(0,90,0,10),Color3.fromRGB(0,170,0))
local _D1=_B(string.char(68,79,87,78),UDim2.new(0,90,0,210),Color3.fromRGB(170,0,0))
local _F1=_B(string.char(70,79,82,87,65,82,68),UDim2.new(0,10,0,80),Color3.fromRGB(0,100,255))
local _B1=_B(string.char(66,65,67,75),UDim2.new(0,170,0,80),Color3.fromRGB(100,100,100))
local _T1=_B(string.char(84,85,82,66,79),UDim2.new(0,90,0,140),Color3.fromRGB(255,140,0))

local _BT={_U1,_D1,_F1,_B1,_T1}
local _CL={
	Color3.fromRGB(0,170,0),
	Color3.fromRGB(170,0,0),
	Color3.fromRGB(0,100,255),
	Color3.fromRGB(100,100,100),
	Color3.fromRGB(255,140,0)
}

local a,b,c,d,e=false,false,false,false,false

local vs=1
local bfs=1
local fs=bfs
local bbs=1
local bs=bbs
local tsb=20
local ts=tsb
local tt=0

_R.RenderStepped:Connect(function()
	if not _H or _M then return end
	local h=_L.Character and _L.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100))
	if h and h.SeatPart then
		local cf=_H.CFrame
		if a then cf+=Vector3.new(0,vs,0) end
		if b then cf-=Vector3.new(0,vs,0) end
		if c then cf+=cf.LookVector*fs end
		if d then cf-=cf.LookVector*bs end
		if e then cf+=cf.LookVector*ts end
		_H.CFrame=cf
	end
end)

task.spawn(function()
	while true do
		task.wait(1)
		if c and not _M then fs+=.5 else fs=bfs end
		if d and not _M then bs+=.5 else bs=bbs end
		if e and not _M then
			tt+=1
			if tt%10==0 then ts*=1.5 end
		else
			ts=tsb
			tt=0
		end
	end
end)

local function _HLD(btn,s,f)
	btn.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1
		or i.UserInputType==Enum.UserInputType.Touch then s() end
	end)
	btn.InputEnded:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1
		or i.UserInputType==Enum.UserInputType.Touch then f() end
	end)
end

_HLD(_U1,function()a=true end,function()a=false end)
_HLD(_D1,function()b=true end,function()b=false end)
_HLD(_F1,function()c=true end,function()c=false end)
_HLD(_B1,function()d=true end,function()d=false end)
_HLD(_T1,function()e=true end,function()e=false end)

_E.MouseButton1Click:Connect(function()
	if _E.Position~=_LP then
		_LP=_E.Position
		return
	end
	_M=not _M
	if _M then
		_F.Visible=false
		for _,x in ipairs(_BT) do
			x.Parent=_G
			x.Active=true
			x.Draggable=true
			x.BackgroundColor3=Color3.fromRGB(120,120,120)
		end
	else
		for i,x in ipairs(_BT) do
			x.Active=false
			x.Draggable=false
			x.BackgroundColor3=_CL[i]
		end
	end
end)
