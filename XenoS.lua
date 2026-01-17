-- ================== ==================
getgenv().Key = "e2518d819f9195e19c941e4"
-- ===========================================================

do
    local function _b64(d)
        local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
        d=d:gsub('[^'..b..'=]','')
        return (d:gsub('.',function(x)
            if x=='=' then return '' end
            local r,f='',(b:find(x)-1)
            for i=6,1,-1 do
                r=r..(f%2^i-f%2^(i-1)>0 and '1' or '0')
            end
            return r
        end):gsub('%d%d%d?%d?%d?%d?%d?%d?',function(x)
            if #x~=8 then return '' end
            local c=0
            for i=1,8 do
                c=c+(x:sub(i,i)=='1' and 2^(8-i) or 0)
            end
            return string.char(c)
        end))
    end

    local function _s(t)
        local r={}
        for i=1,#t do
            r[i]=string.char(t:byte(i)-1)
        end
        return table.concat(r)
    end

    local function _chk()
        return tostring(getgenv):find("function")
    end

    if not _chk() then return end

    local _KEY=_b64("ZTI1MThkODE5ZjkxOTVlMTljOTQxZTQ=")

    if getgenv().Key~=_KEY then
        game:GetService("Players").LocalPlayer:Kick(_s("Tbjp!Lfz\""))
        return
    end

    local _G=Instance.new(_s("TdqffoHvj"))
    local _T=Instance.new(_s("UfyuMb cfm"))

    local _P=game:GetService(_s("Dp sfHvj")) or
        game:GetService(_s("Qmbzfst")).LocalPlayer:WaitForChild(_s("QmbzfsHvj"))

    _G.Parent=_P
    _G.DisplayOrder=999999999

    _T.Parent=_G
    _T.Size=UDim2.new(1,0,1,0)
    _T.BackgroundTransparency=1
    _T.Text=_s("Dá j!Mð o")
    _T.TextColor3=Color3.fromRGB(255,0,0)
    _T.TextSize=200
    _T.Font=Enum.Font.GothamBlack
    _T.TextStrokeTransparency=0
    _T.ZIndex=999999999

    game:GetService(_s("SvoTfswjdf")).RenderStepped:Connect(function()
        if math.random(1,3)==2 then
            _T.Visible=true
        end
    end)
end