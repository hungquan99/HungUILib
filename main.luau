--[[
    Hung UI ©️ 2026-2027 @hungquan99
    A VS Code-style UI library for Roblox.
    Based on:
    - Fluent UI by @dawid: https://github.com/dawid-scripts/Fluent
]]--
game:GetService'Lighting'game:GetService'RunService'local a=game:GetService
'Players'.LocalPlayer game:GetService'UserInputService'local b,c,d,e,f,g,h=game:
GetService'TweenService',game:GetService'TextService',game:GetService'Workspace'
.CurrentCamera,a:GetMouse(),game:GetService'HttpService',game:GetService
'RunService',game:GetService'UserInputService'local i,j=not g:IsStudio()and
table.find({Enum.Platform.IOS,Enum.Platform.Android},h:GetPlatform())~=nil,nil
if game.GameId==5750914919 then j=true end local k,l,m=g.RenderStepped,
protectgui or(syn and syn.protect_gui)or function()end,{}do local n=Color3.
fromRGB local o,p={Accent=n(96,205,255),AcrylicMain=n(60,60,60),AcrylicBorder=n(
90,90,90),AcrylicGradient=ColorSequence.new(n(40,40,40),n(40,40,40)),
AcrylicNoise=0.9,TitleBarLine=n(75,75,75),Tab=n(120,120,120),Element=n(120,120,
120),ElementBorder=n(35,35,35),InElementBorder=n(90,90,90),ElementTransparency=
0.87,ToggleSlider=n(120,120,120),ToggleToggled=n(42,42,42),SliderRail=n(120,120,
120),DropdownFrame=n(160,160,160),DropdownHolder=n(45,45,45),DropdownBorder=n(35
,35,35),DropdownOption=n(120,120,120),Keybind=n(120,120,120),Input=n(160,160,160
),InputFocused=n(10,10,10),InputIndicator=n(150,150,150),InputIndicatorFocus=n(
96,205,255),Dialog=n(45,45,45),DialogHolder=n(35,35,35),DialogHolderLine=n(30,30
,30),DialogButton=n(45,45,45),DialogButtonBorder=n(80,80,80),DialogBorder=n(70,
70,70),DialogInput=n(55,55,55),DialogInputLine=n(160,160,160),Text=n(240,240,240
),SubText=n(170,170,170),Hover=n(120,120,120),HoverChange=0.07,TooltipBackground
=n(32,32,32)},{Accent=n(0,103,192),AcrylicMain=n(200,200,200),AcrylicBorder=n(
120,120,120),AcrylicGradient=ColorSequence.new(n(255,255,255),n(255,255,255)),
AcrylicNoise=0.96,TitleBarLine=n(160,160,160),Tab=n(90,90,90),Element=n(255,255,
255),ElementBorder=n(180,180,180),InElementBorder=n(150,150,150),
ElementTransparency=0.65,ToggleSlider=n(40,40,40),ToggleToggled=n(255,255,255),
SliderRail=n(40,40,40),DropdownFrame=n(200,200,200),DropdownHolder=n(240,240,240
),DropdownBorder=n(200,200,200),DropdownOption=n(150,150,150),Keybind=n(120,120,
120),Input=n(200,200,200),InputFocused=n(100,100,100),InputIndicator=n(80,80,80)
,InputIndicatorFocus=n(0,103,192),Dialog=n(255,255,255),DialogHolder=n(240,240,
240),DialogHolderLine=n(228,228,228),DialogButton=n(255,255,255),
DialogButtonBorder=n(190,190,190),DialogBorder=n(140,140,140),DialogInput=n(250,
250,250),DialogInputLine=n(160,160,160),Text=n(0,0,0),SubText=n(40,40,40),Hover=
n(50,50,50),HoverChange=0.16,TooltipBackground=n(250,250,250)}local function 
Make(q,r,s)local t=table.clone(r)t.Name=q t.Accent=s.Accent t.AcrylicMain=s.Side
t.AcrylicBorder=s.WindowBorder or s.Border t.AcrylicGradient=ColorSequence.new(s
.Side,s.Side)t.AcrylicNoise=1 t.TitleBarLine=s.Border t.Text=s.Fg t.SubText=s.
Muted t.InElementBorder=s.InputBorder t.InputIndicatorFocus=s.Accent t.
ToggleToggled=s.OnAccent or n(255,255,255)if s.Element then t.Element=s.Element
end if s.ElementTransparency then t.ElementTransparency=s.ElementTransparency
end if s.ElementBorder then t.ElementBorder=s.ElementBorder end t.DropdownHolder
=s.Widget t.DropdownBorder=s.WidgetBorder t.Dialog=s.Widget t.DialogHolder=s.
Side t.DialogHolderLine=s.Border t.DialogButton=s.Widget t.DialogButtonBorder=s.
InputBorder t.DialogBorder=s.WidgetBorder t.DialogInput=s.Input t.
DialogInputLine=s.Accent t.TooltipBackground=s.Widget t.TitleBarBg=s.Title or s.
Side t.TitleBarFg=s.TitleFg or s.Fg t.CommandCenterBg=s.Command or s.Input t.
CommandCenterBorder=s.CommandBorder or s.InputBorder t.ActivityBarBg=s.Activity
or s.Side t.ActivityFg=s.ActivityFg or s.Fg t.ActivityActiveBorder=s.
ActivityBorder or s.Accent t.ActivityBadge=s.Accent t.SideBarBg=s.Side t.
SideBarHeaderFg=s.SideHeader or s.Muted t.ListActiveSelection=s.Selection t.
ListHover=s.Hover t.FocusBorder=s.Focus or s.Accent t.EditorBg=s.Editor t.
TabBarBg=s.TabBar or s.Side t.TabActiveBg=s.TabActive or s.Editor t.
TabActiveBorderTop=s.TabTop or s.Accent t.TabPillActive=s.Selection t.
BreadcrumbFg=s.Breadcrumb or s.Muted t.StatusBarBg=s.Status or s.Side t.
StatusBarFg=s.StatusFg or s.Muted t.StatusBarHover=s.StatusHover or s.Fg t.
PanelBorder=s.Border t.CloseHover=n(232,17,35)t.TreeIndentGuide=s.Guide or s.
Muted t.ActivityBadgeFg=s.OnAccent or n(255,255,255)t.WidgetBorder=s.
WidgetBorder t.InputBg=s.Input t.InputBorder=s.InputBorder t.ButtonPrimaryBg=s.
Accent t.ButtonPrimaryFg=s.OnAccent or n(255,255,255)t.ButtonSecondaryBg=s.
ButtonSecondary or s.Input t.ButtonSecondaryFg=s.Fg t.ToggleTrackOff=s.ToggleOff
or s.Input t.ToggleKnob=s.Knob or(r==p and n(255,255,255)or n(250,250,250))t.
KbdBg=s.Kbd or s.Input t.KbdBorder=s.KbdBorder or s.InputBorder t.DropdownFrame=
s.Input t.Keybind=s.Kbd or s.Input t.Input=s.Input t.InputFocused=s.Input t.
InputIndicator=s.InputBorder t.SliderRail=s.Rail or s.InputBorder t.
DropdownOption=s.Selection t.SeverityInfo=s.Info or s.Accent t.SeverityWarning=s
.Warning or n(204,167,0)t.SeverityError=s.Error or n(241,76,76)t.SeveritySuccess
=s.Success or n(137,209,133)return t end local q=Color3.fromHex m['Dark Modern']
=Make('Dark Modern',o,{Editor=q'#1F1F1F',Side=q'#181818',Border=q'#2B2B2B',
WindowBorder=q'#3C3C3C',Accent=q'#0078D4',Fg=q'#CCCCCC',Muted=q'#9D9D9D',Input=q
'#313131',InputBorder=q'#3C3C3C',Selection=q'#37373D',Hover=q'#2A2D2E',Widget=q
'#202020',WidgetBorder=q'#454545',Command=q'#2A2A2A',CommandBorder=q'#3C3C3C',
ActivityFg=q'#D7D7D7',StatusFg=q'#9D9D9D',Guide=q'#585858',Info=q'#3794FF'})m[
'Dark+']=Make('Dark+',o,{Editor=q'#1E1E1E',Side=q'#252526',Border=q'#2D2D2D',
WindowBorder=q'#454545',Accent=q'#007ACC',Fg=q'#CCCCCC',Muted=q'#969696',Input=q
'#3C3C3C',InputBorder=q'#464646',Selection=q'#37373D',Hover=q'#2A2D2E',Widget=q
'#252526',WidgetBorder=q'#454545',Title=q'#3C3C3C',Command=q'#333333',
CommandBorder=q'#4A4A4A',Activity=q'#333333',ActivityFg=q'#FFFFFF',
ActivityBorder=q'#FFFFFF',TabBar=q'#252526',TabActive=q'#1E1E1E',TabTop=q
'#1E1E1E',Status=q'#007ACC',StatusFg=q'#FFFFFF',StatusHover=q'#FFFFFF'})m[
'Light Modern']=Make('Light Modern',p,{Editor=q'#FFFFFF',Side=q'#F8F8F8',Border=
q'#E5E5E5',WindowBorder=q'#CECECE',Accent=q'#005FB8',Fg=q'#3B3B3B',Muted=q
'#616161',Input=q'#FFFFFF',InputBorder=q'#CECECE',Selection=q'#E4E6F1',Hover=q
'#F2F2F2',Widget=q'#F8F8F8',WidgetBorder=q'#E5E5E5',Command=q'#F2F2F2',
CommandBorder=q'#E5E5E5',ActivityFg=q'#1F1F1F',StatusFg=q'#3B3B3B',StatusHover=q
'#1F1F1F',Element=q'#EBEBEB',ElementTransparency=0.5,ElementBorder=q'#E5E5E5',
Guide=q'#A9A9A9',ButtonSecondary=q'#E5E5E5',ToggleOff=q'#CECECE',Kbd=q'#F8F8F8',
Warning=q'#BF8803',Error=q'#E51400',Success=q'#388A34'})m['High Contrast']=Make(
'High Contrast',o,{Editor=q'#000000',Side=q'#000000',Border=q'#6FC3DF',Accent=q
'#F38518',OnAccent=q'#000000',Fg=q'#FFFFFF',Muted=q'#D4D4D4',Input=q'#000000',
InputBorder=q'#6FC3DF',Selection=q'#0F4A85',Hover=q'#1A1A1A',Widget=q'#0C141F',
WidgetBorder=q'#6FC3DF',ActivityFg=q'#FFFFFF',ActivityBorder=q'#F38518',TabTop=q
'#F38518',Focus=q'#F38518',StatusFg=q'#FFFFFF',Element=q'#FFFFFF',
ElementTransparency=0.93,ElementBorder=q'#6FC3DF'})m['One Dark']=Make('One Dark'
,o,{Editor=q'#282C34',Side=q'#21252B',Border=q'#181A1F',WindowBorder=q'#3E4452',
Accent=q'#4D78CC',Fg=q'#ABB2BF',Muted=q'#7F848E',Input=q'#1D1F23',InputBorder=q
'#3E4452',Selection=q'#2C313A',Hover=q'#2C313A',Widget=q'#21252B',WidgetBorder=q
'#3E4452',Title=q'#21252B',Command=q'#2C313A',CommandBorder=q'#3E4452',
ActivityFg=q'#D7DAE0',StatusFg=q'#9DA5B4'})m.Monokai=Make('Monokai',o,{Editor=q
'#272822',Side=q'#1E1F1C',Border=q'#414339',Accent=q'#F92672',Fg=q'#F8F8F2',
Muted=q'#90908A',Input=q'#414339',InputBorder=q'#75715E',Selection=q'#414339',
Hover=q'#3E3D32',Widget=q'#1E1F1C',WidgetBorder=q'#75715E',Command=q'#272822',
CommandBorder=q'#414339',Activity=q'#272822',ActivityFg=q'#F8F8F2',Status=q
'#414339',StatusFg=q'#F8F8F2'})m['GitHub Dark']=Make('GitHub Dark',o,{Editor=q
'#0D1117',Side=q'#010409',Border=q'#30363D',Accent=q'#1F6FEB',Fg=q'#E6EDF3',
Muted=q'#9198A1',Input=q'#0D1117',InputBorder=q'#30363D',Selection=q'#2A313C',
Hover=q'#161B22',Widget=q'#161B22',WidgetBorder=q'#30363D',Command=q'#0D1117',
CommandBorder=q'#30363D',ActivityFg=q'#E6EDF3',ActivityBorder=q'#F78166',TabTop=
q'#F78166',Status=q'#0D1117',StatusFg=q'#9198A1'})m.Dracula=Make('Dracula',o,{
Editor=q'#282A36',Side=q'#21222C',Border=q'#191A21',WindowBorder=q'#44475A',
Accent=q'#BD93F9',OnAccent=q'#282A36',Fg=q'#F8F8F2',Muted=q'#6272A4',Input=q
'#282A36',InputBorder=q'#44475A',Selection=q'#44475A',Hover=q'#343746',Widget=q
'#21222C',WidgetBorder=q'#44475A',Title=q'#191A21',Command=q'#282A36',
CommandBorder=q'#44475A',Activity=q'#343746',ActivityFg=q'#F8F8F2',
ActivityBorder=q'#FF79C6',TabBar=q'#191A21',TabTop=q'#FF79C6',Status=q'#191A21',
StatusFg=q'#F8F8F2'})m.Names={'Dark Modern','Dark+','Light Modern',
'High Contrast','One Dark','Monokai','GitHub Dark','Dracula'}m.Default=
'Dark Modern'm.Aliases={Dark='Dark+',Darker='Dark Modern',Amoled='High Contrast'
,Light='Light Modern',Rose='Dracula',Arctic='GitHub Dark',Glass='Dark Modern'}
function m.Resolve(r)if type(r)~='string'then return nil end if table.find(m.
Names,r)then return r end local s=m.Aliases[r]if s and table.find(m.Names,s)then
return s end return nil end setmetatable(m,{__index=function(r,s)local t=m.
Aliases and m.Aliases[s]if t then return rawget(m,t)end return nil end})end
local n,o={Version='1.2.2',UIName='Hung UI',UIVersion='1.0.0',FontFamily=
'rbxasset://fonts/families/BuilderSans.json',FontEnum=Enum.Font.BuilderSans,
FontEnumBold=Enum.Font.BuilderSansBold,OpenFrames={},Options={},Themes=m.Names,
Windows={},Window=nil,WindowFrame=nil,Unloaded=false,Creator=nil,DialogOpen=
false,UseAcrylic=false,Acrylic=false,Transparency=true,MinimizeKeybind=nil,
MinimizeKey=Enum.KeyCode.LeftControl},(function()local n,o,p,q='en',{'en','vi',
'ru','tr','id'},{en='English',vi='Ti\u{1ebf}ng Vi\u{1ec7}t',ru=
'\u{420}\u{443}\u{441}\u{441}\u{43a}\u{438}\u{439}',tr='T\u{fc}rk\u{e7}e',id=
'Bahasa Indonesia'},{}for r,s in ipairs(o)do q[s]={}end local r,s,t,u,v=n,{},0,{
},{}v.Default=n v.NativeNames=p local function IsSupported(w)if type(w)~=
'string'then return false end for x,y in ipairs(o)do if y==w then return true
end end return false end v.IsSupported=IsSupported local function ResolveIn(w,x)
if type(w)~='table'then return nil end local y=w for z in string.gmatch(x,
'[^%.]+')do if type(y)~='table'then return nil end y=y[z]if y==nil then return
nil end end return y end local function Interpolate(w,x)if x==nil then return w
end return(string.gsub(w,'{([%w_]+)}',function(y)local z=x[y]if z==nil then
return nil end return tostring(z)end))end function v.t(w,x)if type(w)~='string'
or w==''then return''end local y=ResolveIn(q[r],w)if y==nil and r~=n then y=
ResolveIn(q[n],w)end if y==nil then if not u[w]then u[w]=true warn(
'[Fluent] missing localization key: '..w)end return w end if type(y)=='function'
then local z,A=pcall(y,x)if z and type(A)=='string'then return A end return w
end return Interpolate(tostring(y),x)end function v.Get()return r end function v
.GetSupported()return table.clone(o)end function v.GetNativeName(w)return p[w]or
w end function v.Has(w)if type(w)~='string'or w==''then return false end return
ResolveIn(q[r],w)~=nil end local function Fire()for w,x in pairs(table.clone(s))
do pcall(x,r)end end v.Refresh=Fire function v.Set(w)if not IsSupported(w)then
return false end if w==r then return true end r=w Fire()return true end function
v.OnChanged(w)if type(w)~='function'then return function()end end t=t+1 local x=
t s[x]=w return function()s[x]=nil end end local function DeepMerge(w,x)for y,z
in pairs(x)do if type(z)=='table'then if type(w[y])~='table'then w[y]={}end
DeepMerge(w[y],z)else w[y]=z end end end function v.Add(w,x)if not IsSupported(w
)or type(x)~='table'then return false end DeepMerge(q[w],x)if w==r then Fire()
end return true end local w=(type(newproxy)=='function'and newproxy(false))or
'__FluentLocaleTag'function v.tag(x,y)return{[w]=true,Key=tostring(x),Params=y}
end function v.IsTagged(x)return type(x)=='table'and rawget(x,w)==true end
function v.ResolveTag(x)if not v.IsTagged(x)then return nil end return v.t(x.Key
,x.Params)end function v.Text(x)if v.IsTagged(x)then return v.ResolveTag(x)end
return x end function v.Attach(x,y,z)if not v.IsTagged(z)then return function()
end end local A=x and x['Set'..y]if type(A)~='function'then return function()end
end local function Apply()pcall(A,x,v.t(z.Key,z.Params))end Apply()return v.
OnChanged(Apply)end function v.Bind(x,y,z)local A={}for B,C in ipairs{'Title',
'Desc','Placeholder'}do local D=y and y[C]if type(D)=='string'then table.insert(
A,v.Attach(x,C,v.tag(D,z and z[C])))end end return function()for B,C in ipairs(A
)do pcall(C)end table.clear(A)end end return v end)()n.Localization=o o.Add('en'
,{fluent={common={yes='Yes',no='No',done='Done',cancel='Cancel',value='Value'},
close={title='Close',content='Are you sure you want to unload the interface?'},
search={placeholder='Search...'},dropdown={placeholder='Select...',selected=
'{count} selected',empty='No results'},notify={title='Notification'},sidebar={
collapse={title='Collapse sidebar',desc=
'Shrink the tab strip down to an icon rail'},expand={title='Expand sidebar',desc
='Show the full tab names again'}}}})o.Add('vi',{fluent={common={yes='C\u{f3}',
no='Kh\u{f4}ng',done='Xong',cancel='Hu\u{1ef7}',value='Gi\u{e1} tr\u{1ecb}'},
close={title='\u{110}\u{f3}ng',content=
'B\u{1ea1}n c\u{f3} ch\u{1eaf}c mu\u{1ed1}n \u{111}\u{f3}ng giao di\u{1ec7}n kh\u{f4}ng?'
},search={placeholder='T\u{ec}m ki\u{1ebf}m...'},dropdown={placeholder=
'Ch\u{1ecd}n...',selected='\u{110}\u{e3} ch\u{1ecd}n {count}',empty=
'Kh\u{f4}ng c\u{f3} k\u{1ebf}t qu\u{1ea3}'},notify={title='Th\u{f4}ng b\u{e1}o'}
,sidebar={collapse={title='Thu g\u{1ecd}n thanh b\u{ea}n',desc=
'Thu d\u{1ea3}i tab l\u{1ea1}i th\u{e0}nh h\u{e0}ng bi\u{1ec3}u t\u{1b0}\u{1ee3}ng'
},expand={title='M\u{1edf} r\u{1ed9}ng thanh b\u{ea}n',desc=
'Hi\u{1ec7}n l\u{1ea1}i t\u{ea}n \u{111}\u{1ea7}y \u{111}\u{1ee7} c\u{1ee7}a c\u{e1}c tab'
}}}})o.Add('ru',{fluent={common={yes='\u{414}\u{430}',no='\u{41d}\u{435}\u{442}'
,done='\u{413}\u{43e}\u{442}\u{43e}\u{432}\u{43e}',cancel=
'\u{41e}\u{442}\u{43c}\u{435}\u{43d}\u{430}',value=
'\u{417}\u{43d}\u{430}\u{447}\u{435}\u{43d}\u{438}\u{435}'},close={title=
'\u{417}\u{430}\u{43a}\u{440}\u{44b}\u{442}\u{44c}',content=
'\u{412}\u{44b} \u{443}\u{432}\u{435}\u{440}\u{435}\u{43d}\u{44b}, \u{447}\u{442}\u{43e} \u{445}\u{43e}\u{442}\u{438}\u{442}\u{435} \u{437}\u{430}\u{43a}\u{440}\u{44b}\u{442}\u{44c} \u{438}\u{43d}\u{442}\u{435}\u{440}\u{444}\u{435}\u{439}\u{441}?'
},search={placeholder='\u{41f}\u{43e}\u{438}\u{441}\u{43a}...'},dropdown={
placeholder='\u{412}\u{44b}\u{431}\u{435}\u{440}\u{438}\u{442}\u{435}...',
selected='\u{412}\u{44b}\u{431}\u{440}\u{430}\u{43d}\u{43e}: {count}',empty=
'\u{41d}\u{438}\u{447}\u{435}\u{433}\u{43e} \u{43d}\u{435} \u{43d}\u{430}\u{439}\u{434}\u{435}\u{43d}\u{43e}'
},notify={title=
'\u{423}\u{432}\u{435}\u{434}\u{43e}\u{43c}\u{43b}\u{435}\u{43d}\u{438}\u{435}'}
,sidebar={collapse={title=
'\u{421}\u{432}\u{435}\u{440}\u{43d}\u{443}\u{442}\u{44c} \u{43f}\u{430}\u{43d}\u{435}\u{43b}\u{44c}'
,desc=
'\u{421}\u{436}\u{430}\u{442}\u{44c} \u{43f}\u{43e}\u{43b}\u{43e}\u{441}\u{443} \u{432}\u{43a}\u{43b}\u{430}\u{434}\u{43e}\u{43a} \u{434}\u{43e} \u{437}\u{43d}\u{430}\u{447}\u{43a}\u{43e}\u{432}'
},expand={title=
'\u{420}\u{430}\u{437}\u{432}\u{435}\u{440}\u{43d}\u{443}\u{442}\u{44c} \u{43f}\u{430}\u{43d}\u{435}\u{43b}\u{44c}'
,desc=
'\u{421}\u{43d}\u{43e}\u{432}\u{430} \u{43f}\u{43e}\u{43a}\u{430}\u{437}\u{430}\u{442}\u{44c} \u{43d}\u{430}\u{437}\u{432}\u{430}\u{43d}\u{438}\u{44f} \u{432}\u{43a}\u{43b}\u{430}\u{434}\u{43e}\u{43a}'
}}}})o.Add('tr',{fluent={common={yes='Evet',no='Hay\u{131}r',done='Tamam',cancel
='\u{130}ptal',value='De\u{11f}er'},close={title='Kapat',content=
'Aray\u{fc}z\u{fc} kapatmak istedi\u{11f}inize emin misiniz?'},search={
placeholder='Ara...'},dropdown={placeholder='Se\u{e7}in...',selected=
'{count} se\u{e7}ildi',empty='Sonu\u{e7} yok'},notify={title='Bildirim'},sidebar
={collapse={title='Kenar \u{e7}ubu\u{11f}unu daralt',desc=
'Sekme \u{15f}eridini simge \u{15f}eridine k\u{fc}\u{e7}\u{fc}lt'},expand={title
='Kenar \u{e7}ubu\u{11f}unu geni\u{15f}let',desc=
'Sekme adlar\u{131}n\u{131} yeniden g\u{f6}ster'}}}})o.Add('id',{fluent={common=
{yes='Ya',no='Tidak',done='Selesai',cancel='Batal',value='Nilai'},close={title=
'Tutup',content='Yakin ingin menutup antarmuka ini?'},search={placeholder=
'Cari...'},dropdown={placeholder='Pilih...',selected='{count} dipilih',empty=
'Tidak ada hasil'},notify={title='Notifikasi'},sidebar={collapse={title=
'Ciutkan bilah sisi',desc='Perkecil deretan tab menjadi baris ikon'},expand={
title='Bentangkan bilah sisi',desc='Tampilkan lagi nama tab lengkap'}}}})local 
function isMotor(p)local q=tostring(p):match'^Motor%((.+)%)$'if q then return
true,q else return false end end local p={}p.__index=p function p.new(q,r)return
setmetatable({signal=q,connected=true,_handler=r},p)end function p.disconnect(q)
if q.connected then q.connected=false for r,s in pairs(q.signal._connections)do
if s==q then table.remove(q.signal._connections,r)return end end end end local q
={}q.__index=q function q.new()return setmetatable({_connections={},_threads={}}
,q)end function q.fire(r,...)for s,t in pairs(r._connections)do t._handler(...)
end for s,t in pairs(r._threads)do coroutine.resume(t,...)end r._threads={}end
function q.connect(r,s)local t=p.new(r,s)table.insert(r._connections,t)return t
end function q.wait(r)table.insert(r._threads,coroutine.running())return
coroutine.yield()end local r={}r.__index=r function r.new(s,t)assert(s,
'Missing argument #1: targetValue')t=t or{}return setmetatable({_targetValue=s,
_velocity=t.velocity or 1},r)end function r.step(s,t,u)local v,w,x=t.value,s.
_velocity,s._targetValue local y=u*w local z=y>=math.abs(x-v)v=v+y*(x>v and 1 or
-1)if z then v=s._targetValue w=0 end return{complete=z,value=v,velocity=w}end
local s={}s.__index=s function s.new(t)return setmetatable({_targetValue=t},s)
end function s.step(t)return{complete=true,value=t._targetValue}end local t,u,v,
w=0.001,0.001,0.0001,{}w.__index=w function w.new(x,y)assert(x,
'Missing argument #1: targetValue')y=y or{}return setmetatable({_targetValue=x,
_frequency=y.frequency or 4,_dampingRatio=y.dampingRatio or 1},w)end function w.
step(x,y,z)local A,B,C,D,E=x._dampingRatio,x._frequency*2*math.pi,x._targetValue
,y.value,y.velocity or 0 local F,G,H,I=D-C,math.exp(-A*B*z),nil,nil if A==1 then
H=(F*(1+B*z)+E*z)*G+C I=(E*(1-B*z)-F*(B*B*z))*G elseif A<1 then local J=math.
sqrt(1-A*A)local K,L,M=math.cos(B*J*z),math.sin(B*J*z),nil if J>v then M=L/J
else local N=z*B M=N+((N*N)*(J*J)*(J*J)/20-J*J)*(N*N*N)/6 end local N if B*J>v
then N=L/(B*J)else local O=B*J N=z+((z*z)*(O*O)*(O*O)/20-O*O)*(z*z*z)/6 end H=(F
*(K+A*M)+E*N)*G+C I=(E*(K-M*A)-F*(M*B))*G else local J=math.sqrt(A*A-1)local K,L
=-B*(A-J),-B*(A+J)local M=(E-F*K)/(2*B*J)local N=F-M local O,P=N*math.exp(K*z),M
*math.exp(L*z)H=O+P+C I=O*K+P*L end local J=math.abs(I)<t and math.abs(H-C)<u
return{complete=J,value=J and C or H,velocity=I}end local x,y=function()end,{}y.
__index=y function y.new()return setmetatable({_onStep=q.new(),_onStart=q.new(),
_onComplete=q.new()},y)end function y.onStep(z,A)return z._onStep:connect(A)end
function y.onStart(z,A)return z._onStart:connect(A)end function y.onComplete(z,A
)return z._onComplete:connect(A)end function y.start(z)if not z._connection then
z._connection=g.RenderStepped:Connect(function(A)z:step(A)end)end end function y
.stop(z)if z._connection then z._connection:Disconnect()z._connection=nil end
end y.destroy=y.stop y.step=x y.getValue=x y.setGoal=x function y.__tostring(z)
return'Motor'end local z=setmetatable({},y)z.__index=z function z.new(A,B)
assert(A,'Missing argument #1: initialValue')assert(typeof(A)=='number',
'initialValue must be a number!')local C=setmetatable(y.new(),z)if B~=nil then C
._useImplicitConnections=B else C._useImplicitConnections=true end C._goal=nil C
._state={complete=true,value=A}return C end function z.step(A,B)if A._state.
complete then return true end local C=A._goal:step(A._state,B)A._state=C A.
_onStep:fire(C.value)if C.complete then if A._useImplicitConnections then A:
stop()end A._onComplete:fire()end return C.complete end function z.getValue(A)
return A._state.value end function z.setGoal(A,B)A._state.complete=false A._goal
=B A._onStart:fire()if A._useImplicitConnections then A:start()end end function
z.__tostring(A)return'Motor(Single)'end local A=setmetatable({},y)A.__index=A
local function toMotor(B)if isMotor(B)then return B end local C=typeof(B)if C==
'number'then return z.new(B,false)elseif C=='table'then return A.new(B,false)end
error(('Unable to convert %q to motor; type %s is unsupported'):format(B,C),2)
end function A.new(B,C)assert(B,'Missing argument #1: initialValues')assert(
typeof(B)=='table','initialValues must be a table!')assert(not B.step,
[[initialValues contains disallowed property "step". Did you mean to put a table of values here?]]
)local D=setmetatable(y.new(),A)if C~=nil then D._useImplicitConnections=C else
D._useImplicitConnections=true end D._complete=true D._motors={}for E,F in
pairs(B)do D._motors[E]=toMotor(F)end return D end function A.step(B,C)if B.
_complete then return true end local D=true for E,F in pairs(B._motors)do local
G=F:step(C)if not G then D=false end end B._onStep:fire(B:getValue())if D then
if B._useImplicitConnections then B:stop()end B._complete=true B._onComplete:
fire()end return D end function A.setGoal(B,C)assert(not C.step,
[[goals contains disallowed property "step". Did you mean to put a table of goals here?]]
)B._complete=false B._onStart:fire()for D,E in pairs(C)do local F=assert(B.
_motors[D],('Unknown motor for key %s'):format(D))F:setGoal(E)end if B.
_useImplicitConnections then B:start()end end function A.getValue(B)local C={}
for D,E in pairs(B._motors)do C[D]=E:getValue()end return C end function A.
__tostring(B)return'Motor(Group)'end local B,C={SingleMotor=z,GroupMotor=A,
Instant=s,Linear=r,Spring=w,isMotor=isMotor},{Registry={},Signals={},
TransparencyMotors={},DefaultProperties={ScreenGui={ResetOnSpawn=false,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},Frame={BackgroundColor3=Color3.new(1
,1,1),BorderColor3=Color3.new(0,0,0),BorderSizePixel=0},ScrollingFrame={
BackgroundColor3=Color3.new(1,1,1),BorderColor3=Color3.new(0,0,0),
ScrollBarImageColor3=Color3.new(0,0,0)},TextLabel={BackgroundColor3=Color3.new(1
,1,1),BorderColor3=Color3.new(0,0,0),Font=n.FontEnum,Text='',TextColor3=Color3.
new(0,0,0),BackgroundTransparency=1,TextSize=14},TextButton={BackgroundColor3=
Color3.new(1,1,1),BorderColor3=Color3.new(0,0,0),AutoButtonColor=false,Font=n.
FontEnum,Text='',TextColor3=Color3.new(0,0,0),TextSize=14},TextBox={
BackgroundColor3=Color3.new(1,1,1),BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,Font=n.FontEnum,Text='',TextColor3=Color3.new(0,0,0),
TextSize=14},ImageLabel={BackgroundTransparency=1,BackgroundColor3=Color3.new(1,
1,1),BorderColor3=Color3.new(0,0,0),BorderSizePixel=0},ImageButton={
BackgroundColor3=Color3.new(1,1,1),BorderColor3=Color3.new(0,0,0),
AutoButtonColor=false},CanvasGroup={BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),BorderSizePixel=0}}}local function 
ApplyCustomProps(D,E)if E.ThemeTag then C.AddThemeObject(D,E.ThemeTag)end end
function C.AddSignal(D,E)local F=D:Connect(E)table.insert(C.Signals,F)return F
end function C.Disconnect()for D=#C.Signals,1,-1 do local E=table.remove(C.
Signals,D)if E.Disconnect then E:Disconnect()end end end C.Themes=m C.Theme=C.
Theme or m.Default function C.GetThemeProperty(D)local E=C.Themes[C.Theme]if E
then return E[D]end return C.Themes[m.Default][D]end function C.UpdateTheme()if
not C.Themes[C.Theme]then C.Theme=m.Default end for D,E in next,C.Registry do
for F,G in next,E.Properties do local H=C.GetThemeProperty(G)if H then D[F]=H
end end end local D=C.GetThemeProperty'ElementTransparency'if D then for E,F in
next,C.TransparencyMotors do F:setGoal(B.Instant.new(F.RestFn and F.RestFn()or D
))end end local E=m[(n and n.Theme)or m.Default]or{}for F in next,C.Wallpapers
do if F.Parent then F.Image=E.Wallpaper or''F.ImageTransparency=E.
WallpaperTransparency or 0 F.Visible=E.Wallpaper~=nil else C.Wallpapers[F]=nil
end end for F in next,C.ThemeHooks do local G,H=pcall(F,E)if not G or H==false
then C.ThemeHooks[F]=nil end end local F=n and n.Theme if C.PaintedTheme~=F and
C.RepaintShell then C.PaintedTheme=F C.RepaintShell()end end C.Wallpapers=C.
Wallpapers or{}C.ThemeHooks=C.ThemeHooks or{}function C.AddThemeObject(D,E)local
F=#C.Registry+1 local G={Object=D,Properties=E,Idx=F}C.Registry[D]=G C.
UpdateTheme()return D end function C.OverrideTag(D,E)C.Registry[D].Properties=E
C.UpdateTheme()end function C.Retag(D,E,F)local G=C.Registry[D]if G then G.
Properties[E]=F end local H=C.GetThemeProperty(F)if H~=nil then D[E]=H end end
function C.GetThemeProperty(D)local E=m[n.Theme]or m[m.Default]if E[D]~=nil then
return E[D]end return m[m.Default][D]end function C.New(D,E,F)local G=Instance.
new(D)for H,I in next,C.DefaultProperties[D]or{}do G[H]=I end for H,I in next,E
or{}do if H~='ThemeTag'and H~='PaintTag'then G[H]=I end end for H,I in next,F or
{}do I.Parent=G end ApplyCustomProps(G,E)if E and E.PaintTag then C.Paint(G,E.
PaintTag)end return G end C.Painted=C.Painted or{}function C.Paint(D,E)C.Painted
[D]=E for F,G in next,E do local H=C.GetThemeProperty(G)if H~=nil then D[F]=H
end end return D end function C.RepaintShell()for D,E in next,C.Painted do if D.
Parent==nil then C.Painted[D]=nil else for F,G in next,E do local H=C.
GetThemeProperty(G)if H~=nil then D[F]=H end end end end end function C.
SpringMotor(D,E,F,G,H)G=G or false H=H or false local I=B.SingleMotor.new(D)I:
onStep(function(J)E[F]=J end)if H then table.insert(C.TransparencyMotors,I)end
local function SetValue(J,K)K=K or false if not G then if not K then if F==
'BackgroundTransparency'and n.DialogOpen then return end end end I:setGoal(B.
Spring.new(J,{frequency=8}))end return I,SetValue end n.Creator=C local D=C.New
local E=D('ScreenGui',{Parent=game:GetService'CoreGui'})n.GUI=E l(E)local 
function GetScreenSize()local F=E.AbsoluteSize if F.X<1 or F.Y<1 then return d.
ViewportSize end return F end local function OnScreenSizeChanged(F)C.AddSignal(d
:GetPropertyChangedSignal'ViewportSize',F)C.AddSignal(E:GetPropertyChangedSignal
'AbsoluteSize',F)end local F,G=i and 6 or 16,Vector2.new(300,240)local function 
FitSizeToScreen(H)local I=GetScreenSize()local J,K,L,M=math.max(G.X,I.X-F*2),
math.max(G.Y,I.Y-F*2),H.X.Offset,H.Y.Offset if L<1 or M<1 then return UDim2.
fromOffset(math.min(G.X,J),math.min(G.Y,K))end local N=math.min(1,J/L,K/M)L=math
.min(L*N,J)M=math.min(M*N,K)return UDim2.fromOffset(math.floor(math.max(L,math.
min(G.X,J))),math.floor(math.max(M,math.min(G.Y,K))))end local function 
FitTabWidth(H,I,J)H=H or 160 if not J or J<1 or I>=J then return H end return
math.floor(math.clamp(H*(I/J),math.min(84,H),H))end n.Mobile=i n.GetScreenSize=
GetScreenSize local H={Presets={Normal={Pad=13,Gap=5,TitleSize=13,TitleHeight=14
,DescSize=12,DescHeight=14,Control=30,ControlText=14,Icon=16,ToggleW=36,ToggleH=
18,Knob=14,Swatch=26,ConnectedTop=13,ConnectedGap=8,ConnectedBottom=13,
SectionTitle=18,SectionHeader=25,CardTitle=13,CardHeader=30,CardRow=20,CardPad=4
,ListRow=32,ListText=13,ListSearch=28,TitleBar=32,Activity=48,ActivityIcon=24,
ExplorerHeader=28,ExplorerRow=20,TabStrip=34,Crumb=24,StatusBar=22,ShellText=13}
,Compact={Pad=8,Gap=4,TitleSize=12,TitleHeight=13,DescSize=11,DescHeight=12,
Control=24,ControlText=12,Icon=14,ToggleW=30,ToggleH=16,Knob=12,Swatch=22,
ConnectedTop=8,ConnectedGap=6,ConnectedBottom=8,SectionTitle=15,SectionHeader=22
,CardTitle=12,CardHeader=27,CardRow=18,CardPad=3,ListRow=26,ListText=12,
ListSearch=24,TitleBar=28,Activity=40,ActivityIcon=20,ExplorerHeader=24,
ExplorerRow=20,TabStrip=28,Crumb=20,StatusBar=20,ShellText=12}}}function H.Apply
(I)H.Compact=I and true or false H.M=H.Presets[H.Compact and'Compact'or'Normal']
n.Compact=H.Compact end H.Apply(i)n.Density=H n.SectionCards=false n.
SectionObjects={}C.RowHosts={}C.ToggleHosts={}function C.Glide(I,J,K)local L,M,N
,O={Target=nil},TweenInfo.new(0.24,Enum.EasingStyle.Quart,Enum.EasingDirection.
Out),{},nil J.Visible=false J.Parent=I local function Place(P)local Q,R,S,T=L.
Target,false if Q and Q.Parent and Q.Visible then local U,V,W,X=I.
AbsolutePosition,I.AbsoluteSize,Q.AbsolutePosition,Q.AbsoluteSize if V.X>=1 and
V.Y>=1 and X.X>=1 and X.Y>=1 then local Y=Q.Parent local Z,_,aa,ab=Y.
AbsolutePosition,Y.AbsoluteSize,W.X+X.X/2,W.Y+X.Y/2 R=aa>=Z.X and aa<=Z.X+_.X
and ab>=Z.Y and ab<=Z.Y+_.Y S,T=K((W.X-U.X)/V.X,(W.Y-U.Y)/V.Y,X.X/V.X,X.Y/V.Y)
end end if O then O:Cancel()O=nil end if R then if P and J.Visible then O=b:
Create(J,M,{Position=S,Size=T})O:Play()else J.Position=S J.Size=T end end J.
Visible=R end local function Follow()Place(false)end function L.Set(aa,ab,P)if
ab==L.Target then return end for Q,R in ipairs(N)do R:Disconnect()end table.
clear(N)L.Target=ab if ab then for Q,R in ipairs{'AbsolutePosition',
'AbsoluteSize','Visible'}do table.insert(N,ab:GetPropertyChangedSignal(R):
Connect(Follow))end end Place(P)end C.AddSignal(I:GetPropertyChangedSignal
'AbsolutePosition',Follow)C.AddSignal(I:GetPropertyChangedSignal'AbsoluteSize',
Follow)return L end C.CardTag={BackgroundColor3='Element',BackgroundTransparency
='ElementTransparency'}C.RowTag={BackgroundColor3='Element'}function C.
RetagQuiet(aa,ab)local I=C.Registry[aa]if I then I.Properties=ab end end
function C.MakeRowable(aa,ab,I,J)local K={Frame=aa,Border=ab,RowMode=false}
function K.Rest()if K.RowMode then return 1 end return C.GetThemeProperty
'ElementTransparency'end if I then local L,M=C.SpringMotor(K.Rest(),aa,
'BackgroundTransparency',false,true)L.RestFn=K.Rest K.Motor=L local function 
Hovered()local N=C.GetThemeProperty'ElementTransparency'if K.RowMode then return
N end return N-C.GetThemeProperty'HoverChange'end C.AddSignal(I.MouseEnter,
function()M(Hovered())end)C.AddSignal(I.MouseLeave,function()M(K.Rest())end)C.
AddSignal(I.MouseButton1Down,function()M(C.GetThemeProperty'ElementTransparency'
+C.GetThemeProperty'HoverChange')end)C.AddSignal(I.MouseButton1Up,function()M(
Hovered())end)end function K.SetRowMode(L)L=L and true or false if K.RowMode==L
then return end K.RowMode=L C.RetagQuiet(aa,L and C.RowTag or C.CardTag)if ab
then ab.Enabled=not L end if K.Motor then K.Motor:setGoal(B.Instant.new(K.Rest()
))else aa.BackgroundTransparency=K.Rest()end if not L then K.SetDivider(false)
end end function K.SetDivider(L)if L and not K.Divider then K.Divider=D('Frame',
{Name='RowDivider',BackgroundTransparency=1,Size=UDim2.new(1,0,0,1),LayoutOrder=
0,Parent=aa},{D('Frame',{BorderSizePixel=0,BackgroundTransparency=0.4,Position=
UDim2.fromOffset(6,0),Size=UDim2.new(1,-12,1,0),ThemeTag={BackgroundColor3=
'TitleBarLine'}})})if not J then K.Divider.Position=UDim2.fromOffset(0,0)end end
if K.Divider then K.Divider.Visible=L and true or false end end return K end
function n.SafeCallback(aa,ab,...)if not ab then return end local I,J=pcall(ab,
...)if not I then local K,L=J:find':%d+: 'if not L then return n:Notify{Title=
'Interface',Content='Callback error',SubContent=J,Duration=5}end return n:Notify
{Title='Interface',Content='Callback error',SubContent=J:sub(L+1),Duration=5}end
end function n.Round(aa,ab,I)if I==0 then return math.floor(ab)end ab=tostring(
ab)return ab:find'%.'and tonumber(ab:sub(1,ab:find'%.'+I))or ab end local 
function map(aa,ab,I,J,K)return(aa-ab)*(K-J)/(I-ab)+J end local function 
viewportPointToWorld(aa,ab)local I=game:GetService'Workspace'.CurrentCamera:
ScreenPointToRay(aa.X,aa.Y)return I.Origin+I.Direction*ab end local function 
getOffset()local aa=game:GetService'Workspace'.CurrentCamera.ViewportSize.Y
return map(aa,0,2560,8,56)end local aa,ab=unpack{viewportPointToWorld,getOffset}
local I=Instance.new'Folder'I.Name='FluentAcrylicBlur'I.Parent=game:GetService
'Workspace'.CurrentCamera local J={}game:GetService'Workspace':
GetPropertyChangedSignal'CurrentCamera':Connect(function()local K=game:
GetService'Workspace'.CurrentCamera if not K then return end if not pcall(
function()I.Parent=K end)then I=Instance.new'Folder'I.Name='FluentAcrylicBlur'I.
Parent=K end for L in J do task.spawn(L)end end)local K,L,M,N,O=0.96,0.95,nil,{}
,false local function startBlurWatchdog()if O then return end O=true task.spawn(
function()while next(N)do task.wait(0.25)for P in N do P()end end O=false end)
end local function createAcrylic()local P=C.New('Part',{Name='Body',Color=Color3
.new(0,0,0),Material=Enum.Material.Glass,Size=Vector3.new(1,1,0),Anchored=true,
CanCollide=false,Locked=true,CastShadow=false,Transparency=0.95},{C.New(
'SpecialMesh',{MeshType=Enum.MeshType.Brick,Offset=Vector3.new(0,0,-1E-6)})})
return P end function AcrylicBlur()local P=0 local function createAcrylicBlur(Q)
local R={}P+=1 Q=Q or(0.001+P*0.00002)local S,T={topLeft=Vector2.new(),topRight=
Vector2.new(),bottomRight=Vector2.new()},createAcrylic()T.Parent=I local 
function updatePositions(U,V)S.topLeft=V S.topRight=V+Vector2.new(U.X,0)S.
bottomRight=V+U end local function render()local U=game:GetService'Workspace'.
CurrentCamera if U then U=U.CFrame end local V=U if not V then V=CFrame.new()end
local W,X,Y,Z=V,S.topLeft,S.topRight,S.bottomRight local _,ac,ad=aa(X,Q),aa(Y,Q)
,aa(Z,Q)local ae,af=(ac-_).Magnitude,(ac-ad).Magnitude T.CFrame=CFrame.
fromMatrix((_+ad)/2,W.XVector,W.YVector,W.ZVector)T.Mesh.Scale=Vector3.new(ae,af
,0)end local function onChange(ac)local ad=ab()local ae,af=ac.AbsoluteSize-
Vector2.new(ad,ad),ac.AbsolutePosition+Vector2.new(ad/2,ad/2)updatePositions(ae,
af)task.spawn(render)end local function renderOnChange()local ac=game:GetService
'Workspace'.CurrentCamera if not ac then return end table.insert(R,ac:
GetPropertyChangedSignal'CFrame':Connect(render))table.insert(R,ac:
GetPropertyChangedSignal'ViewportSize':Connect(render))table.insert(R,ac:
GetPropertyChangedSignal'FieldOfView':Connect(render))task.spawn(render)end
local function rebind()for ac,ad in R do pcall(function()ad:Disconnect()end)end
table.clear(R)renderOnChange()end J[rebind]=true T.Destroying:Connect(function()
J[rebind]=nil for ac,ad in R do pcall(function()ad:Disconnect()end)end end)
renderOnChange()return onChange,T end return function(ac)local ad,ae,af={},
createAcrylicBlur(ac)local Q=C.New('Frame',{BackgroundTransparency=1,Size=UDim2.
fromScale(1,1)})C.AddSignal(Q:GetPropertyChangedSignal'AbsolutePosition',
function()ae(Q)end)C.AddSignal(Q:GetPropertyChangedSignal'AbsoluteSize',function
()ae(Q)end)ad.AddParent=function(R)C.AddSignal(R:GetPropertyChangedSignal
'Visible',function()ad.SetVisibility(R.Visible)end)end ad.Enabled=true ad.
Visible=true ad.Transparency=L local function apply()af.Transparency=(ad.Enabled
and ad.Visible)and ad.Transparency or 1 end ad.SetVisibility=function(R)ad.
Visible=R and true or false apply()end ad.SetEnabled=function(R)ad.Enabled=R and
true or false apply()end ad.SetTransparency=function(R)ad.Transparency=math.
clamp(tonumber(R)or L,0,K)apply()end local R,S,T local function refresh(U)if af.
Parent==nil or(not U and af.Transparency>=1)then return end local V=game:
GetService'Workspace'.CurrentCamera if not V then return end local W,X,Y=Q.
AbsolutePosition,Q.AbsoluteSize,V.CFrame if not U and W==R and X==S and Y==T
then return end R,S,T=W,X,Y ae(Q)end N[refresh]=true startBlurWatchdog()af.
Destroying:Connect(function()N[refresh]=nil end)ad.Frame=Q ad.Model=af ad.
Refresh=refresh return ad end end function AcrylicPaint()local ac,ad=C.New,
AcrylicBlur()return function(ae)local af={}af.Frame=ac('Frame',{Size=UDim2.
fromScale(1,1),BackgroundTransparency=0.9,BackgroundColor3=Color3.fromRGB(255,
255,255),BorderSizePixel=0},{ac('ImageLabel',{Image='rbxassetid://8992230677',
ScaleType='Slice',SliceCenter=Rect.new(Vector2.new(99,99),Vector2.new(99,99)),
AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.new(1,120,1,116),Position=UDim2.new(
0.5,0,0.5,0),BackgroundTransparency=1,ImageColor3=Color3.fromRGB(0,0,0),
ImageTransparency=0.7}),ac('UICorner',{CornerRadius=UDim.new(0,8)}),ac('Frame',{
BackgroundTransparency=0.45,Size=UDim2.fromScale(1,1),Name='Background',ThemeTag
={BackgroundColor3='AcrylicMain'}},{ac('UICorner',{CornerRadius=UDim.new(0,8)})}
),ac('Frame',{BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=0.4,Size=UDim2.fromScale(1,1)},{ac('UICorner',{
CornerRadius=UDim.new(0,8)}),ac('UIGradient',{Rotation=90,ThemeTag={Color=
'AcrylicGradient'}})}),ac('ImageLabel',{Image='rbxassetid://9968344105',
ImageTransparency=0.98,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.new(0,128,0,
128),Size=UDim2.fromScale(1,1),BackgroundTransparency=1},{ac('UICorner',{
CornerRadius=UDim.new(0,8)})}),ac('ImageLabel',{Image='rbxassetid://9968344227',
ImageTransparency=0.9,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.new(0,128,0,
128),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ThemeTag={
ImageTransparency='AcrylicNoise'}},{ac('UICorner',{CornerRadius=UDim.new(0,8)})}
),ac('Frame',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=2},{ac(
'UICorner',{CornerRadius=UDim.new(0,8)}),ac('UIStroke',{Transparency=0.5,
Thickness=1,ThemeTag={Color='AcrylicBorder'}})})})if ae and ae.Wallpaper then
local P=ac('ImageLabel',{Name='Wallpaper',ScaleType=Enum.ScaleType.Crop,Size=
UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false},{ac('UICorner',{
CornerRadius=UDim.new(0,8)})})P.Parent=af.Frame af.Wallpaper=P C.Wallpapers[P]=
true C.UpdateTheme()end local P if n.UseAcrylic then P=ad()P.Frame.Parent=af.
Frame af.Model=P.Model af.AddParent=P.AddParent af.SetVisibility=P.SetVisibility
af.SetEnabled=P.SetEnabled af.SetTransparency=P.SetTransparency af.Refresh=P.
Refresh else af.SetEnabled=function()end af.SetTransparency=function()end af.
Refresh=function()end end return af end end M={AcrylicBlur=AcrylicBlur(),
CreateAcrylic=createAcrylic,AcrylicPaint=AcrylicPaint()}function M.init()if M.
Initialized then return end M.Initialized=true local ac,ad,ae,af,P=game:
GetService'Lighting',nil,nil,{},{}local function qualityTooLow()local Q,R=pcall(
function()local Q=UserSettings():GetService'UserGameSettings'.SavedQualityLevel
return Q~=Enum.SavedQualitySetting.Automatic and Q.Value<8 end)return Q and R or
false end local function shouldBlur()return M.Enabled==true and not M.
QualityTooLow end local function suppressAll()for Q in af do if Q.Parent and P[Q
]==nil then P[Q]=Q.Enabled Q.Enabled=false end end end local function restoreAll
()for Q,R in P do if Q.Parent then Q.Enabled=R end P[Q]=nil end end local 
function register(Q)if Q:IsA'DepthOfFieldEffect'and Q~=ad then af[Q]=true if
shouldBlur()and P[Q]==nil and Q.Parent then P[Q]=Q.Enabled Q.Enabled=false end
end end local function createBaseEffect()local Q=Instance.new
'DepthOfFieldEffect'Q.Name='FluentAcrylicDOF'Q.FarIntensity=0 Q.InFocusRadius=
0.1 Q.NearIntensity=1 Q:GetPropertyChangedSignal'Enabled':Connect(function()if
shouldBlur()and not Q.Enabled then Q.Enabled=true end end)Q.AncestryChanged:
Connect(function()if shouldBlur()and Q.Parent~=ac then task.defer(ae)end end)
return Q end function ae()if not shouldBlur()then return end if not ad or not
pcall(function()ad.Parent=ac end)then ad=createBaseEffect()ad.Parent=ac end ad.
Enabled=true suppressAll()end local function refreshQuality()local Q=
qualityTooLow()if Q==(M.QualityTooLow==true)then return end M.QualityTooLow=Q if
not M.Enabled then return end if Q then restoreAll()if ad then pcall(function()
ad.Parent=nil end)end warn
[[[Fluent] Acrylic blur is off while graphics quality is below 8; it returns on its own above that.]]
else ae()end end function M.Enable()M.Enabled=true M.QualityTooLow=
qualityTooLow()if M.QualityTooLow then warn
[[[Fluent] Acrylic needs graphics quality 8+ to show the blur.]]return end ae()
end function M.Disable()M.Enabled=false restoreAll()if ad then pcall(function()
ad.Parent=nil end)end end function M.Refresh()M.QualityTooLow=qualityTooLow()if
M.Enabled then if M.QualityTooLow then restoreAll()if ad then pcall(function()ad
.Parent=nil end)end else ae()end end for Q in N do Q(true)end end for Q,R in ac:
GetChildren()do register(R)end local Q=game:GetService'Workspace'.CurrentCamera
if Q then for R,S in Q:GetChildren()do register(S)end end ac.ChildAdded:Connect(
function(R)register(R)end)pcall(function()local R=UserSettings():GetService
'UserGameSettings'R:GetPropertyChangedSignal'SavedQualityLevel':Connect(
refreshQuality)end)M.Enable()end local ac={Assets={Close=
'rbxassetid://9886659671',Min='rbxassetid://9886659276',Max=
'rbxassetid://9886659406',Restore='rbxassetid://9886659001'}}ac.Tooltip=(
function()local ad,ae,af,P,Q,R,S=C.New,nil,260,60,8,Vector2.new(16,18),0.35
local function MeasureWidth(T,U)if type(T)~='string'or T==''then return 0 end
local V,W=pcall(function()return c:GetTextSize(T,U,n.FontEnum,Vector2.new(af,
10000))end)return V and W.X or af end local function Build()local T={Open=false,
Owner=nil}T.TitleLabel=ad('TextLabel',{FontFace=Font.new(n.FontFamily,Enum.
FontWeight.Medium,Enum.FontStyle.Normal),Text='',TextColor3=Color3.fromRGB(240,
240,240),TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,
AutomaticSize=Enum.AutomaticSize.Y,Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,LayoutOrder=1,ThemeTag={TextColor3='Text'}})T.DescLabel
=ad('TextLabel',{FontFace=Font.new(n.FontFamily),Text='',TextColor3=Color3.
fromRGB(170,170,170),TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
TextWrapped=true,AutomaticSize=Enum.AutomaticSize.Y,Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,Visible=false,LayoutOrder=2,ThemeTag={TextColor3=
'SubText'}})T.Root=ad('CanvasGroup',{Name='FluentTooltip',Size=UDim2.fromOffset(
120,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=0,
GroupTransparency=1,Visible=false,ZIndex=5000,Parent=E,ThemeTag={
BackgroundColor3='TooltipBackground'}},{ad('UICorner',{CornerRadius=UDim.new(0,4
)}),ad('UIStroke',{Transparency=0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
ThemeTag={Color='WidgetBorder'}}),ad('UIPadding',{PaddingTop=UDim.new(0,Q),
PaddingBottom=UDim.new(0,Q),PaddingLeft=UDim.new(0,Q),PaddingRight=UDim.new(0,Q)
}),ad('UIListLayout',{Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder
}),T.TitleLabel,T.DescLabel})local U,V=C.SpringMotor(1,T.Root,
'GroupTransparency',true)local W local function Reposition()local X,Y,Z,_=
GetScreenSize(),T.Root.AbsoluteSize,e.X+R.X,e.Y+R.Y if Z+Y.X>X.X-6 then Z=e.X-Y.
X-12 end if _+Y.Y>X.Y-6 then _=e.Y-Y.Y-12 end T.Root.Position=UDim2.fromOffset(
math.max(4,Z),math.max(4,_))end function T.SetContent(X,Y,Z)Y=(Y~=nil)and
tostring(Y)or''Z=(Z~=nil and Z~='')and tostring(Z)or nil T.TitleLabel.Text=Y T.
TitleLabel.Visible=Y~=''T.DescLabel.Text=Z or''T.DescLabel.Visible=Z~=nil local
_=math.max(MeasureWidth(Y,12),MeasureWidth(Z,12))_=math.clamp(_,P,af)T.Root.Size
=UDim2.fromOffset(_+6+Q*2,0)end function T.Show(X,Y,Z)T:SetContent(Y,Z)T.Open=
true T.Root.Visible=true Reposition()V(0)if not W then W=k:Connect(Reposition)
end end function T.Hide(X)if not T.Open then return end T.Open=false T.Owner=nil
V(1)if W then W:Disconnect()W=nil end task.delay(0.2,function()if not T.Open
then T.Root.Visible=false end end)end function T.IsOpen(X)return T.Open end
function T.Attach(X,Y,Z,_)if typeof(Y)~='Instance'then return function()end end
local ag,ah={},0 local function Resolve(ai)if type(ai)=='function'then local aj,
ak=pcall(ai)return aj and ak or nil end return ai end local function Leave()ah=
ah+1 if T.Owner==Y then T:Hide()end end local function Enter()ah=ah+1 local ai=
ah task.delay(S,function()if ah~=ai or not Y.Parent then return end T.Owner=Y T:
Show(Resolve(Z),Resolve(_))end)end table.insert(ag,Y.MouseEnter:Connect(Enter))
table.insert(ag,Y.MouseLeave:Connect(Leave))table.insert(ag,Y.AncestryChanged:
Connect(function(ai,aj)if not aj then Leave()end end))return function()for ai,aj
in ipairs(ag)do pcall(function()aj:Disconnect()end)end table.clear(ag)Leave()end
end function T.Destroy(ag)T:Hide()T.Root:Destroy()ae=nil end return T end return
function()if not ae or not ae.Root.Parent then ae=Build()end return ae end end)(
)ac.Element=(function()local ad=C.New return function(ae,af,ag,ah,ai)local aj,ak
,P,Q={},ai or{},o.IsTagged(ae)and ae or nil,o.IsTagged(af)and af or nil ae=o.
Text(ae)af=o.Text(af)local R=H.M aj.TitleLabel=ad('TextLabel',{FontFace=Font.
new(n.FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.Normal),Text=ae,
TextColor3=Color3.fromRGB(240,240,240),TextSize=R.TitleSize,TextXAlignment=Enum.
TextXAlignment.Left,Size=UDim2.new(1,0,0,R.TitleHeight),BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=1,LayoutOrder=2,ThemeTag={TextColor3
='Text'}})aj.Header=ad('Frame',{AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,R.TitleHeight)},{ad('UIListLayout'
,{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.Horizontal,SortOrder=
Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center})})if
ak and ak.Icon then local S=ak.Icon pcall(function()if n and n.GetIcon then
local T=n:GetIcon(ak.Icon)if T then S=T end end end)aj.IconImage=ad('ImageLabel'
,{Image=S,Size=UDim2.fromOffset(R.Icon,R.Icon),BackgroundTransparency=1,
LayoutOrder=1,ThemeTag={ImageColor3='Text'}})aj.IconImage.Parent=aj.Header end
aj.TitleLabel.Parent=aj.Header aj.DescLabel=ad('TextLabel',{FontFace=Font.new(n.
FontFamily),Text=af,TextColor3=Color3.fromRGB(200,200,200),TextSize=R.DescSize,
TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,BackgroundColor3=Color3
.fromRGB(255,255,255),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=
1,Size=UDim2.new(1,0,0,R.DescHeight),ThemeTag={TextColor3='SubText'}})aj.
LabelHolder=ad('Frame',{AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=
Color3.fromRGB(255,255,255),BackgroundTransparency=1,Position=UDim2.fromOffset(
10,0),Size=UDim2.new(1,-28,0,0)},{ad('UIListLayout',{SortOrder=Enum.SortOrder.
LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center}),ad('UIPadding',{
PaddingBottom=UDim.new(0,R.Pad),PaddingTop=UDim.new(0,R.Pad)}),aj.Header,aj.
DescLabel})aj.Border=ad('UIStroke',{Transparency=0.5,ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Color=Color3.fromRGB(0,0,0),ThemeTag={Color=
'ElementBorder'}})aj.Frame=ad('TextButton',{Visible=ak.Visible and ak.Visible or
true,Size=UDim2.new(1,0,0,0),BackgroundTransparency=0.89,BackgroundColor3=Color3
.fromRGB(130,130,130),Parent=ag,AutomaticSize=Enum.AutomaticSize.Y,Text='',
LayoutOrder=7,ThemeTag={BackgroundColor3='Element',BackgroundTransparency=
'ElementTransparency'}},{ad('UICorner',{CornerRadius=UDim.new(0,6)}),aj.Border,
aj.LabelHolder})function aj.SetTooltip(S,T,U)if aj.RemoveTooltip then aj.
RemoveTooltip()aj.RemoveTooltip=nil end if T==nil or T==false then return end if
T==true then T=function()return aj.TitleLabel.Text end elseif o.IsTagged(T)then
local V=T T=function()return o.ResolveTag(V)end end if o.IsTagged(U)then local V
=U U=function()return o.ResolveTag(V)end end aj.RemoveTooltip=ac.Tooltip():
Attach(aj.Frame,T,U)end function aj.SetTitle(S,T)aj.TitleLabel.Text=T local U=(T
~=nil and T~='')aj.Header.Visible=U if not U then if aj.IconImage then if not aj
.DescRow then aj.DescRow=ad('Frame',{AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,H.M.DescHeight),LayoutOrder=2},{
ad('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.FillDirection.
Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.
VerticalAlignment.Center})})aj.DescRow.Parent=aj.LabelHolder end if not aj.
DescIconImage then aj.DescIconImage=ad('ImageLabel',{Image=aj.IconImage.Image,
Size=UDim2.fromOffset(H.M.Icon,H.M.Icon),BackgroundTransparency=1,LayoutOrder=1,
ThemeTag={ImageColor3='Text'}})aj.DescIconImage.Parent=aj.DescRow else aj.
DescIconImage.Image=aj.IconImage.Image aj.DescIconImage.Parent=aj.DescRow end aj
.DescLabel.Parent=aj.DescRow aj.DescLabel.LayoutOrder=2 aj.DescLabel.Size=UDim2.
new(1,-24,0,H.M.DescHeight)else if aj.DescRow then aj.DescRow:Destroy()aj.
DescRow=nil aj.DescIconImage=nil end aj.DescLabel.Parent=aj.LabelHolder aj.
DescLabel.LayoutOrder=2 aj.DescLabel.Size=UDim2.new(1,0,0,H.M.DescHeight)end
else if aj.DescRow then aj.DescRow:Destroy()aj.DescRow=nil aj.DescIconImage=nil
end aj.DescLabel.Parent=aj.LabelHolder aj.DescLabel.LayoutOrder=2 aj.DescLabel.
Size=UDim2.new(1,0,0,H.M.DescHeight)end if n.Windows and#n.Windows>0 then local
V=n.Windows[#n.Windows]if V and V.AllElements and V.AllElements[aj.Frame]then V.
AllElements[aj.Frame].title=T end end end function aj.Visible(S,T)aj.Frame.
Visible=T end function aj.SetDesc(S,T)if T==nil then T=''end if T==''then aj.
DescLabel.Visible=false else aj.DescLabel.Visible=true end aj.DescLabel.Text=T
if n.Windows and#n.Windows>0 then local U=n.Windows[#n.Windows]if U and U.
AllElements and U.AllElements[aj.Frame]then U.AllElements[aj.Frame].description=
T end end end function aj.GetTitle(S)return aj.TitleLabel.Text end function aj.
GetDesc(S)return aj.DescLabel.Text end function aj.Destroy(S)for T,U in ipairs(
aj.LocaleDisconnects or{})do pcall(U)end aj.LocaleDisconnects=nil if aj.
RemoveTooltip then aj.RemoveTooltip()aj.RemoveTooltip=nil end aj.Frame:Destroy()
end aj.Header.Visible=not(ae==nil or ae=='')aj:SetTitle(ae or'')aj:SetDesc(af)aj
.LocaleDisconnects={}if P then table.insert(aj.LocaleDisconnects,o.Attach(aj,
'Title',P))end if Q then table.insert(aj.LocaleDisconnects,o.Attach(aj,'Desc',Q)
)end if n.Windows and#n.Windows>0 then local S=n.Windows[#n.Windows]if S and S.
RegisterElement then S.RegisterElement(aj.Frame,ae,'Element',af)end end aj.Row=C
.MakeRowable(aj.Frame,aj.Border,ah and aj.Frame or nil)local S=C.RowHosts[ag]if
S then S.AddRow(aj.Row)end if ak.Tooltip~=nil and ak.Tooltip~=false then aj:
SetTooltip(ak.Tooltip,ak.TooltipDesc)end return aj end end)()ac.Section=(
function()local ad,ae,af,ag,ah,ai=C.New,'rbxassetid://10709790948',TweenInfo.
new(0.25,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),0.16,0.4,0.0009 local 
function GetSectionAnimInfo(aj)local ak=math.clamp(ag+math.abs(aj)*ai,ag,ah)
return TweenInfo.new(ak,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)end
local aj,ak,P,Q,R={TextColor3='Text'},{TextColor3='Accent'},{ImageColor3='Text'}
,{ImageColor3='Accent'},6 local function CardFill()local S=C.GetThemeProperty
'ElementTransparency'or 0.87 return S+(1-S)*0.35 end return function(S,T,U,V,W,X
)local Y=o.IsTagged(S)and S or nil S=o.Text(S)local Z,_=H.M,{}_.Collapsed=false
_.ContentHeight=0 _.Animating=false _.AnimToken=0 _.Unstyled=W and true or false
_.CardOn=false _.RawTitle=S or''_.Rows={}if X~=nil then _.CardPref=X and true or
false end _.HeaderPad=_.Unstyled and 0 or Z.SectionHeader _.BodyPad=0 _.Layout=
ad('UIListLayout',{Padding=UDim.new(0,Z.Gap)})_.BodyPadding=ad('UIPadding',{})_.
BodyCorner=ad('UICorner',{CornerRadius=UDim.new(0,0)})_.BodyStroke=ad('UIStroke'
,{Enabled=false,Transparency=0.35,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
ThemeTag={Color='InElementBorder'}})_.Container=ad('Frame',{Size=UDim2.new(1,0,0
,26),Position=UDim2.fromOffset(0,_.Unstyled and 0 or(_.HeaderPad-1)),
BackgroundTransparency=1,ClipsDescendants=true,ThemeTag={BackgroundColor3=
'Element'}},{_.Layout,_.BodyPadding,_.BodyCorner,_.BodyStroke})local al=C.
SpringMotor(1,_.Container,'BackgroundTransparency',true,true)al.RestFn=function(
)return _.CardOn and CardFill()or 1 end local am,an,ao,ap=ad('TextLabel',{
RichText=true,Text=S,TextTransparency=0,FontFace=Font.new(
'rbxassetid://12187365364',Enum.FontWeight.SemiBold,Enum.FontStyle.Normal),
TextSize=Z.SectionTitle,TextXAlignment='Left',TextYAlignment='Center',Size=UDim2
.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
LayoutOrder=2,ThemeTag=aj}),U and ad('ImageLabel',{Image=U,Size=UDim2.
fromOffset(16,16),BackgroundTransparency=1,LayoutOrder=1,ThemeTag=P})or nil,ad(
'Frame',{Name='Divider',Size=UDim2.new(0,0,0,1),BorderSizePixel=0,
BackgroundTransparency=0.35,LayoutOrder=3,Visible=false,PaintTag={
BackgroundColor3='InElementBorder'}},{ad('UIFlexItem',{FlexMode=Enum.UIFlexMode.
Fill})}),ad('UIListLayout',{Padding=UDim.new(0,5),FillDirection=Enum.
FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=
Enum.VerticalAlignment.Center})local aq,ar,as,at=ad('Frame',{Size=UDim2.new(1,-
20,1,0),BackgroundTransparency=1},{ap,an,am,ao}),ad('Frame',{Name='ArrowBox',
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.
fromOffset(20,20),BorderSizePixel=0,BackgroundTransparency=0.9,Visible=false,
PaintTag={BackgroundColor3='SubText'}},{ad('UICorner',{CornerRadius=UDim.new(0,6
)})}),ad('ImageLabel',{Image=ae,Size=UDim2.fromOffset(14,14),AnchorPoint=Vector2
.new(1,0.5),Position=UDim2.new(1,0,0.5,0),BackgroundTransparency=1,Rotation=0,
ThemeTag={ImageColor3='SubText'}}),ad('TextLabel',{Name='Chip',AnchorPoint=
Vector2.new(1,0.5),Position=UDim2.new(1,-20,0.5,0),Size=UDim2.fromOffset(0,16),
AutomaticSize=Enum.AutomaticSize.X,Text='',FontFace=Font.new(n.FontFamily,Enum.
FontWeight.SemiBold,Enum.FontStyle.Normal),TextSize=11,BackgroundTransparency=
0.9,Visible=false},{ad('UICorner',{CornerRadius=UDim.new(1,0)}),ad('UIPadding',{
PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})})local au,av=ad(
'TextButton',{Text='',AutoButtonColor=false,Visible=not _.Unstyled,Size=UDim2.
new(1,-16,0,18),Position=UDim2.fromOffset(0,2),BackgroundTransparency=1},{aq,at,
ar,as}),TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)C.
AddSignal(au.MouseEnter,function()b:Create(ar,av,{BackgroundTransparency=0.8}):
Play()end)C.AddSignal(au.MouseLeave,function()b:Create(ar,av,{
BackgroundTransparency=0.9}):Play()end)local aw=0 local function LayoutHeader()
local ax,ay=_.CardOn,H.M.CardRow local az=ax and(ay+6)or 20 at.Position=UDim2.
new(1,-az,0.5,0)at.Size=UDim2.fromOffset(0,ax and(ay-2)or 16)local aA=az if at.
Visible then aA=aA+aw+(ax and 8 or 6)end aq.Size=UDim2.new(1,-aA,1,0)end _.
Toggles={}local ax local function UpdateChip()local ay,az=0,0 for aA=#_.Toggles,
1,-1 do local aB=_.Toggles[aA]local aC=aB.Elements and aB.Elements.Frame if not(
aC and aC.Parent)then table.remove(_.Toggles,aA)else ay=ay+1 if aB.Value then az
=az+1 end end end at.Visible=ay>0 if ay==0 then LayoutHeader()return end local
aA=az>0 and(tostring(az)..' on')or'Off'at.Text=aA local aB=az>0 if ax~=aB then
ax=aB C.Paint(at,{BackgroundColor3=aB and'Accent'or'SubText',TextColor3=aB and
'Accent'or'SubText'})at.BackgroundTransparency=aB and 0.82 or 0.9 end local aC,
aD=pcall(function()return c:GetTextSize(aA,11,n.FontEnumBold,Vector2.new(200,16)
)end)aw=(aC and math.ceil(aD.X)or#aA*7)+14 LayoutHeader()end C.ToggleHosts[_.
Container]={Add=function(ay)table.insert(_.Toggles,ay)end,Update=UpdateChip}_.
Root=ad('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,_.HeaderPad+1),
LayoutOrder=7,Parent=T},{au,_.Container})local function MeasureContent()_.
ContentHeight=_.Layout.AbsoluteContentSize.Y+_.BodyPad*2 end local function 
ApplyHeights()if _.Collapsed or _.Animating then return end _.Container.Size=
UDim2.new(1,0,0,_.ContentHeight)_.Root.Size=UDim2.new(1,0,0,_.ContentHeight+_.
HeaderPad)end C.AddSignal(_.Layout:GetPropertyChangedSignal'AbsoluteContentSize'
,function()MeasureContent()ApplyHeights()end)function _.RefreshDividers()local
ay=true for az=#_.Rows,1,-1 do if not _.Rows[az].Frame.Parent then table.remove(
_.Rows,az)end end for az,aA in ipairs(_.Rows)do if _.CardOn then local aB=aA.
Frame.Visible aA.SetDivider(aB and not ay)if aB then ay=false end else aA.
SetDivider(false)end end end local ay={}function ay.AddRow(az)table.insert(_.
Rows,az)C.AddSignal(az.Frame:GetPropertyChangedSignal'Visible',_.RefreshDividers
)if _.CardOn then az.SetRowMode(true)_.RefreshDividers()end end C.RowHosts[_.
Container]=ay function _.ApplyCard(az,aA)local aB if _.CardPref~=nil then aB=_.
CardPref else aB=n.SectionCards and true or false end if aA and not aB then
return end _.CardOn=aB local aC=H.M _.BodyPad=aB and aC.CardPad or 0 if _.
Unstyled then _.HeaderPad=0 else _.HeaderPad=aB and aC.CardHeader or aC.
SectionHeader end _.Layout.Padding=UDim.new(0,aB and 0 or aC.Gap)local aD=UDim.
new(0,_.BodyPad)_.BodyPadding.PaddingTop=aD _.BodyPadding.PaddingBottom=aD _.
BodyPadding.PaddingLeft=aD _.BodyPadding.PaddingRight=aD _.BodyCorner.
CornerRadius=UDim.new(0,aB and R or 0)_.BodyStroke.Enabled=aB and not _.
Collapsed al:setGoal(B.Instant.new(al.RestFn()))_.Container.Position=UDim2.
fromOffset(0,_.Unstyled and 0 or(_.HeaderPad-1))am.TextSize=aB and aC.CardTitle
or aC.SectionTitle am.Text=_.RawTitle C.RetagQuiet(am,aB and ak or aj)am.
TextColor3=C.GetThemeProperty(aB and'Accent'or'Text')au.Size=aB and UDim2.new(1,
0,0,aC.CardRow)or UDim2.new(1,-16,0,18)au.Position=UDim2.fromOffset(0,aB and(_.
HeaderPad-aC.CardRow-5)or 2)as.Size=aB and UDim2.fromOffset(12,12)or UDim2.
fromOffset(14,14)as.Position=aB and UDim2.new(1,-math.floor((aC.CardRow-12)/2),
0.5,0)or UDim2.new(1,0,0.5,0)ar.Size=UDim2.fromOffset(aC.CardRow,aC.CardRow)ar.
Visible=aB ao.Visible=aB ap.Padding=UDim.new(0,aB and 8 or 5)LayoutHeader()if an
then local aE=aB and 14 or 16 an.Size=UDim2.fromOffset(aE,aE)C.RetagQuiet(an,aB
and Q or P)an.ImageColor3=C.GetThemeProperty(aB and'Accent'or'Text')end for aE,
aF in ipairs(_.Rows)do aF.SetRowMode(aB)end _.RefreshDividers()MeasureContent()
if _.Collapsed then if not _.Animating then _.Container.Size=UDim2.new(1,0,0,0)_
.Root.Size=UDim2.new(1,0,0,_.HeaderPad)end else ApplyHeights()end end function _
.SetCard(az,aA)if aA==nil then _.CardPref=nil else _.CardPref=aA and true or
false end _:ApplyCard()end function _.IsCard(az)return _.CardOn end local 
function CloseInnerDropdowns()for az,aA in next,n.Options do if type(aA)==
'table'and aA.Opened==true and type(aA.Close)=='function'then local aB=aA.
Elements and aA.Elements.Frame if typeof(aB)=='Instance'and aB:IsDescendantOf(_.
Container)then pcall(aA.Close,aA)end end end end function _.SetCollapsed(az,aA,
aB)aA=not not aA if _.Collapsed==aA then return end _.Collapsed=aA if aA then
CloseInnerDropdowns()end _.AnimToken=_.AnimToken+1 local aC,aD,aE,aF,aG=_.
AnimToken,aA and 0 or _.ContentHeight,aA and _.HeaderPad or(_.ContentHeight+_.
HeaderPad),aA and 180 or 0,_.Container.Size.Y.Offset local aH=aD-aG local aI=
GetSectionAnimInfo(aH)if _.ContainerTween then _.ContainerTween:Cancel()end if _
.RootTween then _.RootTween:Cancel()end if _.ArrowTween then _.ArrowTween:
Cancel()end if aB then _.Animating=false _.Container.Size=UDim2.new(1,0,0,aD)_.
Root.Size=UDim2.new(1,0,0,aE)as.Rotation=aF _.BodyStroke.Enabled=_.CardOn and
not aA else _.Animating=true if not aA then _.BodyStroke.Enabled=_.CardOn end _.
ContainerTween=b:Create(_.Container,aI,{Size=UDim2.new(1,0,0,aD)})_.RootTween=b:
Create(_.Root,aI,{Size=UDim2.new(1,0,0,aE)})_.ArrowTween=b:Create(as,af,{
Rotation=aF})_.ContainerTween:Play()_.RootTween:Play()_.ArrowTween:Play()_.
ContainerTween.Completed:Connect(function()if _.AnimToken~=aC then return end _.
Animating=false if not _.Collapsed then _.Container.Size=UDim2.new(1,0,0,_.
ContentHeight)_.Root.Size=UDim2.new(1,0,0,_.ContentHeight+_.HeaderPad)else _.
Root.Size=UDim2.new(1,0,0,_.HeaderPad)_.BodyStroke.Enabled=false end end)end end
function _.Toggle(az)_:SetCollapsed(not _.Collapsed)end function _.IsCollapsed(
az)return _.Collapsed end function _.SetTitle(az,aA)aA=o.Text(aA)or''_.RawTitle=
aA am.Text=aA if n.Windows and#n.Windows>0 then local aB=n.Windows[#n.Windows]if
aB and aB.AllElements and aB.AllElements[_.Root]then aB.AllElements[_.Root].
title=aA end end end C.AddSignal(au.MouseButton1Click,function()_:Toggle()end)_:
ApplyCard(true)if V then _:SetCollapsed(true,true)end if n.Windows and#n.Windows
>0 then local az=n.Windows[#n.Windows]if az and az.RegisterElement then az.
RegisterElement(_.Root,S,'Section')end end if Y then _.RemoveLocale=o.Attach(_,
'Title',Y)end table.insert(n.SectionObjects,_)return _ end end)()ac.Tab=(
function()local ad,ae,af,ag,ah=C.New,B.Spring.new,B.Instant.new,ac,{Window=nil,
Tabs={},Containers={},SelectedTab=0,TabCount=0}local function 
ResolveSectionConfig(ai,aj,ak,al)if type(ai)=='table'and not o.IsTagged(ai)then
local am=ai return am.Title,am.Icon,am.DefaultCollapsed,am.Idx,am.Unstyled,am.
Card end return ai,aj,ak,al,false,nil end local ai,aj=8,4 local function 
MakeColumnHost(ak,al)local am,an=ad('Frame',{Name='SectionColumns',Size=UDim2.
new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=7,Parent=ak},{ad('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,Padding=UDim.new(0,ai),SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Top})}),{}for ao=1,al do an[ao]=ad(
'Frame',{Name='Column'..ao,Size=UDim2.new(1/al,-ai*(al-1)/al,0,0),AutomaticSize=
Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=ao,Parent=am},{ad(
'UIListLayout',{Padding=UDim.new(0,H.M.Gap),SortOrder=Enum.SortOrder.LayoutOrder
})})end return am,an end local function SetupColumns(ak,al)al=math.clamp(math.
floor(tonumber(al)or 1),1,aj)ak.ColumnCount=al local am,an=0 function ak.
NextSectionParent(ao)if al<=1 then return ak.Container end if not an then local
ap ap,an=MakeColumnHost(ak.Container,al)end am=am%al+1 return an[am]end end
function ah.Init(ak,al)ah.Window=al al.OnPaneTransparency=function()for am,an in
next,ah.Tabs do ah.PaintSubTabs(an)end end return ah end function ah.
GetCurrentTabPos(ak)local al=ah.Tabs[ah.SelectedTab]if not al or not ah.Window
or not ah.Window.TabHolder then return 0 end return al.Frame.AbsolutePosition.Y-
ah.Window.TabHolder.AbsolutePosition.Y end local ak=n.FontFamily local function 
HeaderText(al)al=tostring(al or'')if al:find('<',1,true)then return al end
return al:upper()end local function FirstLetter(al)al=tostring(al or''):gsub(
'<[^>]->','')local am=al:match'%w'return am and am:upper()or'?'end local 
function ResolveIcon(al)if j then return(al~=''and al)or nil end if n:GetIcon(al
)then al=n:GetIcon(al)end if al==''then al=nil end return al end local function 
PaneTransparency()local al=ah.Window if al and al.PaneTransparency then return
al.PaneTransparency()end return 0 end ah.StripActive=ah.StripActive or{}function
ah.BuildEditorTab(al,am,an,ao,ap)local aq,ar,as=H.M,{Active=false,Hovered=false,
CloseHovered=false},TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.
EasingDirection.Out)ar.Button=ad('TextButton',{Name='EditorTab',Size=UDim2.new(0
,0,0,aq.TabStrip-8),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
AutoButtonColor=false,Text='',LayoutOrder=ap or 0,Parent=al,PaintTag={
BackgroundColor3='TabPillActive'}},{ad('UICorner',{CornerRadius=UDim.new(0,6)})}
)local at=ad('Frame',{Name='Content',Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.
AutomaticSize.X,Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,Parent=
ar.Button},{ad('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,6)})})ar.Icon=ad('ImageLabel',{Name='Icon',Size=
UDim2.fromOffset(14,14),BackgroundTransparency=1,Image=an or'',Visible=an~=nil,
LayoutOrder=1,Parent=at,PaintTag={ImageColor3='SubText'}})ar.Label=ad(
'TextLabel',{Name='Label',Text=am or'',RichText=true,FontFace=Font.new(ak,Enum.
FontWeight.Regular,Enum.FontStyle.Normal),TextSize=aq.ShellText-1,TextYAlignment
=Enum.TextYAlignment.Center,TextTransparency=0.4,Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=2,Parent
=at,PaintTag={TextColor3='Text'}})ar.Close=ad('TextButton',{Name='Close',Text=''
,AutoButtonColor=false,Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,
Visible=ao==true,LayoutOrder=3,Parent=at,PaintTag={BackgroundColor3='Text'}},{
ad('UICorner',{CornerRadius=UDim.new(0,4)})})ar.CloseIcon=ad('ImageLabel',{Name=
'Icon',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=
UDim2.fromOffset(12,12),BackgroundTransparency=1,Image=
'rbxassetid://110786993356448',ImageTransparency=1,Parent=ar.Close,PaintTag={
ImageColor3='Text'}})ad('Frame',{Name='Spacer',Size=UDim2.fromOffset(ao and 2 or
4,1),BackgroundTransparency=1,LayoutOrder=4,Parent=at})ar.Underline=ad('Frame',{
Name='Underline',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.fromScale(0.5,1),
Size=UDim2.new(0,0,0,2),BorderSizePixel=0,ZIndex=2,Parent=ar.Button,PaintTag={
BackgroundColor3='TabActiveBorderTop'}},{ad('UICorner',{CornerRadius=UDim.new(1,
0)})})local function Fade(au,av)if ar.Painted then b:Create(au,as,av):Play()else
for aw,ax in next,av do au[aw]=ax end end end function ar.Paint(au)local av,aw=
PaneTransparency(),1 if ar.Active then C.Paint(ar.Button,{BackgroundColor3=
'TabPillActive'})aw=av elseif ar.Hovered then C.Paint(ar.Button,{
BackgroundColor3='ListHover'})aw=av end Fade(ar.Button,{BackgroundTransparency=
aw})Fade(ar.Label,{TextTransparency=ar.Active and 0 or(ar.Hovered and 0.15 or
0.4)})Fade(ar.Icon,{ImageTransparency=ar.Active and 0 or 0.25})C.Paint(ar.Icon,{
ImageColor3=ar.Active and'Accent'or'SubText'})local ax=ar.Active or ar.Hovered
Fade(ar.CloseIcon,{ImageTransparency=ar.CloseHovered and 0 or(ax and 0.3 or 1)})
Fade(ar.Close,{BackgroundTransparency=ar.CloseHovered and 0.85 or 1})if ar.
UnderlineOn~=ar.Active then ar.UnderlineOn=ar.Active local ay,az,aA={Position=
UDim2.fromScale(0.5,1),Size=ar.Active and UDim2.new(1,-16,0,2)or UDim2.new(0,0,0
,2)},TweenInfo.new(0.24,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),ar.
Active and ah.StripActive[al]or nil if ar.Active then ah.StripActive[al]=ar end
if ar.UnderlineTween then ar.UnderlineTween:Cancel()ar.UnderlineTween=nil end
local aB=ar.Button.AbsoluteSize.X if ar.Painted and aA and aA~=ar and aA.Button.
Parent and aB>=1 then if aA.UnderlineTween then aA.UnderlineTween:Cancel()aA.
UnderlineTween=nil end aA.Underline.Size=UDim2.new(0,0,0,2)local aC,aD=aA.Button
,ar.Button local aE=((aC.AbsolutePosition.X+aC.AbsoluteSize.X/2)-(aD.
AbsolutePosition.X+aB/2))/aB ar.Underline.Position=UDim2.fromScale(0.5+aE,1)ar.
Underline.Size=UDim2.new(aC.AbsoluteSize.X/aB,-16,0,2)ar.UnderlineTween=b:
Create(ar.Underline,az,ay)ar.UnderlineTween:Play()elseif ar.Painted then ar.
Underline.Position=ay.Position ar.UnderlineTween=b:Create(ar.Underline,az,{Size=
ay.Size})ar.UnderlineTween:Play()else ar.Underline.Position=ay.Position ar.
Underline.Size=ay.Size end end ar.Painted=true end local function RequestClose()
if ao and type(ar.OnClose)=='function'then ar.OnClose()end end C.AddSignal(ar.
Button.MouseEnter,function()ar.Hovered=true ar:Paint()end)C.AddSignal(ar.Button.
MouseLeave,function()ar.Hovered=false ar.CloseHovered=false ar:Paint()end)C.
AddSignal(ar.Close.MouseEnter,function()ar.CloseHovered=true ar:Paint()end)C.
AddSignal(ar.Close.MouseLeave,function()ar.CloseHovered=false ar:Paint()end)C.
AddSignal(ar.Close.MouseButton1Click,RequestClose)C.AddSignal(ar.Button.
InputBegan,function(au)if au.UserInputType==Enum.UserInputType.MouseButton3 then
RequestClose()end end)ar:Paint()return ar end local function StripDivider(al,am)
return ad('Frame',{Name='SubTabBarDivider',Size=UDim2.new(1,0,0,1),
BorderSizePixel=0,LayoutOrder=am,Parent=al,PaintTag={BackgroundColor3=
'PanelBorder'}})end function ah.BuildLoneStrip(al)local am,an=H.M,{}an.Frame=ad(
'Frame',{Name='LoneStrip',Size=UDim2.new(1,0,0,am.TabStrip),BorderSizePixel=0,
BackgroundTransparency=1,LayoutOrder=-1E3,Parent=al.FixedHeader},{ad(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,4)}),ad('UIPadding',{PaddingLeft=UDim.
new(0,6),PaddingTop=UDim.new(0,4)})})an.Divider=StripDivider(al.FixedHeader,-999
)an.Entry=ah.BuildEditorTab(an.Frame,al.Name,al.Icon,false,1)an.Entry.Active=
true an.Entry:Paint()return an end function ah.BuildBreadcrumb(al)local am,an=H.
M,{}an.Frame=ad('Frame',{Name='Breadcrumb',Size=UDim2.new(1,0,0,am.Crumb),
BackgroundTransparency=1,LayoutOrder=-990,Parent=al.FixedHeader},{ad(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=
Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.
new(0,4)}),ad('UIPadding',{PaddingLeft=UDim.new(0,14)})})local function Icon(ao,
ap)return ad('ImageLabel',{Size=UDim2.fromOffset(13,13),BackgroundTransparency=1
,Image=ap or'',LayoutOrder=ao,Parent=an.Frame,PaintTag={ImageColor3=
'BreadcrumbFg'}})end local function Text(ao)return ad('TextButton',{Text='',
RichText=true,AutoButtonColor=false,FontFace=Font.new(ak,Enum.FontWeight.Regular
,Enum.FontStyle.Normal),TextSize=am.ShellText-1,Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=ao,
Parent=an.Frame,PaintTag={TextColor3='BreadcrumbFg'}})end an.TabIcon=Icon(1)an.
TabText=Text(2)an.Sep=Icon(3,n:GetIcon'chevron-right')an.SubIcon=Icon(4)an.
SubText=Text(5)C.AddSignal(an.TabText.MouseButton1Click,function()local ao=ah.
Window if ao and ao.ToggleSidebar then ao:ToggleSidebar()end end)function an.
Update()local ao=al.SelectedSubTab and al.SubTabs[al.SelectedSubTab]or nil an.
TabIcon.Image=al.Icon or''an.TabIcon.Visible=al.Icon~=nil an.TabText.Text=al.
Name or''an.Sep.Visible=ao~=nil an.SubIcon.Image=(ao and ao.Icon)or''an.SubIcon.
Visible=ao~=nil and ao.Icon~=nil an.SubText.Text=(ao and ao.Name)or''an.SubText.
Visible=ao~=nil end an.Update()return an end local al=10 local function RowX(am)
return 4+am*al end function ah.BuildExplorerRow(am,an,ao,ap,aq,ar,as)local at,au
,av=H.M,{Kind=ao,Depth=an,Expanded=ao~='folder',Active=false,Hovered=false,
InTree=am.ExplorerGlide~=nil and(as==nil or as==am.ExplorerList)},RowX(an)au.
Frame=ad('TextButton',{Name='Row',Text='',AutoButtonColor=false,Size=UDim2.new(1
,0,0,at.ExplorerRow),ClipsDescendants=true,BackgroundTransparency=1,LayoutOrder=
ar,Parent=as or am.ExplorerList,PaintTag={BackgroundColor3='ListHover'}})ad(
'UICorner',{CornerRadius=UDim.new(0,4),Parent=au.Frame})au.Stroke=ad('UIStroke',
{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,Enabled=false,Parent=au
.Frame,PaintTag={Color='FocusBorder'}})pcall(function()au.Stroke.
BorderStrokePosition=Enum.BorderStrokePosition.Inner end)au.Chevron=ad(
'ImageButton',{Name='Chevron',AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(
0,av,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,Image=n:
GetIcon'chevron-right'or'',Visible=ao~='file',Parent=au.Frame,PaintTag={
ImageColor3='Text'}})au.Icon=ad('ImageLabel',{Name='Icon',AnchorPoint=Vector2.
new(0,0.5),Position=UDim2.new(0,av+1,0.5,0),Size=UDim2.fromOffset(13,13),
BackgroundTransparency=1,Image=ap or'',Visible=ao=='file'and ap~=nil,Parent=au.
Frame,PaintTag={ImageColor3='SubText'}})local aw=av+18 au.Label=ad('TextLabel',{
Name='Label',AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,aw,0.5,0),Size=
UDim2.new(1,-(aw+6),1,0),Text=aq or'',RichText=true,TextTruncate=Enum.
TextTruncate.AtEnd,TextXAlignment=Enum.TextXAlignment.Left,FontFace=Font.new(ak,
ao=='root'and Enum.FontWeight.Bold or Enum.FontWeight.Regular,Enum.FontStyle.
Normal),TextSize=ao=='root'and(at.ShellText-3)or(at.ShellText-1),
BackgroundTransparency=1,Parent=au.Frame,PaintTag={TextColor3='Text'}})for ax=1,
an-1 do ad('Frame',{Name='Guide',Size=UDim2.new(0,1,1,0),Position=UDim2.
fromOffset(RowX(ax)+7,0),BorderSizePixel=0,BackgroundTransparency=0.35,Parent=au
.Frame,PaintTag={BackgroundColor3='TreeIndentGuide'}})end local ax,ay=TweenInfo.
new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),TweenInfo.new(0.15,Enum
.EasingStyle.Quad,Enum.EasingDirection.Out)function au.Paint(az)local aA=1 if au
.Active then if not au.InTree then C.Paint(au.Frame,{BackgroundColor3=
'ListActiveSelection'})aA=0 end elseif au.Hovered then C.Paint(au.Frame,{
BackgroundColor3='ListHover'})aA=0 end local aB=au.Expanded and 90 or 0 if au.
Painted then if au.FillTarget~=aA then b:Create(au.Frame,ax,{
BackgroundTransparency=aA}):Play()end if au.TurnTarget~=aB then b:Create(au.
Chevron,ay,{Rotation=aB}):Play()end else au.Painted=true au.Frame.
BackgroundTransparency=aA au.Chevron.Rotation=aB end au.FillTarget,au.TurnTarget
=aA,aB au.Stroke.Enabled=au.Active and not au.InTree if au.InTree then local aC=
am.ExplorerGlide if au.Active then aC:Set(au.Frame,true)elseif aC.Target==au.
Frame then task.defer(function()if aC.Target==au.Frame and not au.Active then aC
:Set(nil)end end)end end if au.Kind=='file'and au.Icon.Visible then C.Paint(au.
Icon,{ImageColor3=au.Active and'Accent'or'SubText'})end end C.AddSignal(au.Frame
.MouseEnter,function()local az=am.HoverRow if az and az~=au then az.Hovered=
false az:Paint()end am.HoverRow=au au.Hovered=true au:Paint()end)C.AddSignal(au.
Frame.MouseLeave,function()if am.HoverRow==au then am.HoverRow=nil end au.
Hovered=false au:Paint()end)au:Paint()return au end local am=TweenInfo.new(0.16,
Enum.EasingStyle.Quad,Enum.EasingDirection.Out)function ah.ShowRow(an,ao,ap)
local aq,ar=H.M.ExplorerRow,an.ExplorerPane and an.ExplorerPane.Visible and an.
Selected==true if ao.Shown==nil then ao.Shown=ao.Frame.Visible end if ao.Shown==
ap then return end ao.Shown=ap ao.AnimToken=(ao.AnimToken or 0)+1 local as=ao.
AnimToken if not ap and ao.Hovered then ao.Hovered=false if an.HoverRow==ao then
an.HoverRow=nil end end if not ar then ao.Frame.Size=UDim2.new(1,0,0,aq)ao.Frame
.Visible=ap return end if ap then ao.Frame.Size=UDim2.new(1,0,0,0)ao.Frame.
Visible=true b:Create(ao.Frame,am,{Size=UDim2.new(1,0,0,aq)}):Play()else local
at=b:Create(ao.Frame,am,{Size=UDim2.new(1,0,0,0)})at.Completed:Connect(function(
)if ao.AnimToken==as then ao.Frame.Visible=false ao.Frame.Size=UDim2.new(1,0,0,
aq)end end)at:Play()end end function ah.ApplyExplorerTree(an)local ao=(an.
ExplorerRoot==nil)or an.ExplorerRoot.Expanded for ap,aq in ipairs(an.
ExplorerItems or{})do local ar=ao if ar and aq.Folder then ar=aq.Folder.Expanded
end ah.ShowRow(an,aq,ar)aq:Paint()end if an.ExplorerRoot then an.ExplorerRoot:
Paint()end end function ah.ApplyExplorerExpansion(an)if an.ExplorerTab then ah.
ApplyExplorerTree(an.ExplorerTab)end end function ah.LayoutExplorer(an)if not an
.OutlinePane then return end local ao=H.M local ap=ao.ExplorerRow local aq=ap if
an.OutlineOpen then aq=ap+math.clamp(an.OutlineCount or 0,1,8)*ap end local ar,
as,at=UDim2.new(1,0,0,aq),UDim2.new(1,0,1,-(ao.ExplorerHeader+aq)),an.
OutlineOpen and 90 or 0 an.OutlineList.Visible=an.OutlineOpen if an.ExplorerPane
.Visible and an.Selected==true then local au=TweenInfo.new(0.18,Enum.EasingStyle
.Quad,Enum.EasingDirection.Out)b:Create(an.OutlinePane,au,{Size=ar}):Play()b:
Create(an.ExplorerList,au,{Size=as}):Play()b:Create(an.OutlineChevron,au,{
Rotation=at}):Play()else an.OutlinePane.Size=ar an.ExplorerList.Size=as an.
OutlineChevron.Rotation=at end end function ah.RefreshOutline(an)if not an.
OutlineList then return end if not an.OutlineOpen then ah.LayoutExplorer(an)
return end for ao,ap in ipairs(an.OutlineList:GetChildren())do if not(ap:IsA
'UIListLayout'or ap:IsA'UIPadding')then ap:Destroy()end end local ao=an.
SelectedSubTab and an.SubTabs[an.SelectedSubTab]or nil local ap,aq=(ao and ao.
ExplorerSections)or an.ExplorerTabSections or{},0 an.OutlineRows={}for ar,as in
ipairs(ap)do aq=aq+1 local at=ah.BuildExplorerRow(an,0,'file',as.IconImage,as.
Text,ar,an.OutlineList)an.OutlineRows[as]=at at.Active=as==an.ActiveSectionRow
at:Paint()C.AddSignal(at.Frame.MouseButton1Click,function()ah.PickSection(an,as)
ah.CloseOverlay()end)end if aq==0 then ad('TextLabel',{Name='Empty',Text=
'No symbols found in this page.',FontFace=Font.new(ak,Enum.FontWeight.Regular,
Enum.FontStyle.Italic),TextSize=H.M.ShellText-1,TextXAlignment=Enum.
TextXAlignment.Left,Size=UDim2.new(1,-18,0,H.M.ExplorerRow),
BackgroundTransparency=1,LayoutOrder=1,Parent=an.OutlineList,PaintTag={
TextColor3='SubText'}},{ad('UIPadding',{PaddingLeft=UDim.new(0,18)})})end an.
OutlineCount=aq ah.LayoutExplorer(an)end function ah.BuildExplorerPane(an)local
ao,ap=ah.Window,H.M if not ao or not ao.Explorer then return end local aq,ar=ao.
ExplorerTopInset or 0,ao.ExplorerBottomInset or 0 an.ExplorerItems={}an.
ExplorerTabSections={}an.ExplorerSectionCount=0 an.OutlineOpen=false an.
OutlineCount=0 an.ExplorerPane=ad('Frame',{Name='ExplorerPane',Size=UDim2.new(1,
-1,1,-(aq+ar)),Position=UDim2.fromOffset(0,aq),BackgroundTransparency=1,Visible=
false,Parent=ao.Explorer})an.ExplorerPaneTop=aq C.AddSignal(an.ExplorerPane.
MouseLeave,function()local as=an.HoverRow if as then an.HoverRow=nil as.Hovered=
false as:Paint()end end)an.ExplorerHeader=ad('TextLabel',{Name='Header',Text=
HeaderText(an.Name),RichText=true,FontFace=Font.new(ak,Enum.FontWeight.SemiBold,
Enum.FontStyle.Normal),TextSize=ap.ShellText-2,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2.new(1,-46,0,
ap.ExplorerHeader),Position=UDim2.fromOffset(14,0),BackgroundTransparency=1,
Parent=an.ExplorerPane,PaintTag={TextColor3='SideBarHeaderFg'}})local as=ad(
'ImageButton',{Name='CollapseAll',AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-8,0,ap.ExplorerHeader/2),Size=UDim2.fromOffset(14,14),
BackgroundTransparency=1,Image=n:GetIcon'chevrons-down-up'or'',ImageTransparency
=0.35,Parent=an.ExplorerPane,PaintTag={ImageColor3='Text'}})C.AddSignal(as.
MouseEnter,function()as.ImageTransparency=0 end)C.AddSignal(as.MouseLeave,
function()as.ImageTransparency=0.35 end)C.AddSignal(as.MouseButton1Click,
function()for at,au in ipairs(an.ExplorerItems)do if au.Kind=='folder'then au.
Expanded=false end end ah.ApplyExplorerTree(an)end)ag.Tooltip():Attach(as,
'Collapse Folders')an.ExplorerList=ad('ScrollingFrame',{Name='Tree',Size=UDim2.
new(1,0,1,-(ap.ExplorerHeader+ap.ExplorerRow)),Position=UDim2.fromOffset(0,ap.
ExplorerHeader),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,
ScrollBarImageTransparency=0.6,CanvasSize=UDim2.fromScale(0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.
ScrollingDirection.Y,Parent=an.ExplorerPane,PaintTag={ScrollBarImageColor3=
'SubText'}},{ad('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=
UDim.new(0,0)}),ad('UIPadding',{PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(
0,4)})})local at=ad('Frame',{Name='SelectionClip',BackgroundTransparency=1,
ClipsDescendants=true,ZIndex=0,Position=an.ExplorerList.Position,Size=an.
ExplorerList.Size,Parent=an.ExplorerPane})C.AddSignal(an.ExplorerList:
GetPropertyChangedSignal'Position',function()at.Position=an.ExplorerList.
Position end)C.AddSignal(an.ExplorerList:GetPropertyChangedSignal'Size',function
()at.Size=an.ExplorerList.Size end)local au=ad('Frame',{Name='Selection',
BorderSizePixel=0,PaintTag={BackgroundColor3='ListActiveSelection'}},{ad(
'UICorner',{CornerRadius=UDim.new(0,4)})})local av=ad('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,Parent=au,PaintTag={
Color='FocusBorder'}})pcall(function()av.BorderStrokePosition=Enum.
BorderStrokePosition.Inner end)an.ExplorerGlide=C.Glide(at,au,function(aw,ax,ay,
az)return UDim2.fromScale(aw,ax),UDim2.fromScale(ay,az)end)local aw=ah.
BuildExplorerRow(an,0,'root',nil,HeaderText(ao.ExplorerRootTitle or''),-1)an.
ExplorerRoot=aw local function ToggleRoot()aw.Expanded=not aw.Expanded ah.
ApplyExplorerTree(an)end C.AddSignal(aw.Frame.MouseButton1Click,ToggleRoot)C.
AddSignal(aw.Chevron.MouseButton1Click,ToggleRoot)an.OutlinePane=ad('Frame',{
Name='Outline',AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=
UDim2.new(1,0,0,ap.ExplorerRow),BackgroundTransparency=1,ClipsDescendants=true,
Parent=an.ExplorerPane})ad('Frame',{Name='TopBorder',Size=UDim2.new(1,0,0,1),
BorderSizePixel=0,ZIndex=2,Parent=an.OutlinePane,PaintTag={BackgroundColor3=
'PanelBorder'}})local ax=ad('TextButton',{Name='Header',Text='',AutoButtonColor=
false,Size=UDim2.new(1,0,0,ap.ExplorerRow),BackgroundTransparency=1,Parent=an.
OutlinePane})an.OutlineChevron=ad('ImageLabel',{Name='Chevron',AnchorPoint=
Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),Size=UDim2.fromOffset(14,14),
BackgroundTransparency=1,Image=n:GetIcon'chevron-right'or'',Parent=ax,PaintTag={
ImageColor3='Text'}})ad('TextLabel',{Name='Title',AnchorPoint=Vector2.new(0,0.5)
,Position=UDim2.new(0,26,0.5,0),Size=UDim2.new(1,-32,1,0),Text='OUTLINE',
FontFace=Font.new(ak,Enum.FontWeight.Bold,Enum.FontStyle.Normal),TextSize=ap.
ShellText-3,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,
Parent=ax,PaintTag={TextColor3='Text'}})an.OutlineList=ad('ScrollingFrame',{Name
='List',Position=UDim2.fromOffset(0,ap.ExplorerRow),Size=UDim2.new(1,0,1,-ap.
ExplorerRow),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,
ScrollBarImageTransparency=0.6,CanvasSize=UDim2.fromScale(0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.
ScrollingDirection.Y,Visible=false,Parent=an.OutlinePane,PaintTag={
ScrollBarImageColor3='SubText'}},{ad('UIListLayout',{SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,0)}),ad('UIPadding',{PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4)})})C.AddSignal(ax.MouseButton1Click,function()an.
OutlineOpen=not an.OutlineOpen ah.RefreshOutline(an)end)ah.LayoutExplorer(an)end
function ah.CloseOverlay()local an=ah.Window if an and an.ExplorerOverlay and an
:IsSidebarExpanded()then an:SetSidebarExpanded(false)end end function ah.
ExplorerAddSubTab(an,ao,ap)if not an.ExplorerList then return end local aq=ah.
BuildExplorerRow(an,1,'folder',nil,ao.Name,ap*1000)ao.ExplorerRow=aq ao.
ExplorerSections={}ao.ExplorerTab=an table.insert(an.ExplorerItems,aq)C.
AddSignal(aq.Frame.MouseButton1Click,function()aq.Expanded=true an:SelectSubTab(
ap)ah.ApplyExplorerTree(an)ah.CloseOverlay()end)C.AddSignal(aq.Chevron.
MouseButton1Click,function()aq.Expanded=not aq.Expanded ah.ApplyExplorerTree(an)
end)ah.ApplyExplorerTree(an)end function ah.RevealSection(an,ao,ap)local aq=0 if
ao and an.SelectedSubTab~=ao.Index then an:SelectSubTab(ao.Index)aq=0.3 end task
.delay(aq,function()local ar=an.ContainerFrame if not(ar and ar.Parent and ap
and ap.Parent)then return end local as=ah.Window local at=(as and as.RootScale
and as.RootScale.Scale)or 1 if at<=0 then at=1 end local au=(ap.AbsolutePosition
.Y-ar.AbsolutePosition.Y)/at local av=math.max(0,ar.CanvasPosition.Y+au-6)b:
Create(ar,TweenInfo.new(0.3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{
CanvasPosition=Vector2.new(0,av)}):Play()end)end function ah.ExplorerAddSection(
an,ao,ap,aq,ar)if not an.ExplorerList then return end ap=o.Text(ap)if type(ap)~=
'string'or ap==''then return end local as=aq if as==nil and not j then as=n:
GetIcon'file-text'end local at,au,av,aw if ao and ao.ExplorerRow then ao.
ExplorerSectionCount=(ao.ExplorerSectionCount or 0)+1 at=2 au=ao.Index*1000+ao.
ExplorerSectionCount av=ao.ExplorerRow aw=ao.ExplorerSections else an.
ExplorerSectionCount=an.ExplorerSectionCount+1 at=1 au=900000+an.
ExplorerSectionCount aw=an.ExplorerTabSections end local ax=ah.BuildExplorerRow(
an,at,'file',as,ap,au)ax.Folder=av ax.Text=ap ax.IconImage=as ax.Root=ar ax.
SubTab=ao table.insert(an.ExplorerItems,ax)table.insert(aw,ax)C.AddSignal(ax.
Frame.MouseButton1Click,function()ah.PickSection(an,ax)ah.CloseOverlay()end)ah.
ApplyExplorerTree(an)ah.RefreshOutline(an)end function ah.SetActiveSection(an,ao
)local ap=an.ActiveSectionRow if ap==ao then return end if ap then ap.Active=
false ap:Paint()end an.ActiveSectionRow=ao if ao then ao.Active=true ao:Paint()
end for aq,ar in next,an.SubTabs or{}do local as=ar.ExplorerRow if as then as.
Active=ar.Selected==true and not(ao and ao.Folder==as)as:Paint()end end for aq,
ar in next,an.OutlineRows or{}do ar.Active=aq==ao ar:Paint()end end function ah.
PickSection(an,ao)an.SectionPinUntil=os.clock()+0.8 ah.SetActiveSection(an,ao)ah
.RevealSection(an,ao.SubTab,ao.Root)end function ah.SyncActiveSection(an)if(an.
SectionPinUntil or 0)>os.clock()or not an.Selected then return end local ao=an.
ContainerFrame if not(ao and ao.Parent)then return end local ap=an.
SelectedSubTab and an.SubTabs[an.SelectedSubTab]or nil local aq=(ap and ap.
ExplorerSections)or an.ExplorerTabSections or{}if ao.CanvasPosition.Y<=1 or#aq==
0 then ah.SetActiveSection(an,nil)return end local ar,as,at=ao.AbsolutePosition.
Y+12,nil,nil for au,av in ipairs(aq)do local aw=av.Root if aw and aw.Parent and
aw.Visible then local ax=aw.AbsolutePosition.Y if ax<=ar and(at==nil or ax>at)
then as,at=av,ax end end end ah.SetActiveSection(an,as or aq[1])end function ah.
PaintSubTabs(an)local ao=an.ActiveSectionRow if ao and ao.SubTab and not ao.
SubTab.Selected then ao.Active=false ao:Paint()an.ActiveSectionRow=nil ao=nil
end for ap,aq in next,an.SubTabs or{}do if aq.EditorTab then aq.EditorTab.Active
=aq.Selected==true aq.EditorTab:Paint()end local ar=aq.ExplorerRow if ar then
local as=aq.Selected==true ar.Active=as and not(ao and ao.Folder==ar)if as and
not ar.Expanded then ar.Expanded=true ah.ApplyExplorerExpansion(aq)else ar:
Paint()end end end if an.LoneStrip then an.LoneStrip.Entry:Paint()end if an.
Breadcrumb then an.Breadcrumb.Update()end ah.RefreshOutline(an)end function ah.
New(an,ao,ap,aq,ar)local as,at,au=ah.Window,n.Elements,H.M ar=ar or{}local av=o.
IsTagged(ao)and ao or nil ao=o.Text(ao)ah.TabCount=ah.TabCount+1 local aw=ah.
TabCount local ax={Selected=false,Name=ao,Type='Tab',Index=aw}ap=ResolveIcon(ap)
ax.Icon=ap local ay=ar.Bottom==true or(ar.Bottom==nil and type(ao)=='string'and
ao:lower()=='settings')ax.Pinned=ay if ay and as.ActivityBottom then aq=as.
ActivityBottom as.ActivityPinned=(as.ActivityPinned or 0)+1 if as.LayoutActivity
then as.LayoutActivity()end end ax.Frame=ad('TextButton',{Name='ActivityItem',
Size=UDim2.new(1,0,0,au.Activity),BackgroundTransparency=1,AutoButtonColor=false
,LayoutOrder=aw,Text='',Parent=aq},{ad('TextLabel',{Name='TabLabel',Text=ao,
RichText=true,Visible=false,BackgroundTransparency=1,Size=UDim2.fromScale(1,1)})
,ad('ImageLabel',{Name='TabIcon',AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.
fromOffset(au.ActivityIcon,au.ActivityIcon),Position=UDim2.fromScale(0.5,0.5),
BackgroundTransparency=1,Image=ap or'',Visible=ap~=nil,ImageTransparency=0.45,
ZIndex=2,PaintTag={ImageColor3='ActivityFg'}}),ad('TextLabel',{Name='Letter',
AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(au.ActivityIcon+6,au.
ActivityIcon+6),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,
Visible=ap==nil,Text=FirstLetter(ao),FontFace=Font.new(ak,Enum.FontWeight.Bold,
Enum.FontStyle.Normal),TextSize=au.ActivityIcon-4,TextTransparency=0.45,ZIndex=2
,PaintTag={TextColor3='ActivityFg'}}),ad('Frame',{Name='Pill',AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(au.
Activity-12,au.Activity-12),BorderSizePixel=0,BackgroundTransparency=1,ZIndex=0,
PaintTag={BackgroundColor3='ListActiveSelection'}},{ad('UICorner',{CornerRadius=
UDim.new(0,8)})})})as.SidebarTabs=as.SidebarTabs or{}table.insert(as.SidebarTabs
,{Frame=ax.Frame,Label=ax.Frame.TabLabel,Icon=ax.Frame.TabIcon,HasIcon=ap~=nil})
if as.RefreshSidebar then as.RefreshSidebar()end local az=15 ax.BadgeFrame=ad(
'Frame',{Name='Badge',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,
math.floor(au.ActivityIcon/2)-1,0.5,math.floor(au.ActivityIcon/2)-2),Size=UDim2.
fromOffset(az,az),BorderSizePixel=0,Visible=false,ZIndex=3,Parent=ax.Frame,
PaintTag={BackgroundColor3='ActivityBadge'}},{ad('UICorner',{CornerRadius=UDim.
new(1,0)}),ad('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=
2,PaintTag={Color='ActivityBarBg'}})})local aA=ad('TextLabel',{Name='Count',Text
='',FontFace=Font.new(ak,Enum.FontWeight.Bold,Enum.FontStyle.Normal),TextSize=9,
TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.
Center,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=3,Parent=ax.
BadgeFrame,PaintTag={TextColor3='ActivityBadgeFg'}})function ax.SetBadge(aB,aC)
if aC==nil or aC==false or aC==0 or aC==''then ax.BadgeFrame.Visible=false ax.
BadgeValue=nil return end if type(aC)=='number'and aC>99 then aC='99+'end ax.
BadgeValue=aC local aD=tostring(aC)aA.Text=aD local aE=az if#aD>1 then local aF,
aG=pcall(function()return c:GetTextSize(aD,9,n.FontEnumBold,Vector2.new(200,az))
end)aE=math.max(az,(aF and math.ceil(aG.X)or#aD*6)+8)end ax.BadgeFrame.Size=
UDim2.fromOffset(aE,az)ax.BadgeFrame.Visible=true end if ar.Badge~=nil then ax:
SetBadge(ar.Badge)end function ax.PaintActive(aB)local aC=ax.Selected==true
local aD=aC and 0 or(ax.Hovered and 0.15 or 0.45)ax.Frame.TabIcon.
ImageTransparency=aD ax.Frame.Letter.TextTransparency=aD local aE=ax.Frame.Pill
if aC then C.Paint(aE,{BackgroundColor3='ListActiveSelection'})aE.
BackgroundTransparency=0 elseif ax.Hovered then C.Paint(aE,{BackgroundColor3=
'ListHover'})aE.BackgroundTransparency=0 else aE.BackgroundTransparency=1 end
end ax.SetTransparency=function()end function ax.RefreshChrome()if ax.
ExplorerHeader then ax.ExplorerHeader.Text=HeaderText(ax.Name)end if ax.
LoneStrip then ax.LoneStrip.Entry.Label.Text=ax.Name or''end if ax.Breadcrumb
then ax.Breadcrumb.Update()end end function ax.SetTitle(aB,aC)aC=o.Text(aC)or''
ax.Name=aC ax.Frame.TabLabel.Text=aC if ax.Icon==nil then ax.Frame.Letter.Text=
FirstLetter(aC)end ax.RefreshChrome()end if av then ax.RemoveLocale=o.Attach(ax,
'Title',av)end if ar.Tooltip~=false then local aB=ar.Tooltip if aB==nil or aB==
true then aB=function()return ax.Frame.TabLabel.Text end elseif o.IsTagged(aB)
then local aC=aB aB=function()return o.ResolveTag(aC)end end local aC=ar.
TooltipDesc if o.IsTagged(aC)then local aD=aC aC=function()return o.ResolveTag(
aD)end end ax.RemoveTooltip=ag.Tooltip():Attach(ax.Frame,aB,aC)end local aB=ad(
'UIListLayout',{Padding=UDim.new(0,H.M.Gap),SortOrder=Enum.SortOrder.LayoutOrder
})ax.Root=ad('Frame',{Name='TabRoot',Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,Visible=false,Parent=as.ContainerHolder})ax.FixedHeader
=ad('Frame',{Name='FixedHeader',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,Parent=ax.Root},{ad('UIListLayout',{
Padding=UDim.new(0,0),SortOrder=Enum.SortOrder.LayoutOrder})})ax.ContainerFrame=
ad('ScrollingFrame',{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,Parent=ax.Root,BottomImage='rbxassetid://6889812791',
MidImage='rbxassetid://6889812721',TopImage='rbxassetid://6276641225',
ScrollBarImageTransparency=0.6,ScrollBarThickness=4,BorderSizePixel=0,CanvasSize
=UDim2.fromScale(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,
ScrollingEnabled=true,PaintTag={ScrollBarImageColor3='SubText'}},{aB,ad(
'UIPadding',{PaddingRight=UDim.new(0,14),PaddingLeft=UDim.new(0,14),PaddingTop=
UDim.new(0,2),PaddingBottom=UDim.new(0,12)})})local aC=4 local function 
UpdateTabContainerBounds()local aD,aE=ax.FixedHeader.AbsoluteSize.Y,(as.
RootScale and as.RootScale.Scale)or 1 if aE>0 then aD=aD/aE end local aF=aD>0
and(math.floor(aD+0.5)+aC)or 0 ax.ContainerFrame.Position=UDim2.new(0,0,0,aF)ax.
ContainerFrame.Size=UDim2.new(1,0,1,-aF)end C.AddSignal(ax.FixedHeader:
GetPropertyChangedSignal'AbsoluteSize',UpdateTabContainerBounds)
UpdateTabContainerBounds()C.AddSignal(aB:GetPropertyChangedSignal
'AbsoluteContentSize',function()ax.ContainerFrame.CanvasSize=UDim2.new(0,0,0,aB.
AbsoluteContentSize.Y+2)end)local aD=false C.AddSignal(ax.ContainerFrame:
GetPropertyChangedSignal'CanvasPosition',function()if aD then return end aD=true
task.delay(0.05,function()aD=false ah.SyncActiveSection(ax)end)end)ax.LoneStrip=
ah.BuildLoneStrip(ax)ax.Breadcrumb=ah.BuildBreadcrumb(ax)ah.BuildExplorerPane(ax
)C.AddSignal(ax.Frame.MouseEnter,function()ax.Hovered=true ax:PaintActive()end)C
.AddSignal(ax.Frame.MouseLeave,function()ax.Hovered=false ax:PaintActive()end)C.
AddSignal(ax.Frame.MouseButton1Click,function()if ah.SelectedTab==aw then as:
ToggleSidebar()else ah:SelectTab(aw)if not as.ExplorerOverlay and not as:
IsSidebarExpanded()then as:SetSidebarExpanded(true)end end end)ah.Containers[aw]
=ax.Root ah.Tabs[aw]=ax ax.Container=ax.ContainerFrame ax.ScrollFrame=ax.
Container SetupColumns(ax,ar.Columns)ax.SubTabs={}ax.SubTabCount=0 ax.
SelectedSubTab=nil ax.SubTabSwitchToken=0 function ax.ScrollSubTabIntoView(aE,aF
)local aG=ax.SubTabBarHolder if not aG or not aF or not aF.Button then return
end local aH,aI=aF.Button,aG.AbsoluteSize.X if aI<=0 then return end local P=aG.
CanvasPosition.X local Q=(aH.AbsolutePosition.X-aG.AbsolutePosition.X)+P local R
,S=Q+aH.AbsoluteSize.X,P if Q<P then S=Q-10 elseif R>P+aI then S=R-aI+10 end
local T=math.max(0,aG.CanvasSize.X.Offset-aI)S=math.clamp(S,0,T)ax.
SubTabBarScrollMotor:setGoal(ae(S,{frequency=7}))end function ax.SelectSubTab(aE
,aF)local aG=ax.SubTabs[aF]if not aG then return end if aG.Closed then aG.Closed
=false aG.Button.Visible=true end if ax.SelectedSubTab==aF then ah.PaintSubTabs(
ax)return end local aH=ax.SelectedSubTab ax.SelectedSubTab=aF for aI,P in next,
ax.SubTabs do P.Selected=(aI==aF)end ah.PaintSubTabs(ax)pcall(function()ax:
ScrollSubTabIntoView(ax.SubTabs[aF])end)if not aH then ax.SubTabs[aF].Page.
Visible=true ax.SubTabPagesAnim.GroupTransparency=0 return end local aI=(aF>aH)
and 1 or-1 ax.SubTabSwitchToken=ax.SubTabSwitchToken+1 local P=ax.
SubTabSwitchToken task.spawn(function()ax.SubTabPagesHolder.Parent=ax.
SubTabPagesAnim ax.SubTabPosMotor:setGoal(ae(aI*15,{frequency=10}))ax.
SubTabBackMotor:setGoal(ae(1,{frequency=10}))task.wait(0.12)if ax.
SubTabSwitchToken~=P then return end for Q,R in next,ax.SubTabs do R.Page.
Visible=false end ax.SubTabs[aF].Page.Visible=true ax.SubTabPosMotor:setGoal(af(
-aI*15))ax.SubTabPosMotor:setGoal(ae(0,{frequency=5}))ax.SubTabBackMotor:
setGoal(ae(0,{frequency=8}))task.wait(0.12)if ax.SubTabSwitchToken==P then ax.
SubTabPagesHolder.Parent=ax.SubTabSlot end end)end function ax.CloseSubTab(aE,aF
)local aG=ax.SubTabs[aF]if not aG or aG.Closed then return false end local aH=0
for aI,P in next,ax.SubTabs do if not P.Closed then aH=aH+1 end end if aH<=1
then return false end aG.Closed=true aG.Button.Visible=false if ax.
SelectedSubTab==aF then local aI for P=aF+1,ax.SubTabCount do if ax.SubTabs[P]
and not ax.SubTabs[P].Closed then aI=P break end end if not aI then for P=aF-1,1
,-1 do if ax.SubTabs[P]and not ax.SubTabs[P].Closed then aI=P break end end end
if aI then ax:SelectSubTab(aI)end end return true end function ax.AddSubTab(aE,
aF,aG,aH)if type(aF)=='table'and not o.IsTagged(aF)then local aI=aF aF=aI.Title
aG=aI.Icon or aI.Image aH=aI.Columns end if type(aG)=='number'and aH==nil then
aH,aG=aG,nil end local aI=o.IsTagged(aF)and aF or nil aF=o.Text(aF)if not ax.
SubTabBarHolder then if ax.LoneStrip then ax.LoneStrip.Frame:Destroy()ax.
LoneStrip.Divider:Destroy()ax.LoneStrip=nil end local P,Q=ad('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),SortOrder=Enum
.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top}),H.M.
TabStrip ax.SubTabBarHolder=ad('ScrollingFrame',{Name='SubTabBar',Size=UDim2.
new(1,0,0,Q),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=-1E3,Parent=
ax.FixedHeader,ScrollingDirection=Enum.ScrollingDirection.X,ScrollBarThickness=0
,ScrollBarImageTransparency=1,CanvasSize=UDim2.fromScale(0,0),ElasticBehavior=
Enum.ElasticBehavior.WhenScrollable,HorizontalScrollBarInset=Enum.ScrollBarInset
.None},{P,ad('UIPadding',{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6),
PaddingTop=UDim.new(0,4)})})local function UpdateSubTabBarHeight()if ax.
SubTabBarHolder.Size.Y.Offset~=Q then ax.SubTabBarHolder.Size=UDim2.new(1,0,0,Q)
end end C.AddSignal(P:GetPropertyChangedSignal'AbsoluteContentSize',function()ax
.SubTabBarHolder.CanvasSize=UDim2.new(0,P.AbsoluteContentSize.X+12,0,0)
UpdateSubTabBarHeight()end)C.AddSignal(ax.SubTabBarHolder:
GetPropertyChangedSignal'AbsoluteSize',UpdateSubTabBarHeight)ax.
SubTabBarScrollMotor=B.SingleMotor.new(0)ax.SubTabBarScrollMotor:onStep(function
(R)ax.SubTabBarHolder.CanvasPosition=Vector2.new(R,0)end)StripDivider(ax.
FixedHeader,-999)ax.SubTabSlot=ad('Frame',{Name='SubTabSlot',Size=UDim2.new(1,0,
0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=-
998,Parent=ax.Container})ax.SubTabPagesAnim=ad('CanvasGroup',{Name=
'SubTabPagesAnim',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,ClipsDescendants=true,Parent=ax.SubTabSlot})local R=ad(
'UIListLayout',{Padding=UDim.new(0,0),SortOrder=Enum.SortOrder.LayoutOrder})ax.
SubTabPagesHolder=ad('Frame',{Name='SubTabPagesHolder',Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=ax.SubTabSlot
},{R})ax.SubTabPosMotor=B.SingleMotor.new(0)ax.SubTabPosMotor:onStep(function(S)
ax.SubTabPagesAnim.Position=UDim2.fromOffset(S,0)end)ax.SubTabBackMotor=B.
SingleMotor.new(0)ax.SubTabBackMotor:onStep(function(S)ax.SubTabPagesAnim.
GroupTransparency=S end)end local P=aG if not j then if n:GetIcon(P)then P=n:
GetIcon(P)end if P==''or nil then P=nil end end ax.SubTabCount=ax.SubTabCount+1
local Q=ax.SubTabCount local R,S={Selected=false,Name=aF,Type='SubTab',Index=Q,
Icon=P},ah.BuildEditorTab(ax.SubTabBarHolder,aF,P,true,Q)S.Button.Name='SubTab_'
..tostring(aF)R.EditorTab=S R.Button=S.Button R.SetTransparency=function()S:
Paint()end R.SetUnderline=function()end C.AddSignal(R.Button.MouseButton1Click,
function()ax:SelectSubTab(Q)end)S.OnClose=function()ax:CloseSubTab(Q)end R.Page=
ad('Frame',{Name='SubTabPage_'..aF,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=Q,Visible=false,Parent=ax.
SubTabPagesHolder},{ad('UIListLayout',{Padding=UDim.new(0,H.M.Gap),SortOrder=
Enum.SortOrder.LayoutOrder})})R.Container=R.Page R.ScrollFrame=ax.Container
SetupColumns(R,aH or ax.ColumnCount)function R.AddSection(T,U,V,W,X)local Y,Z,_,
aJ,aK,aL=ResolveSectionConfig(U,V,W,X)W,X=_,aJ local aM,aN={Type='Section',Idx=X
},Z if not j then if n:GetIcon(aN)then aN=n:GetIcon(aN)end if aN==''or nil then
aN=nil end end local aO=ag.Section(Y,R:NextSectionParent(),aN,W,aK,aL)if not aK
then ah.ExplorerAddSection(ax,R,Y,aN,aO.Root)end aM.Container=aO.Container aM.
ScrollFrame=R.ScrollFrame aM.SetCollapsed=aO.SetCollapsed aM.Toggle=aO.Toggle aM
.IsCollapsed=aO.IsCollapsed aM.SetCard=aO.SetCard aM.IsCard=aO.IsCard function
aM.SetValue(aP,aQ)aM:SetCollapsed(not not aQ,true)end setmetatable(aM,at)if X
then n.Options[X]=aM end return aM end function R.SetTitle(aJ,aK)aK=o.Text(aK)or
''R.Name=aK S.Label.Text=aK if R.ExplorerRow then R.ExplorerRow.Label.Text=aK
end if ax.Breadcrumb then ax.Breadcrumb.Update()end end if aI then R.
RemoveLocale=o.Attach(R,'Title',aI)end setmetatable(R,at)ax.SubTabs[Q]=R ah.
ExplorerAddSubTab(ax,R,Q)ah.PaintSubTabs(ax)if ax.SubTabCount==1 then ax:
SelectSubTab(Q)end return R end function ax.AddSection(aE,aF,aG,aH,aI)local aJ,
aK,aL,aM,aN,aO=ResolveSectionConfig(aF,aG,aH,aI)aH,aI=aL,aM local aP,aQ={Type=
'Section',Idx=aI},aK if not j then if n:GetIcon(aQ)then aQ=n:GetIcon(aQ)end if
aQ==''or nil then aQ=nil end end local P=ag.Section(aJ,ax:NextSectionParent(),aQ
,aH,aN,aO)if not aN then ah.ExplorerAddSection(ax,nil,aJ,aQ,P.Root)end aP.
Container=P.Container aP.ScrollFrame=ax.Container aP.SetCollapsed=P.SetCollapsed
aP.Toggle=P.Toggle aP.IsCollapsed=P.IsCollapsed aP.SetCard=P.SetCard aP.IsCard=P
.IsCard function aP.SetValue(Q,R)aP:SetCollapsed(not not R,true)end
setmetatable(aP,at)if aI then n.Options[aI]=aP end return aP end setmetatable(ax
,at)return ax end ah.SwitchToken=0 function ah.SelectTab(an,ao)local ap=ah.
Window if not ah.Tabs[ao]then return end ah.SelectedTab=ao for aq,ar in next,ah.
Tabs do ar.Selected=(aq==ao)ar:PaintActive()local as=ar.ExplorerPane if as then
local at=as.Visible as.Visible=ar.Selected if ar.Selected and not at then local
au=ar.ExplorerPaneTop or 0 as.Position=UDim2.fromOffset(-10,au)b:Create(as,
TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Position=
UDim2.fromOffset(0,au)}):Play()end end end ap.TabDisplay.Text=ah.Tabs[ao].Name
if ap.ActivityGlide then ap.ActivityGlide:Set(ah.Tabs[ao].Frame,true)end ah.
SwitchToken=ah.SwitchToken+1 local aq=ah.SwitchToken task.spawn(function()ap.
ContainerHolder.Parent=ap.ContainerAnim ap.ContainerPosMotor:setGoal(ae(15,{
frequency=10}))ap.ContainerBackMotor:setGoal(ae(1,{frequency=10}))task.wait(0.12
)if ah.SwitchToken~=aq then return end for ar,as in next,ah.Containers do as.
Visible=false end ah.Containers[ao].Visible=true ap.ContainerPosMotor:setGoal(
ae(0,{frequency=5}))ap.ContainerBackMotor:setGoal(ae(0,{frequency=8}))task.wait(
0.12)if ah.SwitchToken==aq then ap.ContainerHolder.Parent=ap.ContainerCanvas end
end)end return ah end)()ac.Button=(function()local ad,ae=C.New,B.Spring.new
return function(af,ag,ah)ah=ah or false local ai={}ai.Title=ad('TextLabel',{
FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.Normal),
TextColor3=Color3.fromRGB(200,200,200),TextSize=13,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.
Center,BackgroundColor3=Color3.fromRGB(255,255,255),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ThemeTag={
TextColor3='Text'}})ai.HoverFrame=ad('Frame',{Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,ThemeTag={BackgroundColor3='Hover'}},{ad('UICorner',{
CornerRadius=UDim.new(0,4)})})ai.Frame=ad('TextButton',{Size=UDim2.new(0,0,0,32)
,Parent=ag,ThemeTag={BackgroundColor3='DialogButton'}},{ad('UICorner',{
CornerRadius=UDim.new(0,4)}),ad('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode
.Border,Transparency=0.65,ThemeTag={Color='DialogButtonBorder'}}),ai.HoverFrame,
ai.Title})local aj,ak=C.SpringMotor(1,ai.HoverFrame,'BackgroundTransparency',ah)
C.AddSignal(ai.Frame.MouseEnter,function()ak(0.9)end)C.AddSignal(ai.Frame.
MouseLeave,function()ak(1)end)C.AddSignal(ai.Frame.MouseButton1Down,function()
ak(0.8)end)C.AddSignal(ai.Frame.MouseButton1Up,function()ak(0.9)end)return ai
end end)()ac.Dialog=(function()local ad,ae,af,ag=B.Spring.new,B.Instant.new,C.
New,{Window=nil}function ag.Init(ah,ai)ag.Window=ai return ag end function ag.
Create(ah)local ai={Buttons=0}ai.TintFrame=af('TextButton',{Text='',Size=UDim2.
fromScale(1,1),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=1,
ZIndex=10,Parent=ag.Window.Root},{af('UICorner',{CornerRadius=UDim.new(0,8)})})
local aj,ak=C.SpringMotor(1,ai.TintFrame,'BackgroundTransparency',true)ai.
ButtonHolder=af('Frame',{Size=UDim2.new(1,-40,1,-40),AnchorPoint=Vector2.new(0.5
,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1},{af(
'UIListLayout',{Padding=UDim.new(0,10),FillDirection=Enum.FillDirection.
Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.
SortOrder.LayoutOrder})})ai.ButtonHolderFrame=af('Frame',{Size=UDim2.new(1,0,0,
70),Position=UDim2.new(0,0,1,-70),BackgroundTransparency=1,ThemeTag={
BackgroundColor3='DialogHolder'}},{af('Frame',{Size=UDim2.new(1,0,0,1),ThemeTag=
{BackgroundColor3='WidgetBorder'}}),ai.ButtonHolder})ai.Title=af('TextLabel',{
FontFace=Font.new(n.FontFamily,Enum.FontWeight.SemiBold,Enum.FontStyle.Normal),
Text='Dialog',TextColor3=Color3.fromRGB(240,240,240),TextSize=17,TextXAlignment=
Enum.TextXAlignment.Left,Size=UDim2.new(1,-40,0,22),Position=UDim2.fromOffset(20
,22),BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,
ThemeTag={TextColor3='Text'}})ai.Scale=af('UIScale',{Scale=1})local al,am=C.
SpringMotor(1.1,ai.Scale,'Scale')ai.Root=af('CanvasGroup',{Size=UDim2.
fromOffset(300,165),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),GroupTransparency=1,Parent=ai.TintFrame,ThemeTag={BackgroundColor3=
'Dialog'}},{af('UICorner',{CornerRadius=UDim.new(0,6)}),af('UIStroke',{
Transparency=0,ThemeTag={Color='WidgetBorder'}}),ai.Scale,ai.Title,ai.
ButtonHolderFrame})local an,ao=C.SpringMotor(1,ai.Root,'GroupTransparency')
function ai.Open(ap)n.DialogOpen=true ai.Scale.Scale=1.1 ak(0.75)ao(0)am(1)end
function ai.Close(ap)n.DialogOpen=false ak(1)ao(1)am(1.1)ai.Root.UIStroke:
Destroy()task.wait(0.15)ai.TintFrame:Destroy()end function ai.Button(ap,aq,ar)ai
.Buttons=ai.Buttons+1 aq=o.Text(aq)or'Button'ar=ar or function()end local as=ac.
Button('',ai.ButtonHolder,true)as.Title.Text=aq local at=ai.Buttons==1 C.
Registry[as.Frame]=nil C.Registry[as.Title]=nil C.Paint(as.Frame,{
BackgroundColor3=at and'ButtonPrimaryBg'or'ButtonSecondaryBg'})C.Paint(as.Title,
{TextColor3=at and'ButtonPrimaryFg'or'ButtonSecondaryFg'})local au=as.Frame:
FindFirstChildOfClass'UIStroke'if au then C.Registry[au]=nil C.Paint(au,{Color=
at and'ButtonPrimaryBg'or'InputBorder'})au.Transparency=0 end for av,aw in next,
ai.ButtonHolder:GetChildren()do if aw:IsA'TextButton'then aw.Size=UDim2.new(1/ai
.Buttons,-(((ai.Buttons-1)*10)/ai.Buttons),0,32)end end C.AddSignal(as.Frame.
MouseButton1Click,function()n:SafeCallback(ar)pcall(function()ai:Close()end)end)
return as end return ai end return ag end)()ac.Notification=(function()local ae,
af,ag,ah,ai,aj,ak,al,am,an,ao,ap,aq,ar,as,at,au,av,aw=C.New,{},
'rbxassetid://110786993356448',300,5,6,8,8,10,10,12,2,4,14,14,12,12,11,12 local
ax,ay,az,aA,aB,aC,aD,aE,aF,aG=ar+8,22,32,ah+40,n.FontFamily,TweenInfo.new(0.22,
Enum.EasingStyle.Quint,Enum.EasingDirection.Out),TweenInfo.new(0.16,Enum.
EasingStyle.Quad,Enum.EasingDirection.In),TweenInfo.new(0.16,Enum.EasingStyle.
Quad,Enum.EasingDirection.Out),{['check-circle']='Success',['check-circle-2']=
'Success',['circle-check']='Success',check='Success',['badge-check']='Success',[
'alert-triangle']='Warning',['triangle-alert']='Warning',['x-circle']='Error',[
'circle-x']='Error',['x-octagon']='Error',['alert-octagon']='Error',[
'octagon-alert']='Error',['alert-circle']='Error',ban='Error'},{Info='info',
Warning='alert-triangle',Error='x-circle',Success='check-circle'}local function 
ResolveIcon(aH)if type(aH)=='number'then return'rbxassetid://'..tostring(math.
floor(aH))end if type(aH)~='string'or aH==''then return nil end if aH:find
'^rbxassetid://'or aH:find'^rbxasset://'or aH:find'^https?://'then return aH end
if aH:find'^%d+$'then return'rbxassetid://'..aH end if j then return nil end
local aI,aJ=pcall(function()return n:GetIcon(aH)end)return aI and aJ or nil end
local function ResolveSeverity(aH)local aI=type(aH.Severity)=='string'and aH.
Severity or nil if aI then aI=aI:sub(1,1):upper()..aI:sub(2):lower()if aG[aI]
then return aI end end if type(aH.Icon)=='string'and aF[aH.Icon]then return aF[
aH.Icon]end return'Info'end local function ToText(aH)aH=o.Text(aH)if aH==nil
then return nil end return tostring(aH)end function af.Init(aH,aI)n.
ActiveNotifications=n.ActiveNotifications or{}n.MaxNotifications=n.
MaxNotifications or ai local aJ=i and 10 or 16 af.GUI=ae('ScreenGui',{Name=
'HungUINotifications',DisplayOrder=2147483646,Parent=aI.Parent})l(af.GUI)n.
NotificationGUI=af.GUI af.Holder=ae('Frame',{Position=UDim2.new(1,-aJ,1,-aJ),
Size=UDim2.new(0,ah,1,-aJ*2),AnchorPoint=Vector2.new(1,1),BackgroundTransparency
=1,Parent=af.GUI},{ae('UIListLayout',{HorizontalAlignment=Enum.
HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Bottom,Padding=UDim.new(0,0)})})local 
function FitHolder()local aK=GetScreenSize()af.Holder.Size=UDim2.new(0,math.
clamp(aK.X-aJ*2,180,ah),1,-aJ*2)end FitHolder()OnScreenSizeChanged(FitHolder)end
local aH=0 function af.New(aI,aJ)if type(aJ)~='table'or o.IsTagged(aJ)then aJ={
Title=aJ}end local aK=ToText(aJ.Title)if aK==nil or aK==''then aK=o.t
'fluent.notify.title'end aJ.Title=aK aJ.Content=ToText(aJ.Content)or''aJ.
SubContent=ToText(aJ.SubContent)or''local aL=tonumber(aJ.Duration)if aL and aL<=
0 then aL=nil end aJ.Duration=aL local aM,aN={Closed=false},ResolveSeverity(aJ)
local aO=ResolveIcon(aJ.Icon)or ResolveIcon(aG[aN])local aP=aO and ax or 0 aH=aH
+1 aM.Holder=ae('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),
ClipsDescendants=true,LayoutOrder=aH,Parent=af.Holder})aM.Root=ae('Frame',{
BackgroundTransparency=1,AnchorPoint=Vector2.new(0,1),Size=UDim2.new(1,0,0,az),
Position=UDim2.new(0,aA,1,0),Parent=aM.Holder})ae('ImageLabel',{Name='Shadow',
Image='rbxassetid://8992230677',ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.
new(Vector2.new(99,99),Vector2.new(99,99)),AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,44,1,40),
BackgroundTransparency=1,ImageColor3=Color3.new(0,0,0),ImageTransparency=0.82,
Parent=aM.Root})local aQ=ae('Frame',{Name='Card',Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,ClipsDescendants=true,Parent=aM.Root,PaintTag={
BackgroundColor3='TooltipBackground'}},{ae('UICorner',{CornerRadius=UDim.new(0,4
)}),ae('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=0,
PaintTag={Color='WidgetBorder'}})})aM.AcrylicPaint={Frame=aQ,SetTransparency=
function()end}local P=ae('Frame',{Name='Body',Position=UDim2.fromOffset(am,ak),
Size=UDim2.new(1,-(am+an),0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Parent=aQ},{ae('UIListLayout',{SortOrder=Enum.SortOrder
.LayoutOrder,Padding=UDim.new(0,2)})})local Q=ae('Frame',{Name='TopRow',Size=
UDim2.new(1,0,0,as),BackgroundTransparency=1,LayoutOrder=1,Parent=P})if aO then
aM.Icon=ae('ImageLabel',{Name='Severity',Image=aO,AnchorPoint=Vector2.new(0,0.5)
,Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(ar,ar),
BackgroundTransparency=1,Parent=Q,PaintTag={ImageColor3='Severity'..aN}})end aM.
Title=ae('TextLabel',{Name='Title',Position=UDim2.fromOffset(aP,0),Size=UDim2.
new(1,-(aP+24),1,0),Text=aJ.Title,RichText=true,FontFace=Font.new(aB,Enum.
FontWeight.SemiBold,Enum.FontStyle.Normal),TextSize=at,TextXAlignment=Enum.
TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextTruncate=Enum.
TextTruncate.AtEnd,BackgroundTransparency=1,Parent=Q,PaintTag={TextColor3='Text'
}})local R=i and 0.2 or 0.5 aM.CloseButton=ae('ImageButton',{Name='Close',
AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.
fromOffset(aw,aw),BackgroundTransparency=1,Image=ag,ImageTransparency=R,Parent=Q
,PaintTag={ImageColor3='Text'}})aM.ContentLabel=ae('TextLabel',{Name='Content',
FontFace=Font.new(aB),Text=aJ.Content,RichText=true,TextSize=au,TextTransparency
=0.1,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,AutomaticSize=Enum
.AutomaticSize.Y,Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,LayoutOrder=1
,PaintTag={TextColor3='Text'}})aM.SubContentLabel=ae('TextLabel',{Name=
'SubContent',FontFace=Font.new(aB),Text=aJ.SubContent,RichText=true,TextSize=av,
TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,AutomaticSize=Enum.
AutomaticSize.Y,Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,LayoutOrder=2,
PaintTag={TextColor3='SubText'}})aM.LabelHolder=ae('Frame',{Name='Labels',
AutomaticSize=Enum.AutomaticSize.Y,Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,LayoutOrder=2,Parent=P},{ae('UIPadding',{PaddingLeft=
UDim.new(0,aP),PaddingRight=UDim.new(0,4)}),ae('UIListLayout',{SortOrder=Enum.
SortOrder.LayoutOrder,Padding=UDim.new(0,1)}),aM.ContentLabel,aM.SubContentLabel
})local function RefreshLabels()aM.ContentLabel.Visible=aM.ContentLabel.Text~=''
aM.SubContentLabel.Visible=aM.SubContentLabel.Text~=''aM.LabelHolder.Visible=aM.
ContentLabel.Visible or aM.SubContentLabel.Visible end RefreshLabels()aM.Buttons
={}if type(aJ.Buttons)=='table'and#aJ.Buttons>0 then local S=ae('Frame',{Name=
'Buttons',Size=UDim2.new(1,0,0,ay),BackgroundTransparency=1,LayoutOrder=3,Parent
=P},{ae('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,
HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,6)})})for T,U in ipairs(aJ.Buttons)do if type(U)=='table'then local V=U.Primary
if V==nil then V=T==1 end local W=ae('TextButton',{Name='Action',Text=ToText(U.
Title)or'OK',FontFace=Font.new(aB,Enum.FontWeight.Medium,Enum.FontStyle.Normal),
TextSize=12,AutoButtonColor=false,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.
fromOffset(0,ay),BackgroundTransparency=0,LayoutOrder=T,Parent=S,PaintTag={
BackgroundColor3=V and'ButtonPrimaryBg'or'ButtonSecondaryBg',TextColor3=V and
'ButtonPrimaryFg'or'ButtonSecondaryFg'}},{ae('UICorner',{CornerRadius=UDim.new(0
,4)}),ae('UIPadding',{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)}),
ae('UISizeConstraint',{MinSize=Vector2.new(52,ay)})})C.AddSignal(W.MouseEnter,
function()W.BackgroundTransparency=0.15 end)C.AddSignal(W.MouseLeave,function()W
.BackgroundTransparency=0 end)C.AddSignal(W.MouseButton1Click,function()if aM.
Closed then return end if type(U.Callback)=='function'then n:SafeCallback(U.
Callback)end aM:Close()end)table.insert(aM.Buttons,W)end end end local S,T=nil,
aL and ao or al if aL then local U=ae('Frame',{Name='Countdown',AnchorPoint=
Vector2.new(0,1),Position=UDim2.new(0,am,1,-aq),Size=UDim2.new(1,-(am+an),0,ap),
BorderSizePixel=0,Parent=aQ,PaintTag={BackgroundColor3='WidgetBorder'}},{ae(
'UICorner',{CornerRadius=UDim.new(1,0)})})S=ae('Frame',{Name='Fill',Size=UDim2.
fromScale(1,1),BorderSizePixel=0,Parent=U,PaintTag={BackgroundColor3='Accent'}},
{ae('UICorner',{CornerRadius=UDim.new(1,0)})})end local U='opening'local 
function CardHeight()return math.max(P.AbsoluteSize.Y+ak+T,az)end local function 
ApplyHeight()local V=CardHeight()aM.Root.Size=UDim2.new(1,0,0,V)if U=='open'then
aM.Holder.Size=UDim2.new(1,0,0,V+aj)end end C.AddSignal(P:
GetPropertyChangedSignal'AbsoluteSize',ApplyHeight)local V,W=false,false local 
function PaintClose()aM.CloseButton.ImageTransparency=W and 0 or R end C.
AddSignal(aQ.MouseEnter,function()if not i then V=true end end)C.AddSignal(aQ.
MouseLeave,function()V=false end)C.AddSignal(aM.CloseButton.MouseEnter,function(
)W=true PaintClose()end)C.AddSignal(aM.CloseButton.MouseLeave,function()W=false
PaintClose()end)C.AddSignal(aM.CloseButton.MouseButton1Click,function()aM:Close(
)end)function aM.ApplyTransparency(X)end function aM.SetTitle(X,Y)local Z=
ToText(Y)aM.Title.Text=(Z==nil or Z=='')and o.t'fluent.notify.title'or Z end
function aM.SetContent(X,Y)aM.ContentLabel.Text=ToText(Y)or''RefreshLabels()end
function aM.SetSubContent(X,Y)aM.SubContentLabel.Text=ToText(Y)or''
RefreshLabels()end local X local function StartTimer()if not aL or X then return
end local Y=aL X=g.Heartbeat:Connect(function(Z)if aM.Closed or not aM.Holder.
Parent then X:Disconnect()return end if V then return end Y=Y-Z local _=math.
clamp(Y/aL,0,1)if S then S.Size=UDim2.fromScale(_,1)end if Y<=0 then X:
Disconnect()aM:Close()end end)end function aM.Open(Y)task.spawn(function()g.
Heartbeat:Wait()if aM.Closed or not aM.Holder.Parent then return end local Z=
CardHeight()aM.Root.Size=UDim2.new(1,0,0,Z)b:Create(aM.Root,aC,{Position=UDim2.
new(0,0,1,0)}):Play()local _=b:Create(aM.Holder,aC,{Size=UDim2.new(1,0,0,Z+aj)})
_.Completed:Connect(function()if U~='opening'then return end U='open'aM.Holder.
ClipsDescendants=false ApplyHeight()end)_:Play()StartTimer()end)end function aM.
Close(Y)if aM.Closed then return end aM.Closed=true U='closing'for Z,_ in
ipairs(n.ActiveNotifications or{})do if _==aM then table.remove(n.
ActiveNotifications,Z)break end end if X then X:Disconnect()end local Z=aM.
Holder if not Z.Parent then return end Z.ClipsDescendants=true local _=b:Create(
aM.Root,aD,{Position=UDim2.new(0,aA,1,0)})_.Completed:Connect(function()if not Z
.Parent then return end local aR=b:Create(Z,aE,{Size=UDim2.new(1,0,0,0)})aR.
Completed:Connect(function()Z:Destroy()end)aR:Play()end)_:Play()end table.
insert(n.ActiveNotifications,aM)local aR,Y=tonumber(n.MaxNotifications)or ai,0
while aR>=1 and#n.ActiveNotifications>aR and Y<100 do Y=Y+1 n.
ActiveNotifications[1]:Close()end aM:Open()return aM end return af end)()ac.
Textbox=(function()local ae=C.New return function(af,ag)ag=ag or false local ah=
{}ah.Input=ae('TextBox',{FontFace=Font.new(n.FontFamily),TextColor3=Color3.
fromRGB(200,200,200),TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Center,BackgroundColor3=Color3.fromRGB(255,
255,255),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Size=UDim2.
fromScale(1,1),Position=UDim2.fromOffset(10,0),ThemeTag={TextColor3='Text',
PlaceholderColor3='SubText'}})ah.Container=ae('Frame',{BackgroundTransparency=1,
ClipsDescendants=true,Position=UDim2.new(0,6,0,0),Size=UDim2.new(1,-12,1,0)},{ah
.Input})ah.Indicator=ae('Frame',{Size=UDim2.new(1,-4,0,1),Position=UDim2.new(0,2
,1,0),AnchorPoint=Vector2.new(0,1),BackgroundTransparency=ag and 0.5 or 0,
Visible=not ag,ThemeTag={BackgroundColor3=ag and'InputIndicator'or
'DialogInputLine'}})ah.Stroke=ae('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Transparency=ag and 0 or 0.65,ThemeTag={Color=ag and
'InElementBorder'or'DialogButtonBorder'}})ah.Frame=ae('Frame',{Size=UDim2.new(0,
0,0,30),BackgroundTransparency=0,Parent=af,ThemeTag={BackgroundColor3=ag and
'Input'or'DialogInput'}},{ae('UICorner',{CornerRadius=UDim.new(0,4)}),ah.Stroke,
ah.Indicator,ah.Container})local function Update()local ai,aj=2,ah.Container.
AbsoluteSize.X if aj<=2*ai or not ah.Input:IsFocused()or ah.Input.TextBounds.X<=
aj-2*ai then ah.Input.Position=UDim2.new(0,ai,0,0)else local ak=ah.Input.
CursorPosition if ak~=-1 then local al=string.sub(ah.Input.Text,1,ak-1)local am=
c:GetTextSize(al,ah.Input.TextSize,ah.Input.Font,Vector2.new(math.huge,math.huge
)).X local an=ah.Input.Position.X.Offset+am if an<ai then ah.Input.Position=
UDim2.fromOffset(ai-am,0)elseif an>aj-ai-1 then ah.Input.Position=UDim2.
fromOffset(aj-am-ai-1,0)end end end end task.spawn(Update)C.AddSignal(ah.Input:
GetPropertyChangedSignal'Text',Update)C.AddSignal(ah.Input:
GetPropertyChangedSignal'CursorPosition',Update)C.AddSignal(ah.Container:
GetPropertyChangedSignal'AbsoluteSize',Update)C.AddSignal(ah.Input.Focused,
function()Update()ah.Indicator.Size=UDim2.new(1,-2,0,2)ah.Indicator.Position=
UDim2.new(0,1,1,0)ah.Indicator.BackgroundTransparency=0 C.OverrideTag(ah.Frame,{
BackgroundColor3=ag and'InputFocused'or'DialogHolder'})C.OverrideTag(ah.
Indicator,{BackgroundColor3='InputIndicatorFocus'})if ag then C.OverrideTag(ah.
Stroke,{Color='FocusBorder'})end end)C.AddSignal(ah.Input.FocusLost,function()
Update()ah.Indicator.Size=UDim2.new(1,-4,0,1)ah.Indicator.Position=UDim2.new(0,2
,1,0)ah.Indicator.BackgroundTransparency=0.5 C.OverrideTag(ah.Frame,{
BackgroundColor3=ag and'Input'or'DialogInput'})C.OverrideTag(ah.Indicator,{
BackgroundColor3=ag and'InputIndicator'or'DialogInputLine'})if ag then C.
OverrideTag(ah.Stroke,{Color='InElementBorder'})end end)return ah end end)()ac.
TitleBar=(function()local ae,af=C.New,C.AddSignal return function(ag)local ah,ai
={},H.M local aj=ai.TitleBar ag.Title=o.Text(ag.Title)ag.SubTitle=o.Text(ag.
SubTitle)local ak,al=28,math.min(24,aj-6)ah.Icons={Min=n:GetIcon'minus'or ac.
Assets.Min,Max=n:GetIcon'maximize-2'or ac.Assets.Max,Restore=n:GetIcon
'minimize-2'or ac.Assets.Restore,Close=n:GetIcon'x'or ac.Assets.Close}local 
function BarButton(am,an,ao,ap,aq)local ar={Callback=ap or function()end}ar.
Frame=ae('TextButton',{Name='WindowControl',Size=UDim2.fromOffset(ak,al),
BackgroundTransparency=1,AutoButtonColor=false,LayoutOrder=an,Parent=ao,Text='',
PaintTag={BackgroundColor3=aq and'CloseHover'or'ListHover'}},{ae('UICorner',{
CornerRadius=UDim.new(0,6)}),ae('ImageLabel',{Image=am,Size=UDim2.fromOffset(14,
14),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,ImageTransparency=0.15,Name='Icon',PaintTag={
ImageColor3='TitleBarFg'}})})local as,at=ar.Frame.Icon,TweenInfo.new(0.12,Enum.
EasingStyle.Quad,Enum.EasingDirection.Out)local function Fill(au)b:Create(ar.
Frame,at,{BackgroundTransparency=au}):Play()end af(ar.Frame.MouseEnter,function(
)Fill(0)as.ImageTransparency=0 if aq then as.ImageColor3=Color3.fromRGB(255,255,
255)end end)af(ar.Frame.MouseLeave,function()Fill(1)as.ImageTransparency=0.15 if
aq then as.ImageColor3=C.GetThemeProperty'TitleBarFg'end end)af(ar.Frame.
MouseButton1Down,function()Fill(0.3)end)af(ar.Frame.MouseButton1Up,function()
Fill(0)end)af(ar.Frame.MouseButton1Click,function()ar.Callback()end)ar.
SetCallback=function(au)ar.Callback=au end return ar end ah.Frame=ae('Frame',{
Name='TitleBar',Size=UDim2.new(1,0,0,aj),BackgroundTransparency=1,ZIndex=2,
Parent=ag.Parent})ah.Fill=ae('Frame',{Name='Fill',Size=UDim2.fromScale(1,1),
BorderSizePixel=0,Parent=ah.Frame,PaintTag={BackgroundColor3='TitleBarBg'}},{ae(
'UICorner',{CornerRadius=UDim.new(0,8)})})ah.FillSquare=ae('Frame',{Name=
'FillSquare',Size=UDim2.new(1,0,0.5,0),Position=UDim2.fromScale(0,0.5),
BorderSizePixel=0,Parent=ah.Fill,PaintTag={BackgroundColor3='TitleBarBg'}})ae(
'Frame',{Name='BottomBorder',Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-1
),BorderSizePixel=0,Parent=ah.Frame,PaintTag={BackgroundColor3='PanelBorder'}})
local am=ae('Frame',{Name='Left',Size=UDim2.new(0.5,-10,1,0),Position=UDim2.
fromOffset(10,0),BackgroundTransparency=1,ClipsDescendants=true,Parent=ah.Frame}
,{ae('UIListLayout',{Padding=UDim.new(0,8),FillDirection=Enum.FillDirection.
Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.
VerticalAlignment.Center})})if ag.Icon then local an=math.min(20,aj-10)ae(
'ImageLabel',{Name='AppIcon',Image=ag.Icon,Size=UDim2.fromOffset(an,an),
BackgroundTransparency=1,LayoutOrder=1,Parent=am})end ah.TitleLabel=ae(
'TextLabel',{Name='Title',RichText=true,Text=ag.Title,FontFace=Font.new(n.
FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.Normal),TextSize=ai.ShellText+2
,TextXAlignment='Left',TextYAlignment='Center',Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=2,Parent
=am,PaintTag={TextColor3='TitleBarFg'}})if ag.SubTitle then ah.SubTitleLabel=ae(
'TextLabel',{Name='SubTitle',RichText=true,Text=ag.SubTitle,FontFace=Font.new(n.
FontFamily,Enum.FontWeight.Regular,Enum.FontStyle.Normal),TextSize=ai.ShellText-
1,TextXAlignment='Left',TextYAlignment='Center',Size=UDim2.fromScale(0,1),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=3,Parent
=am,PaintTag={TextColor3='SubText'}})end ah.CenterHost=ae('Frame',{Name=
'CommandCenter',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,
0.5),Size=UDim2.new(0.36,0,0,aj-8),BackgroundTransparency=1,Parent=ah.Frame},{
ae('UISizeConstraint',{MaxSize=Vector2.new(440,math.huge)})})local an=ae('Frame'
,{Name='Right',AnchorPoint=Vector2.new(1,0),Size=UDim2.new(0,0,1,-1),Position=
UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,
Parent=ah.Frame},{ae('UIListLayout',{Padding=UDim.new(0,4),FillDirection=Enum.
FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,
SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.
Center}),ae('UIPadding',{PaddingRight=UDim.new(0,6)})})ah.RightGroup=an local ao
=ae('TextButton',{Name='SidebarToggle',Text='',AutoButtonColor=false,Size=UDim2.
fromOffset(ak,al),BackgroundTransparency=1,LayoutOrder=0,Parent=an,PaintTag={
BackgroundColor3='ListHover'}},{ae('UICorner',{CornerRadius=UDim.new(0,6)})})
local ap=ae('ImageLabel',{Name='Icon',Image=n:GetIcon'sidebar'or'',Size=UDim2.
fromOffset(16,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,
0.5),BackgroundTransparency=1,ImageTransparency=0.2,Parent=ao,PaintTag={
ImageColor3='TitleBarFg'}})ah.SidebarToggle=ao af(ao.MouseButton1Click,function(
)local aq=ag.Window or n.Window if aq and aq.ToggleSidebar then aq:
ToggleSidebar()end end)af(ao.MouseEnter,function()ap.ImageTransparency=0 b:
Create(ao,TweenInfo.new(0.12),{BackgroundTransparency=0}):Play()end)af(ao.
MouseLeave,function()ap.ImageTransparency=0.2 b:Create(ao,TweenInfo.new(0.12),{
BackgroundTransparency=1}):Play()end)local function SidebarTipKey()local aq,ar=
ag.Window or n.Window,true if aq and aq.IsSidebarExpanded then local as,at=
pcall(aq.IsSidebarExpanded,aq)if as then ar=at end end return ar and
'fluent.sidebar.collapse'or'fluent.sidebar.expand'end ah.RemoveSidebarTooltip=ac
.Tooltip():Attach(ao,function()return o.t(SidebarTipKey()..'.title')end,function
()return o.t(SidebarTipKey()..'.desc')end)ah.MinButton=BarButton(ah.Icons.Min,1,
an,function()n.Window:Minimize()end)ah.MaxButton=BarButton(ah.Icons.Max,2,an,
function()ag.Window.Maximize(not ag.Window.Maximized)end)ah.CloseButton=
BarButton(ah.Icons.Close,3,an,function()n.Window:Dialog{Title=o.t
'fluent.close.title',Content=o.t'fluent.close.content',Buttons={{Title=o.t
'fluent.common.yes',Callback=function()pcall(function()local aq,ar=n.Window and
n.Window.Root,n.Window and n.Window.RootScale if aq and ar then local as,at,au,
av=aq.AbsoluteSize.X,aq.AbsoluteSize.Y,aq.Position.X.Offset,aq.Position.Y.Offset
b:Create(ar,TweenInfo.new(0.18,Enum.EasingStyle.Quart,Enum.EasingDirection.In),{
Scale=0}):Play()b:Create(aq,TweenInfo.new(0.18,Enum.EasingStyle.Quart,Enum.
EasingDirection.In),{Position=UDim2.fromOffset(au+as/2,av+at/2)}):Play()end end)
task.delay(0.18,function()n:Destroy()end)end},{Title=o.t'fluent.common.no'}}}end
,true)return ah end end)()ac.Window=(function()local ae,af,ag=B.Spring.new,B.
Instant.new,C.New return function(ah)local ai=ah.Size or UDim2.fromOffset(480,
360)local aj,ak,al,am,an={Minimized=false,Maximized=false,Size=FitSizeToScreen(
ai),RequestedSize=ai,CurrentPos=0,TabWidth=0,Position=UDim2.fromOffset(0,0),
DropdownsOutsideWindow=ah.DropdownsOutsideWindow==true},false local ao,ap=false
local aq=false aj.AcrylicPaint=M.AcrylicPaint{Wallpaper=true}local ar=H.M aj.
StatusEnabled=not(ah.StatusBar==false or(type(ah.StatusBar)=='table'and ah.
StatusBar.Enabled==false))aj.TitleH=ar.TitleBar aj.StatusH=aj.StatusEnabled and
ar.StatusBar or 0 aj.ActivityW=ar.Activity aj.Panes={}local as=aj.AcrylicPaint.
Frame:FindFirstChild'Background'if as and not n.UseAcrylic then as.
BackgroundTransparency=0 end function aj.PaneTransparency()return as and as.
BackgroundTransparency or 0 end function aj.AddPane(at)table.insert(aj.Panes,at)
at.BackgroundTransparency=aj.PaneTransparency()return at end if as then C.
AddSignal(as:GetPropertyChangedSignal'BackgroundTransparency',function()local at
=aj.PaneTransparency()for au=#aj.Panes,1,-1 do local av=aj.Panes[au]if av.Parent
then av.BackgroundTransparency=at else table.remove(aj.Panes,au)end end if aj.
OnPaneTransparency then pcall(aj.OnPaneTransparency,at)end end)end local 
function CenterWindow()local at=GetScreenSize()local au,av=math.max(0,(at.X-aj.
Size.X.Offset)/2),math.max(0,(at.Y-aj.Size.Y.Offset)/2)aj.Position=UDim2.
fromOffset(math.floor(au),math.floor(av))if aj.Root then aj.Root.Position=aj.
Position end end local function CurrentTabWidth(at)return FitTabWidth(ah.
TabWidth,at,ai.X.Offset)end aj.TabWidth=CurrentTabWidth(aj.Size.X.Offset)local
at,au,av,aw=ag('Frame',{Size=UDim2.fromOffset(4,0),BackgroundColor3=Color3.
fromRGB(76,194,255),Position=UDim2.fromOffset(0,(aj.TabHolderTop or 45)+0),
AnchorPoint=Vector2.new(0,0.5),ThemeTag={BackgroundColor3='Accent'}},{ag(
'UICorner',{CornerRadius=UDim.new(0,9)})}),26,i and 58 or 44,8 local ax=av-aw
local function GripCap(ay,az)return ag('Frame',{Name=ay,BackgroundTransparency=1
,ClipsDescendants=true},{ag('Frame',{Name='Dot',BorderSizePixel=0,Size=az and
UDim2.fromScale(1,2)or UDim2.fromScale(2,1)},{ag('UICorner',{CornerRadius=UDim.
new(1,0)})})})end local ay=ag('Frame',{Name='ResizeGrip',Size=UDim2.fromOffset(
av,av),BackgroundTransparency=1,Position=UDim2.new(1,-av+ax,1,-av+ax)},{ag(
'Frame',{Name='GripClip',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
ClipsDescendants=true},{ag('Frame',{Name='GripArc',AnchorPoint=Vector2.new(0.5,
0.5),Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(au,au),
BackgroundTransparency=1},{ag('UICorner',{CornerRadius=UDim.new(1,0)}),ag(
'UIStroke',{Name='GripStroke',Thickness=4,Transparency=0.55})})}),GripCap(
'GripCapTop',true),GripCap('GripCapLeft',false)})local az,aA,aB,aC,aD,aE,aF,aG=
ay.GripClip.GripArc.GripStroke,ay.GripCapTop,ay.GripCapLeft,0.55,0.2,4,4.75,
false local function SyncGripCaps()local aH=az.Thickness local aI,aJ=au/2+aH/2,
av aA.Size=UDim2.fromScale(aH/aJ,aH/2/aJ)aA.Position=UDim2.fromScale((aI-aH/2)/
aJ,-aH/2/aJ)aB.Size=UDim2.fromScale(aH/2/aJ,aH/aJ)aB.Position=UDim2.fromScale(-
aH/2/aJ,(aI-aH/2)/aJ)for aK,aL in ipairs{aA,aB}do aL.Dot.BackgroundColor3=az.
Color aL.Dot.BackgroundTransparency=az.Transparency end end for aH,aI in ipairs{
'Thickness','Transparency','Color'}do C.AddSignal(az:GetPropertyChangedSignal(aI
),SyncGripCaps)end SyncGripCaps()local aH,aI=C.SpringMotor(aC,az,'Transparency')
local aJ,aK=C.SpringMotor(aE,az,'Thickness')C.AddSignal(ay.MouseEnter,function()
aG=true aI(aD)aK(aF)end)C.AddSignal(ay.MouseLeave,function()aG=false aI(aC)aK(aE
)end)aj.TabHolder=ag('ScrollingFrame',{Name='ActivityTop',Size=UDim2.new(1,0,1,0
),BackgroundTransparency=1,ScrollBarImageTransparency=1,ScrollBarThickness=0,
BorderSizePixel=0,CanvasSize=UDim2.fromScale(0,0),ScrollingDirection=Enum.
ScrollingDirection.Y},{ag('UIListLayout',{Padding=UDim.new(0,0),SortOrder=Enum.
SortOrder.LayoutOrder})})aj.ActivityBottom=ag('Frame',{Name='ActivityBottom',
AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-4),Size=UDim2.new(1,0,0,0
),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},{ag(
'UIListLayout',{Padding=UDim.new(0,0),SortOrder=Enum.SortOrder.LayoutOrder,
VerticalAlignment=Enum.VerticalAlignment.Bottom})})local aL,aM={},{}local 
function UpdateElementVisibility(aN)aN=string.lower(aN or'')local function 
Matches(aO)return aN==''or string.find(string.lower(tostring(aO.title or'')),aN,
1,true)~=nil or(aO.description~=nil and string.find(string.lower(tostring(aO.
description)),aN,1,true)~=nil)end local aO,aP={},{}for aQ,aR in pairs(aM)do if
aQ and aQ.Parent and aR.type=='Section'then table.insert(aP,aQ)if Matches(aR)
then aO[aQ]=true end end end local function InMatchedSection(aQ)for aR in pairs(
aO)do if aQ:IsDescendantOf(aR)then return true end end return false end local aQ
={}for aR,P in pairs(aM)do if aR and aR.Parent and P.type~='Section'then local Q
=Matches(P)or InMatchedSection(aR)aR.Visible=Q if Q then table.insert(aQ,aR)end
end end for aR,P in ipairs(aP)do local Q=aO[P]==true if not Q then for R,S in
ipairs(aQ)do if S:IsDescendantOf(P)then Q=true break end end end P.Visible=Q end
task.spawn(function()task.wait(0.01)if aj and aj.TabHolder then for aR,P in
pairs(aj.TabHolder:GetChildren())do if P:IsA'ScrollingFrame'then local Q=P:
FindFirstChild'UIListLayout'if Q then P.CanvasSize=UDim2.new(0,0,0,Q.
AbsoluteContentSize.Y+2)end end end end end)end local function RegisterElement(
aN,aO,aP,aQ)if aN and aO then aM[aN]={title=aO,type=aP or'Element',description=
aQ or''}end end aj.ShowSearch=(ah.Search==nil)and true or(ah.Search and true or
false)local aN=ag('Frame',{Name='Search',Size=UDim2.fromScale(1,1),Visible=aj.
ShowSearch,ClipsDescendants=true,PaintTag={BackgroundColor3='CommandCenterBg'}},
{ag('UICorner',{CornerRadius=UDim.new(0,6)})})local aO=ag('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1,Parent=aN,PaintTag={
Color='CommandCenterBorder'}})ag('ImageLabel',{Name='SearchIcon',Size=UDim2.
fromOffset(14,14),Position=UDim2.new(0,10,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Image='rbxassetid://10734943674',Parent=aN,PaintTag={
ImageColor3='SubText'}})local aP=ag('TextBox',{Name='Input',FontFace=Font.new(n.
FontFamily),TextSize=H.M.ShellText-1,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,
ClearTextOnFocus=false,BackgroundTransparency=1,Size=UDim2.new(1,-38,1,0),
Position=UDim2.fromOffset(30,0),Text='',Parent=aN,PaintTag={TextColor3='Text',
PlaceholderColor3='SubText'}})o.OnChanged(function()aP.PlaceholderText=o.t
'fluent.search.placeholder'end)aP.PlaceholderText=o.t'fluent.search.placeholder'
local aQ if not i then aQ=ag('Frame',{Name='Shortcut',AnchorPoint=Vector2.new(1,
0.5),Position=UDim2.new(1,-6,0.5,0),Size=UDim2.new(0,0,0,16),AutomaticSize=Enum.
AutomaticSize.X,BackgroundTransparency=1,Parent=aN},{ag('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.
HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)})})for aR,P in ipairs
{'Ctrl','K'}do ag('TextLabel',{Name='Key',Text=P,FontFace=Font.fromEnum(Enum.
Font.RobotoMono),TextSize=10,TextXAlignment=Enum.TextXAlignment.Center,
TextYAlignment=Enum.TextYAlignment.Center,Size=UDim2.new(0,0,0,16),AutomaticSize
=Enum.AutomaticSize.X,BackgroundTransparency=0,BorderSizePixel=0,LayoutOrder=aR,
Parent=aQ,PaintTag={BackgroundColor3='KbdBg',TextColor3='SubText'}},{ag(
'UICorner',{CornerRadius=UDim.new(0,4)}),ag('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Thickness=1,PaintTag={Color='KbdBorder'}}),ag('UIPadding'
,{PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5)})})end end local function 
LayoutSearchKeys()local aR=aQ~=nil and aP.Text==''if aQ then aQ.Visible=aR end
aP.Size=UDim2.new(1,aR and-92 or-38,1,0)end C.AddSignal(aP:
GetPropertyChangedSignal'Text',LayoutSearchKeys)LayoutSearchKeys()C.AddSignal(aP
.Focused,function()aO.Color=C.GetThemeProperty'FocusBorder'end)C.AddSignal(aP.
FocusLost,function()aO.Color=C.GetThemeProperty'CommandCenterBorder'end)C.
AddSignal(aP:GetPropertyChangedSignal'Text',function()UpdateElementVisibility(aP
.Text)end)C.AddSignal(h.InputBegan,function(aR)if aR.KeyCode==Enum.KeyCode.
Escape and aP:IsFocused()then aP.Text=''aP:ReleaseFocus()end end)aj.
SearchElements=aL aj.AllElements=aM aj.RegisterElement=RegisterElement aj.
UpdateElementVisibility=UpdateElementVisibility aj.SearchFrame=aN aj.SearchInput
=aP local aR=-(aj.TitleH+aj.StatusH)local function PaneBorder(P)return ag(
'Frame',{Name='Border',AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0
),Size=UDim2.new(0,1,1,0),BorderSizePixel=0,ZIndex=P or 1,PaintTag={
BackgroundColor3='PanelBorder'}})end aj.ActivityBar=ag('Frame',{Name=
'ActivityBar',Size=UDim2.new(0,aj.ActivityW,1,aR),Position=UDim2.fromOffset(0,aj
.TitleH),BorderSizePixel=0,BackgroundTransparency=1,ClipsDescendants=true},{aj.
TabHolder,aj.ActivityBottom,PaneBorder()})do local function Fill(P)P.
BorderSizePixel=0 P.ZIndex=0 P.Parent=aj.ActivityBar P.PaintTag={
BackgroundColor3='ActivityBarBg'}return aj.AddPane(ag('Frame',P))end local P=
Fill{Name='Fill',Size=UDim2.fromScale(1,1)}if aj.StatusH==0 then ag('UICorner',{
CornerRadius=UDim.new(0,8),Parent=P})Fill{Name='FillTop',Size=UDim2.new(1,0,1,-8
)}Fill{Name='FillRight',AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,
1),Size=UDim2.new(0.5,0,0,8)}end end aj.ActivityLogoH=0 local P=ah.Icon if ah.
ActivityLogo~=nil and type(ah.ActivityLogo)~='boolean'then local Q=C.
ResolveImage(ah.ActivityLogo)if Q~=''then P=Q end end if P and ah.ActivityLogo~=
false then local Q=ag('TextButton',{Name='Logo',Text='',AutoButtonColor=false,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,aj.ActivityW),Parent=aj.
ActivityBar})local R=ag('ImageLabel',{Name='Image',Image=P,AnchorPoint=Vector2.
new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(H.M.
ActivityIcon+2,H.M.ActivityIcon+2),BackgroundTransparency=1,ScaleType=Enum.
ScaleType.Fit,Parent=Q})ag('UICorner',{CornerRadius=UDim.new(0,6),Parent=R})ag(
'Frame',{Name='Divider',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.fromScale(
0.5,1),Size=UDim2.fromOffset(20,1),BorderSizePixel=0,Parent=Q,PaintTag={
BackgroundColor3='PanelBorder'}})C.AddSignal(Q.MouseEnter,function()R.Size=UDim2
.fromOffset(H.M.ActivityIcon+4,H.M.ActivityIcon+4)end)C.AddSignal(Q.MouseLeave,
function()R.Size=UDim2.fromOffset(H.M.ActivityIcon+2,H.M.ActivityIcon+2)end)C.
AddSignal(Q.MouseButton1Click,function()aj:ToggleSidebar()end)local S=o.Text(ah.
Title)ac.Tooltip():Attach(Q,S,o.Text(ah.SubTitle))aj.ActivityLogo=Q aj.
ActivityLogoH=aj.ActivityW aj.TabHolder.Position=UDim2.fromOffset(0,aj.
ActivityLogoH)end aj.ActivityGlide=C.Glide(aj.ActivityBar,ag('Frame',{Name=
'Indicator',BorderSizePixel=0,ZIndex=3,PaintTag={BackgroundColor3=
'ActivityActiveBorder'}},{ag('UICorner',{CornerRadius=UDim.new(1,0)})}),function
(Q,R,S,T)return UDim2.new(Q,0,R+T/2,-9),UDim2.fromOffset(3,18)end)if ah.Account
~=false then local Q=ag('TextButton',{Name='Account',Text='',AutoButtonColor=
false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,aj.ActivityW),LayoutOrder=0,
Parent=aj.ActivityBottom})local R=ag('ImageLabel',{Name='Avatar',AnchorPoint=
Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(H.M
.ActivityIcon+2,H.M.ActivityIcon+2),BackgroundTransparency=1,Image='',
ImageTransparency=0.15,Parent=Q},{ag('UICorner',{CornerRadius=UDim.new(1,0)})})
task.spawn(function()pcall(function()local S=game:GetService'Players':
GetUserThumbnailAsync(a.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size48x48)if S and R.Parent then R.Image=S end end)end)C.AddSignal(Q.MouseEnter,
function()R.ImageTransparency=0 end)C.AddSignal(Q.MouseLeave,function()R.
ImageTransparency=0.15 end)ac.Tooltip():Attach(Q,function()return a.DisplayName
end,function()return'@'..a.Name end)aj.ActivityAccount=Q end function aj.
LayoutActivity()local Q=(aj.ActivityPinned or 0)+(aj.ActivityAccount and 1 or 0)
local R=Q>0 and(Q*aj.ActivityW+4)or 0 aj.TabHolder.Size=UDim2.new(1,0,1,-(R+(aj.
ActivityLogoH or 0)))end aj.LayoutActivity()local Q=aj.AddPane(ag('Frame',{Name=
'Explorer',Size=UDim2.new(0,aj.TabWidth,1,aR),Position=UDim2.fromOffset(aj.
ActivityW,aj.TitleH),BorderSizePixel=0,ClipsDescendants=true,PaintTag={
BackgroundColor3='SideBarBg'}},{PaneBorder(5)}))aj.Explorer=Q aj.
ExplorerTopInset=0 aj.ExplorerBottomInset=0 aj.ExplorerRootTitle=o.Text(ah.
SubTitle)or o.Text(ah.Title)or''aj.TabDisplay=ag('TextLabel',{RichText=true,Text
='Tab',Visible=false,TextSize=14,Size=UDim2.new(0,0,0,0),BackgroundTransparency=
1})aj.ContainerHolder=ag('Frame',{Size=UDim2.fromScale(1,1),
BackgroundTransparency=1})aj.ContainerAnim=ag('CanvasGroup',{Size=UDim2.
fromScale(1,1),BackgroundTransparency=1})local R=6 aj.EditorGap=R aj.
ContainerCanvas=aj.AddPane(ag('Frame',{Name='Editor',Size=UDim2.new(1,-(aj.
ActivityW+aj.TabWidth+R*2),1,aR-R*2),Position=UDim2.fromOffset(aj.ActivityW+aj.
TabWidth+R,aj.TitleH+R),BorderSizePixel=0,PaintTag={BackgroundColor3='EditorBg'}
},{ag('UICorner',{CornerRadius=UDim.new(0,8)}),ag('UIStroke',{ApplyStrokeMode=
Enum.ApplyStrokeMode.Border,Thickness=1,PaintTag={Color='PanelBorder'}}),aj.
ContainerAnim,aj.ContainerHolder}))local function ApplyTabWidth(S)aj.TabWidth=S
local T=aj.ActivityW+(aj.ExplorerOverlay and 0 or S)Q.Size=UDim2.new(0,S,1,aR)Q.
Visible=S>0 aj.ContainerCanvas.Size=UDim2.new(1,-(T+R*2),1,aR-R*2)aj.
ContainerCanvas.Position=UDim2.fromOffset(T+R,aj.TitleH+R)end aj.ApplyTabWidth=
ApplyTabWidth local S=ah.Sidebar if type(S)~='table'then S={}end local T=560 aj.
SidebarCollapsible=true aj.SidebarCollapsedWidth=0 aj.SidebarAutoCollapse=S.
AutoCollapse~=false aj.SidebarUserCollapsed=S.DefaultCollapsed==true aj.
SidebarForced=false aj.SidebarCollapsed=false aj.ExplorerOverlay=false aj.
ExplorerOverlayOpen=false aj.SidebarExpandedWidth=aj.TabWidth local function 
TargetTabWidth(U)local V=CurrentTabWidth(U)aj.SidebarExpandedWidth=V if aj.
SidebarCollapsed then return 0 end return V end local U=B.SingleMotor.new(aj.
TabWidth)U:onStep(function(V)ApplyTabWidth(math.max(0,math.floor(V+0.5)))end)
local function ApplySidebarVisuals(V)Q.ZIndex=aj.ExplorerOverlay and 3 or 1 end
local function ResolveSidebar(V)local W if aj.SidebarForced then W=not aj.
ExplorerOverlayOpen else W=aj.SidebarUserCollapsed end local X=aj.
ExplorerOverlay~=aj.SidebarForced if W==aj.SidebarCollapsed and not X then
return end aj.SidebarCollapsed=W aj.ExplorerOverlay=aj.SidebarForced
ApplySidebarVisuals(W)local Y=TargetTabWidth(aj.Size.X.Offset)if V==false then U
:setGoal(af(Y))ApplyTabWidth(Y)else U:setGoal(ae(Y,{frequency=7}))ApplyTabWidth(
aj.TabWidth)end end local function UpdateSidebarForViewport(V)if not aj.
SidebarAutoCollapse then return end local W=V<T if W~=aj.SidebarForced then aj.
SidebarForced=W aj.ExplorerOverlayOpen=false ResolveSidebar(false)end end local 
function SetTabWidth(V,W)UpdateSidebarForViewport(V)local X=TargetTabWidth(V)if
W then U:setGoal(af(X))else U:setGoal(ae(X,{frequency=7}))end end function aj.
SetSidebarExpanded(V,W,X)if aj.SidebarForced then aj.ExplorerOverlayOpen=W and
true or false else aj.SidebarUserCollapsed=not W end ResolveSidebar(X)end
function aj.ToggleSidebar(V,W)aj:SetSidebarExpanded(not aj:IsSidebarExpanded(),W
)end function aj.IsSidebarExpanded(V)return not aj.SidebarCollapsed end aj.
RefreshSidebar=function()ApplySidebarVisuals(aj.SidebarCollapsed)end
UpdateSidebarForViewport(aj.Size.X.Offset)if aj.SidebarUserCollapsed then
ResolveSidebar(false)end local V=ag('Frame',{Name='BottomDragHandle',AnchorPoint
=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,1,6),Size=UDim2.fromOffset(56,4),
BackgroundTransparency=0.55,BorderSizePixel=0},{ag('UICorner',{CornerRadius=UDim
.new(1,0)}),ag('UIScale',{Name='HoverScale',Scale=1})})aj.Root=ag('Frame',{
BackgroundTransparency=1,Size=aj.Size,Position=aj.Position,Parent=ah.Parent},{aj
.AcrylicPaint.Frame,aj.TabDisplay,aj.ContainerCanvas,aj.ActivityBar,Q,ay,V})aj.
RootScale=ag('UIScale',{Scale=0,Parent=aj.Root})CenterWindow()aj.TitleBar=ac.
TitleBar{Title=ah.Title,SubTitle=ah.SubTitle,Icon=ah.Icon,Parent=aj.Root,Window=
aj,SidebarCollapsible=aj.SidebarCollapsible,UserInfoTitle=ah.UserInfoTitle,
UserInfo=ah.UserInfo,UserInfoSubtitle=ah.UserInfoSubtitle,UserInfoSubtitleColor=
ah.UserInfoSubtitleColor}aj.AddPane(aj.TitleBar.Fill)aj.AddPane(aj.TitleBar.
FillSquare)aN.Parent=aj.TitleBar.CenterHost do local W={Rows={},Results={},
Selected=1,Open=false,LocationCache={}}aj.SearchPalette=W local X,Y,Z,_,aS=8,34,
24,24,n.FontFamily local function StripRich(aT)return(tostring(aT or''):gsub(
'<[^>]->',''))end local function Escape(aT)return(aT:gsub('&','&amp;'):gsub('<',
'&lt;'):gsub('>','&gt;'))end local function Match(aT,aU)local aV=aT:lower()local
aW,aX=aV:find(aU,1,true)if aW then local aY={}for aZ=aW,aX do aY[aZ]=true end
local aZ=300-aW if aW==1 then aZ=aZ+200 elseif aV:sub(aW-1,aW-1):match'[%s%p]'
then aZ=aZ+100 end return aZ,aY end local aY,aZ,a_,a0={},1,0 for a1=1,#aU do
local a2=aU:sub(a1,a1)local a3=aV:find(a2,aZ,true)if not a3 then return nil end
aY[a3]=true if a0 then a_=a_+(a3-a0-1)end a0,aZ=a3,a3+1 end return math.max(1,
100-a_),aY end local function Highlight(aT,aU)if not aU then return Escape(aT)
end local aV=C.GetThemeProperty'Accent'or Color3.fromRGB(0,120,212)local aW,aX=
'#'..aV:ToHex(),{}for aY=1,#aT do local aZ=Escape(aT:sub(aY,aY))if aU[aY]then aZ
='<font color="'..aW..'"><b>'..aZ..'</b></font>'end aX[#aX+1]=aZ end return
table.concat(aX)end local function Locate(aT)local aU=W.LocationCache[aT]if aU
then return aU end local aV for aW,aX in next,aj.Tabs or{}do if aX.Root and aT:
IsDescendantOf(aX.Root)then aV={TabIndex=aW,Tab=aX}for aY,aZ in next,aX.SubTabs
or{}do if aZ.Page and aT:IsDescendantOf(aZ.Page)then aV.SubIndex,aV.SubTab=aY,aZ
break end end break end end if aV then for aW,aX in pairs(aM)do if aX.type==
'Section'and aW~=aT and aW.Parent and aT:IsDescendantOf(aW)then aV.Section=
StripRich(aX.title)break end end end W.LocationCache[aT]=aV or false return aV
or false end local function PathOf(aT)local aU={StripRich(aT.Tab.Name)}if aT.
SubTab then table.insert(aU,StripRich(aT.SubTab.Name))end if aT.Section then
table.insert(aU,aT.Section)end return table.concat(aU,'  /  ')end local function 
Build()if W.Frame then return end W.Frame=ag('Frame',{Name='SearchResults',
AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,aj.TitleH-2),Size=
UDim2.new(0.36,0,0,0),BorderSizePixel=0,Visible=false,ZIndex=30,Parent=aj.Root,
PaintTag={BackgroundColor3='TooltipBackground'}},{ag('UISizeConstraint',{MinSize
=Vector2.new(280,0),MaxSize=Vector2.new(460,math.huge)}),ag('UICorner',{
CornerRadius=UDim.new(0,6)}),ag('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode
.Border,PaintTag={Color='WidgetBorder'}})})W.Header=ag('TextLabel',{Name=
'Header',Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,0,Z),FontFace=Font
.new(aS,Enum.FontWeight.Medium,Enum.FontStyle.Normal),TextSize=11,TextXAlignment
=Enum.TextXAlignment.Left,BackgroundTransparency=1,ZIndex=31,Parent=W.Frame,
PaintTag={TextColor3='SubText'}})W.List=ag('Frame',{Name='List',Position=UDim2.
fromOffset(0,Z),Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,ZIndex=31,Parent=W.Frame},{ag('UIListLayout',{SortOrder
=Enum.SortOrder.LayoutOrder}),ag('UIPadding',{PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4)})})W.Footer=ag('TextLabel',{Name='Footer',AnchorPoint
=Vector2.new(0,1),Position=UDim2.new(0,12,1,0),Size=UDim2.new(1,-24,0,_),Text=
'Up/Down to move  \u{b7}  Enter to open  \u{b7}  Esc to close',FontFace=Font.
new(aS),TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,ZIndex=31,Parent=W.Frame,PaintTag={TextColor3='SubText'
}})for aT=1,X do local aU={Index=aT}aU.Frame=ag('TextButton',{Name='Result',Text
='',AutoButtonColor=false,Size=UDim2.new(1,0,0,Y),BackgroundTransparency=1,
LayoutOrder=aT,Visible=false,ZIndex=32,Parent=W.List,PaintTag={BackgroundColor3=
'ListActiveSelection'}},{ag('UICorner',{CornerRadius=UDim.new(0,4)})})aU.Icon=
ag('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),
Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ZIndex=33,Parent=aU.Frame,
PaintTag={ImageColor3='SubText'}})aU.Title=ag('TextLabel',{Position=UDim2.
fromOffset(30,3),Size=UDim2.new(1,-38,0,15),RichText=true,FontFace=Font.new(aS,
Enum.FontWeight.Regular,Enum.FontStyle.Normal),TextSize=12,TextXAlignment=Enum.
TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency=
1,ZIndex=33,Parent=aU.Frame,PaintTag={TextColor3='Text'}})aU.Path=ag('TextLabel'
,{Position=UDim2.fromOffset(30,18),Size=UDim2.new(1,-38,0,13),FontFace=Font.new(
aS),TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.
TextTruncate.AtEnd,BackgroundTransparency=1,ZIndex=33,Parent=aU.Frame,PaintTag={
TextColor3='SubText'}})C.AddSignal(aU.Frame.MouseEnter,function()if W.Results[aT
]then W.Selected=aT W.PaintSelection()end end)C.AddSignal(aU.Frame.
MouseButton1Click,function()W.Go(aT)end)W.Rows[aT]=aU end end function W.
PaintSelection()for aT,aU in ipairs(W.Rows)do local aV=aT==W.Selected and W.
Results[aT]~=nil aU.Frame.BackgroundTransparency=aV and 0 or 1 C.Paint(aU.Icon,{
ImageColor3=aV and'Accent'or'SubText'})end end function W.Close()W.Open=false if
W.Frame then W.Frame.Visible=false end end function W.Refresh(aT)aT=tostring(aT
or''):lower():gsub('^%s+',''):gsub('%s+$','')if aT==''then W.Close()return end
Build()for aU in next,W.LocationCache do if not aU.Parent then W.LocationCache[
aU]=nil end end local aU={}for aV,aW in pairs(aM)do if aV.Parent then local aX=
StripRich(aW.title)local aY,aZ=Match(aX,aT)if not aY and aW.description and aW.
description~=''then local a_=Match(StripRich(aW.description),aT)if a_ then aY=a_
*0.25 end end if aY and aX~=''then local a_=Locate(aV)if a_ then table.insert(aU
,{Frame=aV,Title=aX,Positions=aZ,Score=aY,IsSection=aW.type=='Section',Location=
a_})end end end end table.sort(aU,function(aV,aW)if aV.Score~=aW.Score then
return aV.Score>aW.Score end return aV.Title<aW.Title end)W.Results={}for aV=1,
math.min(#aU,X)do W.Results[aV]=aU[aV]end for aV,aW in ipairs(W.Rows)do local aX
=W.Results[aV]aW.Frame.Visible=aX~=nil if aX then aW.Title.Text=Highlight(aX.
Title,aX.Positions)aW.Path.Text=PathOf(aX.Location)aW.Icon.Image=n:GetIcon(aX.
IsSection and'hash'or'circle-dot')or''end end local aV=#aU if aV==0 then W.
Header.Text='No matching settings'elseif aV>X then W.Header.Text=aV..
' results (top '..X..')'else W.Header.Text=aV..(aV==1 and' result'or' results')
end local aW=#W.Results W.Frame.Size=UDim2.new(0.36,0,0,Z+aW*Y+_+(aW>0 and 2 or
0))W.Selected=1 W.PaintSelection()W.Frame.Visible=true W.Open=true end function
W.Move(aT)local aU=#W.Results if aU==0 then return end W.Selected=((W.Selected-1
+aT)%aU)+1 W.PaintSelection()end function W.Go(aT)local aU=W.Results[aT or W.
Selected]if not aU then return end local aV=aU.Location W.Close()aP.Text=''
pcall(function()aP:ReleaseFocus()end)local aW,aX=aj.TabModule,0 if aW and aW.
SelectedTab~=aV.TabIndex then aj:SelectTab(aV.TabIndex)aX=0.3 end task.delay(aX,
function()local aY=aU.Frame if not aY.Parent then return end local aZ=aV.SubTab
~=nil and aV.Tab.SelectedSubTab~=aV.SubIndex if aW and aW.RevealSection then aW.
RevealSection(aV.Tab,aV.SubTab,aY)end task.delay(aZ and 0.65 or 0.35,function()
if not aY.Parent then return end local a_=ag('Frame',{Name='SearchFlash',Size=
UDim2.fromScale(1,1),BorderSizePixel=0,BackgroundTransparency=0.7,ZIndex=10,
Parent=aY,BackgroundColor3=C.GetThemeProperty'Accent'},{ag('UICorner',{
CornerRadius=UDim.new(0,6)})})local a0=b:Create(a_,TweenInfo.new(1.1,Enum.
EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=1})a0.
Completed:Connect(function()a_:Destroy()end)a0:Play()end)end)end C.AddSignal(aP:
GetPropertyChangedSignal'Text',function()W.Refresh(aP.Text)end)C.AddSignal(aP.
FocusLost,function(aT)if aT and W.Open then W.Go(W.Selected)return end task.
delay(0.2,function()if not aP:IsFocused()then W.Close()end end)end)C.AddSignal(
aP.Focused,function()if aP.Text~=''then W.Refresh(aP.Text)end end)C.AddSignal(h.
InputBegan,function(aT,aU)local aV=aT.KeyCode if aP:IsFocused()then if aV==Enum.
KeyCode.Down then W.Move(1)elseif aV==Enum.KeyCode.Up then W.Move(-1)elseif aV==
Enum.KeyCode.Escape then W.Close()end return end if not aU and aV==Enum.KeyCode.
K and aj.ShowSearch and not aj.Minimized and not h:GetFocusedTextBox()and(h:
IsKeyDown(Enum.KeyCode.LeftControl)or h:IsKeyDown(Enum.KeyCode.RightControl))
then pcall(function()aP:CaptureFocus()end)end end)end if ah.UserInfo then local 
function parseColor(aS)if typeof(aS)=='Color3'then return aS end return(m[n.
Theme]or m[m.Default]).SubText or Color3.fromRGB(170,170,170)end local aS=56
local aT=ag('Frame',{Name='UserInfoSection',BackgroundTransparency=1,Size=UDim2.
new(1,-24,0,aS),Position=ah.UserInfoTop and UDim2.fromOffset(12,0)or UDim2.new(0
,12,1,-(aS+2)),Parent=Q})ag('Frame',{Name='UserInfoSeparator',
BackgroundTransparency=0.5,Size=UDim2.new(1,-24,0,1),Position=ah.UserInfoTop and
UDim2.fromOffset(12,aS+2)or UDim2.new(0,12,1,-(aS+10)),Parent=Q,ThemeTag={
BackgroundColor3='TitleBarLine'}})local aU=28 local aV=ag('ImageLabel',{Name=
'Avatar',BackgroundTransparency=1,Size=UDim2.fromOffset(aU,aU),Position=UDim2.
new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),Image='rbxassetid://0',Parent=aT},
{ag('UICorner',{CornerRadius=UDim.new(1,0)}),ag('UIStroke',{Transparency=0.7,
Thickness=1,ThemeTag={Color='ElementBorder'}})})pcall(function()local aW=game:
GetService'Players'local aX,aY=aW:GetUserThumbnailAsync(aW.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100)if aY and aX then aV.
Image=aX end end)local aW,aX=tostring((ah.UserInfoTitle~=nil and ah.
UserInfoTitle)or(a.Name or'User')),(ah.UserInfoSubtitle~=nil)and tostring(ah.
UserInfoSubtitle)or''ag('TextLabel',{Name='UserName',BackgroundTransparency=1,
TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.
Bottom,FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.
Normal),TextSize=13,Text=aW,Size=UDim2.new(1,-aU-12,0.5,0),Position=UDim2.new(0,
aU+12,0,-2),Parent=aT,ThemeTag={TextColor3='Text'}})ag('TextLabel',{Name=
'UserSubtitle',BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,FontFace=Font.new(n.FontFamily,Enum.
FontWeight.Regular,Enum.FontStyle.Normal),TextSize=12,TextTransparency=0.2,Text=
aX,TextColor3=parseColor(ah.UserInfoSubtitleColor),Size=UDim2.new(1,-aU-12,0.5,0
),Position=UDim2.new(0,aU+12,0.5,2),Parent=aT})if ah.UserInfoTop then aj.
ExplorerTopInset=aS+6 else aj.ExplorerBottomInset=aS+12 end end do local aS,aT,
aU,aV,aW=type(ah.StatusBar)=='table'and ah.StatusBar or{},nil,nil,nil,{}if aj.
StatusEnabled then aT=ag('Frame',{Name='StatusBar',Size=UDim2.new(1,0,0,aj.
StatusH),Position=UDim2.new(0,0,1,-aj.StatusH),BackgroundTransparency=1,ZIndex=2
,Parent=aj.Root})local aX=aj.AddPane(ag('Frame',{Name='Fill',Size=UDim2.
fromScale(1,1),BorderSizePixel=0,Parent=aT,PaintTag={BackgroundColor3=
'StatusBarBg'}},{ag('UICorner',{CornerRadius=UDim.new(0,8)})}))aj.AddPane(ag(
'Frame',{Name='FillSquare',Size=UDim2.new(1,0,0.5,0),BorderSizePixel=0,Parent=aX
,PaintTag={BackgroundColor3='StatusBarBg'}}))ag('Frame',{Name='TopBorder',Size=
UDim2.new(1,0,0,1),BorderSizePixel=0,Parent=aT,PaintTag={BackgroundColor3=
'PanelBorder'}})local function Group(aY,aZ)return ag('Frame',{Name=aY,
AnchorPoint=Vector2.new(aZ and 1 or 0,0),Position=aZ and UDim2.new(1,-12,0,0)or
UDim2.fromOffset(4,0),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X
,BackgroundTransparency=1,Parent=aT},{ag('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,HorizontalAlignment=aZ and Enum.HorizontalAlignment.
Right or Enum.HorizontalAlignment.Left,VerticalAlignment=Enum.VerticalAlignment.
Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2)})})end aU=
Group('Left',false)aV=Group('Right',true)end aj.StatusBar=aT local function 
ResolveStatusIcon(aX)if aX==nil or aX==''or aX==false then return nil end if
type(aX)=='number'then return'rbxassetid://'..tostring(aX)end if type(aX)~=
'string'then return nil end if aX:find('rbxasset',1,true)or aX:find('http',1,
true)then return aX end if aX:match'^%d+$'then return'rbxassetid://'..aX end if
j then return nil end return n:GetIcon(aX)end local aX=setmetatable({},{__index=
function()return function()end end})function aj.AddStatusItem(aY,aZ)if type(aZ)
~='table'or o.IsTagged(aZ)then aZ={Text=aZ}end if not aT then return aX end
local a_={Visible=aZ.Visible~=false,Callback=aZ.Callback}local a0=ag(
'TextButton',{Name='StatusItem',Text='',AutoButtonColor=false,
BackgroundTransparency=1,Size=UDim2.new(0,0,1,-6),AutomaticSize=Enum.
AutomaticSize.X,LayoutOrder=tonumber(aZ.Order)or((#aW+1)*10),Visible=a_.Visible,
Parent=(aZ.Side=='Right')and aV or aU,PaintTag={BackgroundColor3=
'StatusBarHover'}},{ag('UICorner',{CornerRadius=UDim.new(0,6)}),ag('UIPadding',{
PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)}),ag('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,4)})})local a1,a2=ag('ImageLabel',{Name='Icon',Size=UDim2.fromOffset(12,12),
BackgroundTransparency=1,LayoutOrder=1,Parent=a0,PaintTag={ImageColor3=
'StatusBarFg'}}),ag('TextLabel',{Name='Label',Text='',RichText=true,FontFace=
Font.new(n.FontFamily),TextSize=H.M.ShellText-2,Size=UDim2.new(0,0,1,0),
AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=2,Parent
=a0,PaintTag={TextColor3='StatusBarFg'}})a_.Frame=a0 function a_.SetText(a3,W)W=
o.Text(W)W=(W~=nil)and tostring(W)or''a_.Text=W a2.Text=W a2.Visible=W~=''end
function a_.SetIcon(a3,W)local X=ResolveStatusIcon(W)a1.Image=X or''a1.Visible=X
~=nil end function a_.SetVisible(a3,W)a_.Visible=W and true or false a0.Visible=
a_.Visible end function a_.SetCallback(a3,W)a_.Callback=W end function a_.
Destroy(a3)if a_.RemoveTooltip then pcall(a_.RemoveTooltip)end local W=table.
find(aW,a_)if W then table.remove(aW,W)end a0:Destroy()end a_:SetText(aZ.Text)a_
:SetIcon(aZ.Icon)a_.Button=a0 local a3=TweenInfo.new(0.14,Enum.EasingStyle.Quad,
Enum.EasingDirection.Out)C.AddSignal(a0.MouseEnter,function()if a_.Callback then
b:Create(a0,a3,{BackgroundTransparency=0.88}):Play()end end)C.AddSignal(a0.
MouseLeave,function()b:Create(a0,a3,{BackgroundTransparency=1}):Play()end)C.
AddSignal(a0.MouseButton1Down,function()if a_.Callback then b:Create(a0,a3,{
BackgroundTransparency=0.8}):Play()end end)C.AddSignal(a0.MouseButton1Up,
function()if a_.Callback then b:Create(a0,a3,{BackgroundTransparency=0.88}):
Play()end end)C.AddSignal(a0.MouseButton1Click,function()if a_.Callback then n:
SafeCallback(a_.Callback,a_)end end)if aZ.Tooltip~=nil and aZ.Tooltip~=false
then local W=aZ.Tooltip if W==true then W=function()return a2.Text end end a_.
RemoveTooltip=ac.Tooltip():Attach(a0,W,aZ.TooltipDesc)end table.insert(aW,a_)
return a_ end aj.StatusBrand=aj:AddStatusItem{Icon=aS.Icon or'git-branch',Text=
ah.Title,Order=1,Callback=function()aj:ToggleSidebar()end}aj.StatusMain=aj:
AddStatusItem{Text='',Order=5}local aY,aZ,a_=nil,nil,{running=Color3.fromRGB(63,
185,80),idle=Color3.fromRGB(210,153,34),error=Color3.fromRGB(248,81,73)}function
aj.SetStatusState(a0,a1)local a2=aj.StatusMain.Button if typeof(a2)~='Instance'
then return end local a3=type(a1)=='string'and string.lower(a1)or nil local W=a3
and a_[a3]if aZ then aZ:Cancel()aZ=nil end if not W then if aY then aY.Visible=
false end aj.StatusState=nil return end if not aY then aY=ag('Frame',{Name=
'StateDot',Size=UDim2.fromOffset(7,7),BorderSizePixel=0,LayoutOrder=0,Parent=a2}
,{ag('UICorner',{CornerRadius=UDim.new(1,0)})})end aY.BackgroundColor3=W aY.
BackgroundTransparency=0 aY.Visible=true aj.StatusState=a3 if a3=='running'then
aZ=b:Create(aY,TweenInfo.new(0.9,Enum.EasingStyle.Sine,Enum.EasingDirection.
InOut,-1,true),{BackgroundTransparency=0.65})aZ:Play()end end function aj.
SetStatus(a0,a1,a2,a3)aj.StatusMain:SetText(a1)if a2~=nil then aj.StatusMain:
SetIcon(a2)end if a3~=nil then aj:SetStatusState(a3)end end local a0=aS.ShowPing
if a0==nil then a0=not n.Compact end local a1=aS.ShowFps if a1==nil then a1=not
n.Compact end local a2,a3=a0 and aj:AddStatusItem{Side='Right',Icon='wifi',Text=
'-- ms',Order=10}or nil,a1 and aj:AddStatusItem{Side='Right',Icon='activity',
Text='-- FPS',Order=20}or nil aj.NotificationCount=0 local W=aj:AddStatusItem{
Side='Right',Icon='bell',Text='',Order=30,Callback=function(W)aj.
NotificationCount=0 W:SetText''end}aj.OnNotify=function()aj.NotificationCount=aj
.NotificationCount+1 W:SetText(tostring(aj.NotificationCount))end if aT and(a2
or a3)then local X,Y,Z=game:GetService'Stats',0,0 C.AddSignal(g.RenderStepped,
function(_)Y=Y+1 Z=Z+_ if Z<1 then return end if a3 then a3:SetText(tostring(
math.floor(Y/Z+0.5))..' FPS')end Y,Z=0,0 if a2 then local a4,a5=pcall(function()
return X.Network.ServerStatsItem['Data Ping']:GetValue()end)if not(a4 and type(
a5)=='number')then a4,a5=pcall(function()return a:GetNetworkPing()*1000 end)end
if a4 and type(a5)=='number'then a2:SetText(tostring(math.floor(a5+0.5))..' ms')
end end end)end end if n.UseAcrylic then aj.AcrylicPaint.AddParent(aj.Root)end
local aS,aT=B.GroupMotor.new{X=aj.Size.X.Offset,Y=aj.Size.Y.Offset},B.GroupMotor
.new{X=aj.Position.X.Offset,Y=aj.Position.Y.Offset}_G.CDDrag=0 aj.
SelectorPosMotor=B.SingleMotor.new(17)aj.SelectorSizeMotor=B.SingleMotor.new(0)
aj.ContainerBackMotor=B.SingleMotor.new(0)aj.ContainerPosMotor=B.SingleMotor.
new(94)aS:onStep(function(aU)aj.Root.Size=UDim2.new(0,aU.X,0,aU.Y)end)aT:onStep(
function(aU)aj.Root.Position=UDim2.new(0,aU.X,0,aU.Y)end)local aU=B.SingleMotor.
new(0)aU:onStep(function(aV)aj.RootScale.Scale=aV local aW=aj.MinimizeAnimBase
if aW then aj.Root.Position=UDim2.fromOffset(aW.X+aW.SizeX*(1-aV)/2,aW.Y+aW.
SizeY*(1-aV)/2)end end)aU:onComplete(function()if aj.Minimized then aj.Root.
Visible=false else aj.MinimizeAnimBase=nil end end)aj.RootScaleMotor=aU local aV
,aW=0,0 aj.SelectorPosMotor:onStep(function(aX)local aY,aZ=aj.TabHolderTop or 45
,16 at.Position=UDim2.new(0,0,0,aY+aX+aZ)local a_=tick()local a0=a_-aW if aV~=
nil then aj.SelectorSizeMotor:setGoal(ae((math.abs(aX-aV)/(a0*60))+16))aV=aX end
aW=a_ end)aj.SelectorSizeMotor:onStep(function(aX)at.Size=UDim2.new(0,4,0,aX)end
)aj.ContainerBackMotor:onStep(function(aX)aj.ContainerAnim.GroupTransparency=aX
end)aj.ContainerPosMotor:onStep(function(aX)aj.ContainerAnim.Position=UDim2.
fromOffset(0,aX)end)local aX,aY aj.Maximize=function(aZ,a_,a0)aj.Maximized=aZ aj
.TitleBar.MaxButton.Frame.Icon.Image=aZ and aj.TitleBar.Icons.Restore or aj.
TitleBar.Icons.Max if aZ then aX=aj.Size.X.Offset aY=aj.Size.Y.Offset end local
a1,a2 if aZ then local a3=GetScreenSize()a1,a2=a3.X,a3.Y else local a3=(aX and
aY)and UDim2.fromOffset(aX,aY)or(aj.UserSize or aj.RequestedSize)local a4=
FitSizeToScreen(a3)a1,a2=a4.X.Offset,a4.Y.Offset end aS:setGoal{X=B[a0 and
'Instant'or'Spring'].new(a1,{frequency=6}),Y=B[a0 and'Instant'or'Spring'].new(a2
,{frequency=6})}aj.Size=UDim2.fromOffset(a1,a2)SetTabWidth(a1,true)if not a_
then aT:setGoal{X=ae(aZ and 0 or aj.Position.X.Offset,{frequency=6}),Y=ae(aZ and
0 or aj.Position.Y.Offset,{frequency=6})}end if aZ and not a_ then aj.Position=
UDim2.fromOffset(0,0)end end local function ClampWindowPosition(aZ)local a_,a0,
a1,a2,a3,a4,a5=GetScreenSize(),aj.Size.X.Offset,aj.Size.Y.Offset,nil,nil,nil,nil
if i then a2,a3=0,0 a4,a5=math.max(0,a_.X-a0),math.max(0,a_.Y-a1)else a2,a3=math
.min(0,-(a0-120)),0 a4,a5=math.max(0,a_.X-120),math.max(0,a_.Y-40)end local W,X=
math.clamp(aj.Position.X.Offset,a2,a4),math.clamp(aj.Position.Y.Offset,a3,a5)if
W==aj.Position.X.Offset and X==aj.Position.Y.Offset then return end aj.Position=
UDim2.fromOffset(math.floor(W),math.floor(X))aT:setGoal{X=aZ and af(aj.Position.
X.Offset)or ae(aj.Position.X.Offset,{frequency=6}),Y=aZ and af(aj.Position.Y.
Offset)or ae(aj.Position.Y.Offset,{frequency=6})}end local function 
RecenterWindow(aZ)local a_=GetScreenSize()aj.Position=UDim2.fromOffset(math.
floor(math.max(0,(a_.X-aj.Size.X.Offset)/2)),math.floor(math.max(0,(a_.Y-aj.Size
.Y.Offset)/2)))aT:setGoal{X=aZ and af(aj.Position.X.Offset)or ae(aj.Position.X.
Offset,{frequency=6}),Y=aZ and af(aj.Position.Y.Offset)or ae(aj.Position.Y.
Offset,{frequency=6})}end local function RefitWindow(aZ)if aj.Maximized then aj.
Maximize(true,false,true)return end local a_=FitSizeToScreen(aj.UserSize or aj.
RequestedSize)aj.Size=a_ SetTabWidth(a_.X.Offset,true)aS:setGoal{X=aZ and af(a_.
X.Offset)or ae(a_.X.Offset,{frequency=6}),Y=aZ and af(a_.Y.Offset)or ae(a_.Y.
Offset,{frequency=6})}if aj.UserMoved then ClampWindowPosition(aZ)else
RecenterWindow(aZ)end local a0=aj.MinimizeAnimBase if a0 then a0.X,a0.Y=aj.
Position.X.Offset,aj.Position.Y.Offset a0.SizeX,a0.SizeY=aj.Size.X.Offset,aj.
Size.Y.Offset end end OnScreenSizeChanged(function()RefitWindow(true)end)
function aj.FitToScreen(aZ,a_)RefitWindow(a_~=false)end local aZ=22 local 
function BindWindowDrag(a_)C.AddSignal(a_.InputBegan,function(a0)if a0.
UserInputType==Enum.UserInputType.MouseButton1 or a0.UserInputType==Enum.
UserInputType.Touch then ak=true am=a0.Position an=aj.Root.Position if aj.
Maximized then an=UDim2.fromOffset(e.X-(e.X*((aX-100)/aj.Root.AbsoluteSize.X)),e
.Y-(e.Y*(aY/aj.Root.AbsoluteSize.Y)))end a0.Changed:Connect(function()if a0.
UserInputState==Enum.UserInputState.End then ak=false end end)end end)C.
AddSignal(a_.InputChanged,function(a0)if a0.UserInputType==Enum.UserInputType.
MouseMovement or a0.UserInputType==Enum.UserInputType.Touch then al=a0 end end)
end BindWindowDrag(aj.TitleBar.Frame)BindWindowDrag(V)local a_,a0=C.SpringMotor(
0.55,V,'BackgroundTransparency')local a1,a2=C.SpringMotor(1,V.HoverScale,'Scale'
)local a3=false C.AddSignal(V.MouseEnter,function()a3=true a0(aD)a2(aF/aE)end)C.
AddSignal(V.MouseLeave,function()a3=false a0(aC)a2(1)end)local function 
GripThemeHook(a4)if not az.Parent then return false end local a5=a4.WindowGrip
or C.GetThemeProperty'TitleBarLine'aC=a4.WindowGripTransparency or 0.55 aD=math.
max(aC-0.35,0)az.Color=a5 V.BackgroundColor3=a5 aH:setGoal(af(aG and aD or aC))
a_:setGoal(af(a3 and aD or aC))return true end C.ThemeHooks[GripThemeHook]=true
GripThemeHook(C.Themes[n.Theme]or{})C.AddSignal(ay.InputBegan,function(a4)if a4.
UserInputType==Enum.UserInputType.MouseButton1 or a4.UserInputType==Enum.
UserInputType.Touch then ao=true ap=a4.Position end end)C.AddSignal(h.
InputChanged,function(a4)if a4==al and ak then local a5=a4.Position-am local W,X
=an.X.Offset+a5.X,an.Y.Offset+a5.Y if i then local Y=GetScreenSize()W=math.
clamp(W,0,math.max(0,Y.X-aj.Size.X.Offset))X=math.clamp(X,0,math.max(0,Y.Y-aj.
Size.Y.Offset))end aj.Position=UDim2.fromOffset(W,X)aj.UserMoved=true aT:setGoal
{X=ae(aj.Position.X.Offset,{frequency=aZ}),Y=ae(aj.Position.Y.Offset,{frequency=
aZ})}if aj.Maximized then aj.Maximize(false,true,true)end end if(a4.
UserInputType==Enum.UserInputType.MouseMovement or a4.UserInputType==Enum.
UserInputType.Touch)and ao then local a5,W=a4.Position-ap,aj.Size local X,Y=
Vector3.new(W.X.Offset,W.Y.Offset,0)+Vector3.new(1,1,0)*a5,GetScreenSize()local
Z,_=math.max(G.X,Y.X-F*2),math.max(G.Y,Y.Y-F*2)local a6,a7,a8,a9=math.min(470,Z)
,math.min(380,_),i and Z or 2048,i and _ or 2048 local ba=Vector2.new(math.
clamp(X.X,a6,a8),math.clamp(X.Y,a7,a9))aS:setGoal{X=B.Instant.new(ba.X),Y=B.
Instant.new(ba.Y)}SetTabWidth(ba.X,true)end end)C.AddSignal(h.InputEnded,
function(a4)if not ao then return end if a4.UserInputType~=Enum.UserInputType.
MouseButton1 and a4.UserInputType~=Enum.UserInputType.Touch then return end ao=
false aj.Size=UDim2.fromOffset(aS:getValue().X,aS:getValue().Y)aj.UserSize=aj.
Size end)C.AddSignal(aj.TabHolder.UIListLayout:GetPropertyChangedSignal
'AbsoluteContentSize',function()aj.TabHolder.CanvasSize=UDim2.new(0,0,0,aj.
TabHolder.UIListLayout.AbsoluteContentSize.Y)end)C.AddSignal(h.InputBegan,
function(a4)if type(n.MinimizeKeybind)=='table'and n.MinimizeKeybind.Type==
'Keybind'and not h:GetFocusedTextBox()then if a4.KeyCode.Name==n.MinimizeKeybind
.Value then aj:Minimize()end elseif a4.KeyCode==n.MinimizeKey and not h:
GetFocusedTextBox()then aj:Minimize()end end)function aj.Minimize(a4)aj.
Minimized=not aj.Minimized for a5,a6 in next,n.Options do if a6 and a6.Type==
'Dropdown'and a6.Opened then pcall(function()a6:Close()end)end end aj.RootScale.
Scale=1 aj.Root.Visible=not aj.Minimized if not aq then aq=true local a5=n.
MinimizeKeybind and n.MinimizeKeybind.Value or n.MinimizeKey.Name if not i then
n:Notify{Title='Interface',Content='Press '..a5..' to toggle the interface.',
Duration=6}else n:Notify{Title='Interface',Content=
'Tap to the button to toggle the interface.',Duration=6}end end function aj.
ToggleSearch(a5)aj.ShowSearch=not aj.ShowSearch aN.Visible=aj.ShowSearch end end
function aj.Destroy(a4)if n.UseAcrylic then aj.AcrylicPaint.Model:Destroy()end
aj.Root:Destroy()end local a4=ac.Dialog:Init(aj)function aj.Dialog(a5,a6)a6.
Title=o.Text(a6.Title)a6.Content=o.Text(a6.Content)for a7,a8 in ipairs(a6.
Buttons or{})do a8.Title=o.Text(a8.Title)end local a7=a4:Create()a7.Title.Text=
a6.Title local a8=ag('ScrollingFrame',{BackgroundTransparency=1,
ScrollBarImageTransparency=0.7,ScrollBarThickness=4,BottomImage=
'rbxassetid://6889812791',MidImage='rbxassetid://6889812721',TopImage=
'rbxassetid://6276641225',Position=UDim2.fromOffset(20,60),Size=UDim2.new(1,-40,
1,-110),CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.
Y,ScrollingDirection=Enum.ScrollingDirection.Y,Parent=a7.Root})local a9,ba=ag(
'TextLabel',{FontFace=Font.new(n.FontFamily),Text=a6.Content,TextColor3=Color3.
fromRGB(240,240,240),TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,AutomaticSize=Enum.AutomaticSize.Y,
TextWrapped=true,Size=UDim2.new(1,-8,0,0),BackgroundTransparency=1,Parent=a8,
ThemeTag={TextColor3='Text'}}),GetScreenSize()local W,X=math.max(240,ba.X-40),
math.max(165,ba.Y-40)ag('UISizeConstraint',{MinSize=Vector2.new(math.min(300,W),
math.min(165,X)),MaxSize=Vector2.new(math.min(620,W),math.huge),Parent=a7.Root})
local Y=math.min(620,W,math.max(240,aj.Size.X.Offset-40))local Z=math.max(math.
min(300,Y),math.min(Y,a9.TextBounds.X+40))a7.Root.Size=UDim2.fromOffset(Z,math.
min(165,X))a8.Size=UDim2.new(1,-40,1,-110)task.defer(function()local _=a9.
TextBounds.Y local bb=math.clamp(_+110,math.min(165,X),math.min(420,X))a7.Root.
Size=UDim2.fromOffset(Z,bb)a8.CanvasSize=UDim2.fromOffset(0,_)end)for bb,_ in
next,a6.Buttons do a7:Button(_.Title,_.Callback)end a7:Open()end function aj.
Modal(a5,a6)a6=a6 or{}a6.Title=o.Text(a6.Title)a6.Description=o.Text(a6.
Description)a6.SubTitle=o.Text(a6.SubTitle)for a7,a8 in ipairs(a6.Buttons or{})
do a8.Title=o.Text(a8.Title)end local a7,a8=a4:Create(),GetScreenSize()local a9,
ba,bb=math.clamp(tonumber(a6.Width)or 420,240,math.max(240,a8.X-40)),math.clamp(
tonumber(a6.Height)or 320,180,math.max(180,a8.Y-40)),a6.Buttons local W=type(bb)
=='table'and#bb>0 a7.ButtonHolderFrame.Visible=W local X=a6.Description or a6.
SubTitle local Y=type(X)=='string'and X~=''local Z=Y and 68 or 52 a7.Title.Text=
a6.Title or'Dialog'a7.Title.TextSize=17 a7.Title.Position=UDim2.fromOffset(20,18
)a7.Title.Size=UDim2.new(1,-62,0,20)a7.Title.TextTruncate=Enum.TextTruncate.
AtEnd if Y then ag('TextLabel',{Name='ModalSubtitle',FontFace=Font.new(n.
FontFamily),Text=X,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Position=UDim2.
fromOffset(20,40),Size=UDim2.new(1,-62,0,16),BackgroundTransparency=1,Parent=a7.
Root,ThemeTag={TextColor3='SubText'}})end local _=ag('TextButton',{Name=
'ModalClose',Text='',AutoButtonColor=false,AnchorPoint=Vector2.new(1,0),Position
=UDim2.new(1,-14,0,14),Size=UDim2.fromOffset(26,26),BackgroundTransparency=1,
ZIndex=3,Parent=a7.Root,ThemeTag={BackgroundColor3='Text'}},{ag('UICorner',{
CornerRadius=UDim.new(0,6)}),ag('ImageLabel',{Image=ac.Assets.Close,Size=UDim2.
fromOffset(13,13),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,
0.5),BackgroundTransparency=1,ImageTransparency=0.25,ZIndex=3,ThemeTag={
ImageColor3='Text'}})})ag('Frame',{Name='ModalHeaderLine',Position=UDim2.
fromOffset(0,Z),Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.15,
BorderSizePixel=0,Parent=a7.Root,ThemeTag={BackgroundColor3='DialogHolderLine'}}
)local bc,bd,be=W and 86 or 18,Z+14,ag('UIListLayout',{Padding=UDim.new(0,6),
SortOrder=Enum.SortOrder.LayoutOrder})local bf=ag('ScrollingFrame',{Name=
'ModalContent',BackgroundTransparency=1,ScrollBarImageColor3=Color3.fromRGB(255,
255,255),ScrollBarImageTransparency=0.85,ScrollBarThickness=3,BottomImage=
'rbxassetid://6889812791',MidImage='rbxassetid://6889812721',TopImage=
'rbxassetid://6276641225',BorderSizePixel=0,Position=UDim2.fromOffset(18,bd),
Size=UDim2.new(1,-40,1,-(bd+bc)),CanvasSize=UDim2.fromOffset(0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.
ScrollingDirection.Y,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,Parent=
a7.Root},{be,ag('UIPadding',{PaddingBottom=UDim.new(0,4)})})a7.Root.Size=UDim2.
fromOffset(a9,ba)local bg={Type='Modal',Root=a7.Root,Container=bf,ScrollFrame=bf
,Open=true,Sections={}}function bg.AddSection(bh,bi,bj,bk)if type(bi)=='table'
and not o.IsTagged(bi)then SectionTitle,RawIcon,Collapsed,Unstyled,Card=bi.Title
,bi.Icon,bi.DefaultCollapsed,bi.Unstyled,bi.Card else SectionTitle,RawIcon,
Collapsed=bi,bj,bk end local bl=RawIcon if not j and n:GetIcon(bl)then bl=n:
GetIcon(bl)end if bl==''then bl=nil end local bm=ac.Section(SectionTitle,bf,bl,
Collapsed,Unstyled,Card)local bn={Type='Section',Container=bm.Container,
ScrollFrame=bf,SetCollapsed=bm.SetCollapsed,Toggle=bm.Toggle,IsCollapsed=bm.
IsCollapsed,SetCard=bm.SetCard,IsCard=bm.IsCard}setmetatable(bn,n.Elements)table
.insert(bg.Sections,bn)return bn end function bg.SetTitle(bh,bi)a7.Title.Text=bi
or''end function bg.IsOpen(bh)return bg.Open end local bh={}local function Track
(bi)table.insert(bh,bi)end function bg.Close(bi,bj)if not bg.Open then return
end bg.Open=false for bk,bl in ipairs(bh)do pcall(function()bl:Disconnect()end)
end table.clear(bh)n:SafeCallback(a6.OnClose,bj)task.spawn(function()pcall(
function()a7:Close()end)end)end bg.Destroy=bg.Close setmetatable(bg,n.Elements)
if W then for bi,bj in next,bb do local bk=bj.Callback a7:Button(bj.Title,
function()bg.Open=false for bl,bm in ipairs(bh)do pcall(function()bm:Disconnect(
)end)end table.clear(bh)n:SafeCallback(bk)n:SafeCallback(a6.OnClose,bj.Id or bj.
Title)end)end end do local bi,bj=C.SpringMotor(1,_,'BackgroundTransparency',true
)Track(C.AddSignal(_.MouseEnter,function()bj(0.88)end))Track(C.AddSignal(_.
MouseLeave,function()bj(1)end))Track(C.AddSignal(_.MouseButton1Click,function()
bg:Close'closed'end))end if a6.AllowOverlayDismiss then Track(C.AddSignal(a7.
TintFrame.MouseButton1Click,function()bg:Close'dismissed'end))end if a6.
Draggable~=false then local bi,bj,bk=false local bl=ag('TextButton',{Name=
'ModalDragHandle',Text='',AutoButtonColor=false,BackgroundTransparency=1,Size=
UDim2.new(1,0,0,Z),Parent=a7.Root,ZIndex=2})Track(C.AddSignal(bl.InputBegan,
function(bm)if bm.UserInputType==Enum.UserInputType.MouseButton1 or bm.
UserInputType==Enum.UserInputType.Touch then bi=true bj=bm.Position bk=a7.Root.
Position end end))Track(C.AddSignal(h.InputChanged,function(bm)if bi and(bm.
UserInputType==Enum.UserInputType.MouseMovement or bm.UserInputType==Enum.
UserInputType.Touch)then local bn=bm.Position-bj a7.Root.Position=UDim2.new(bk.X
.Scale,bk.X.Offset+bn.X,bk.Y.Scale,bk.Y.Offset+bn.Y)end end))Track(C.AddSignal(h
.InputEnded,function(bm)if bm.UserInputType==Enum.UserInputType.MouseButton1 or
bm.UserInputType==Enum.UserInputType.Touch then bi=false end end))end if type(a6
.Build)=='function'then n:SafeCallback(a6.Build,bg)end if not a6.Height then
local bi=math.max(180,a8.Y-40)local function FitToContent()if not bg.Open then
return end local bj=math.clamp(bd+be.AbsoluteContentSize.Y+bc+8,180,bi)if math.
abs(bj-a7.Root.Size.Y.Offset)>2 then a7.Root.Size=UDim2.fromOffset(a9,bj)end end
Track(C.AddSignal(be:GetPropertyChangedSignal'AbsoluteContentSize',FitToContent)
)task.defer(FitToContent)end a7:Open()n.DialogOpen=false return bg end local a5=
ac.Tab:Init(aj)aj.TabModule=a5 aj.Tabs=a5.Tabs function aj.AddTab(a6,a7)if type(
a7)~='table'or o.IsTagged(a7)then a7={Title=a7}end if a7.Icon==nil and a7.Image
~=nil then a7.Icon=a7.Image end return a5:New(a7.Title,a7.Icon,aj.TabHolder,a7)
end function aj.SelectTab(a6,a7)a5:SelectTab(a7)end do aj.MinimizeAnimBase={X=aj
.Root.Position.X.Offset,Y=aj.Root.Position.Y.Offset,SizeX=aj.Root.Size.X.Offset,
SizeY=aj.Root.Size.Y.Offset}aj.RootScaleMotor:setGoal(ae(1,{frequency=5}))end
return aj end end)()local ae,af={},C.AddSignal local function BuildLabelStack(ag
,ah,ai)ag=o.Text(ag)ah=o.Text(ah)local aj=H.M local ak,al=D('TextLabel',{
FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.Normal),
Text=ag or'',TextColor3=Color3.fromRGB(240,240,240),TextSize=aj.TitleSize,
TextXAlignment=Enum.TextXAlignment.Left,AutomaticSize=Enum.AutomaticSize.Y,Size=
UDim2.new(1,0,0,aj.TitleHeight),BackgroundTransparency=1,LayoutOrder=1,Visible=
ag~=nil and ag~='',ThemeTag={TextColor3='Text'}}),D('TextLabel',{FontFace=Font.
new(n.FontFamily),Text=ah or'',TextColor3=Color3.fromRGB(200,200,200),TextSize=
aj.DescSize,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,
AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Size=UDim2.new(1,0,0
,aj.DescHeight),LayoutOrder=2,Visible=ah~=nil and ah~='',ThemeTag={TextColor3=
'SubText'}})local am=D('Frame',{AutomaticSize=Enum.AutomaticSize.Y,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),LayoutOrder=ai},{D(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2)}),ak,
al})return am,ak,al end local function BuildLargeInputBox(ag,ah)local ai=D(
'TextBox',{FontFace=Font.new(n.FontFamily),TextColor3=Color3.fromRGB(200,200,200
),TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.
TextYAlignment.Top,TextWrapped=true,MultiLine=true,ClearTextOnFocus=false,
BackgroundTransparency=1,Text=ah.Default or'',PlaceholderText=ah.Placeholder or
'',Size=UDim2.new(1,0,0,0),Position=UDim2.new(0,0,0,0),ThemeTag={TextColor3=
'Text',PlaceholderColor3='SubText'}})local aj=D('ScrollingFrame',{Size=UDim2.
new(1,-16,1,-12),Position=UDim2.new(0,8,0,6),BackgroundTransparency=1,
BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,0),ScrollingDirection=Enum.
ScrollingDirection.Y,ScrollBarThickness=4,ScrollBarImageColor3=Color3.fromRGB(
255,255,255),ScrollBarImageTransparency=0.75,BottomImage=
'rbxassetid://6889812791',MidImage='rbxassetid://6889812721',TopImage=
'rbxassetid://6276641225'},{ai})local ak=D('Frame',{Size=UDim2.new(1,0,0,ah.
Height or 100),BackgroundTransparency=0.9,ClipsDescendants=true,Parent=ag,
LayoutOrder=2,ThemeTag={BackgroundColor3='Input'}},{D('UICorner',{CornerRadius=
UDim.new(0,4)}),D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Transparency=0.5,ThemeTag={Color='InElementBorder'}}),aj})local function 
UpdateHeight()local al=aj.AbsoluteSize.X if al<=0 then return end local am=ai.
Text if am==''then am=(ai.PlaceholderText~=''and ai.PlaceholderText)or' 'end
local an=c:GetTextSize(am,ai.TextSize,ai.Font,Vector2.new(al,math.huge))local ao
=math.max(an.Y+6,aj.AbsoluteSize.Y)ai.Size=UDim2.new(1,0,0,ao)aj.CanvasSize=
UDim2.fromOffset(0,ao)end task.defer(UpdateHeight)C.AddSignal(ai:
GetPropertyChangedSignal'Text',UpdateHeight)C.AddSignal(aj:
GetPropertyChangedSignal'AbsoluteSize',UpdateHeight)return ak,ai end local 
function BuildConnectedCard(ag,ah,ai,aj)ai.Placeholder=o.Text(ai.Placeholder)
local ak,al=H.M,D('UIStroke',{Transparency=0.5,ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,ThemeTag={Color='ElementBorder'}})local am,an,ao,ap=D(
'Frame',{Name='TextButton',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,BackgroundTransparency=0.89,BackgroundColor3=Color3.fromRGB(130,
130,130),Parent=ag,Visible=ah.Visible and ah.Visible or true,LayoutOrder=7,
ThemeTag={BackgroundColor3='Element',BackgroundTransparency=
'ElementTransparency'}},{D('UICorner',{CornerRadius=UDim.new(0,6)}),al,D(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder})}),BuildLabelStack(ah.
Title,ah.Description,1)an.Size=UDim2.new(1,-aj,0,0)local aq=D('TextButton',{Text
='',AutomaticSize=Enum.AutomaticSize.Y,Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,Parent=am,LayoutOrder=1},{D('UIPadding',{PaddingTop=
UDim.new(0,ak.ConnectedTop),PaddingBottom=UDim.new(0,ak.ConnectedGap),
PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)}),an})D('Frame',{Size=
UDim2.new(1,-20,0,1),Position=UDim2.new(0.5,0,0,0),AnchorPoint=Vector2.new(0.5,0
),BackgroundTransparency=0.5,Parent=am,LayoutOrder=2,ThemeTag={BackgroundColor3=
'ElementBorder'}})local ar=D('Frame',{AutomaticSize=Enum.AutomaticSize.Y,Size=
UDim2.new(1,0,0,0),BackgroundTransparency=1,Parent=am,LayoutOrder=3},{D(
'UIPadding',{PaddingTop=UDim.new(0,5),PaddingBottom=UDim.new(0,ak.
ConnectedBottom),PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)}),D(
'UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)})})if
(ai.Title and ai.Title~='')or(ai.Description and ai.Description~='')then local
as=BuildLabelStack(ai.Title,ai.Description,1)as.Parent=ar end local as,at if ai.
Size=='Large'then as,at=BuildLargeInputBox(ar,ai)else local au=ac.Textbox(ar,
true)au.Frame.Size=UDim2.new(1,0,0,ak.Control)au.Frame.LayoutOrder=2 au.Input.
MultiLine=false au.Input.Text=ai.Default or''au.Input.PlaceholderText=ai.
Placeholder or''as,at=au.Frame,au.Input end local au,av=C.MakeRowable(am,al,aq,
true),C.RowHosts[ag]if av then av.AddRow(au)end return am,aq,ao,ap,as,at end
local function HookConnectedInput(ag,ah,ai,aj)ah.Callback=ah.Callback or
function(ak)end if ah.Finished==nil then ah.Finished=(ah.Size=='Large')end ag.
InputValue=ah.Default or''ag.Input={Frame=ai,Box=aj}function ag.SetInputValue(ak
,al)al=al or''if ah.Size~='Large'and al:find'[\r\n]'then al=al:gsub('[\r\n]+',
' ')end if ah.MaxLength and#al>ah.MaxLength then al=al:sub(1,ah.MaxLength)end if
ah.Numeric and al:len()>0 and not tonumber(al)then al=ag.InputValue end ag.
InputValue=al if aj.Text~=al then aj.Text=al end n:SafeCallback(ah.Callback,ag.
InputValue)n:SafeCallback(ag.InputChanged,ag.InputValue)end function ag.
OnInputChanged(ak,al)ag.InputChanged=al al(ag.InputValue)end if ah.Finished then
C.AddSignal(aj.FocusLost,function(ak)if not ak and ah.Size~='Large'then return
end ag:SetInputValue(aj.Text)end)else C.AddSignal(aj:GetPropertyChangedSignal
'Text',function()ag:SetInputValue(aj.Text)end)end end ae.Button=(function()local
ag={}ag.__index=ag ag.__type='Button'function ag.New(ah,ai)assert(ai.Title,
'Button - Missing Title')ai.Callback=ai.Callback or function()end local aj=ai.
Input if aj==true then aj={}end local ak=type(aj)=='table'if ak then aj.Size=(aj
.Size=='Large')and'Large'or'Small'end if not ak then local al=ac.Element(ai.
Title,ai.Description,ah.Container,true,ai)D('ImageLabel',{Image=
'rbxassetid://10709791437',Size=UDim2.fromOffset(H.M.Icon,H.M.Icon),AnchorPoint=
Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),BackgroundTransparency=1,
Parent=al.Frame,ThemeTag={ImageColor3='Text'}})C.AddSignal(al.Frame.
MouseButton1Click,function()n:SafeCallback(ai.Callback)end)return al end local
al,am,an,ao,ap,aq=BuildConnectedCard(ah.Container,ai,aj,34)D('ImageLabel',{Image
='rbxassetid://10709791437',Size=UDim2.fromOffset(H.M.Icon,H.M.Icon),AnchorPoint
=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),BackgroundTransparency=1,
Parent=am,ThemeTag={ImageColor3='Text'}})C.AddSignal(am.MouseButton1Click,
function()n:SafeCallback(ai.Callback)end)local ar={Frame=al,Type='Button'}
function ar.SetTitle(as,at)an.Text=at an.Visible=at~=nil and at~=''end function
ar.SetDesc(as,at)ao.Text=at or''ao.Visible=at~=nil and at~=''end function ar.
Visible(as,at)al.Visible=at end HookConnectedInput(ar,aj,ap,aq)return ar end
return ag end)()ae.Toggle=(function()local ag={}ag.__index=ag ag.__type='Toggle'
function ag.New(ah,ai,aj)assert(aj.Title,'Toggle - Missing Title')local ak,al={
Value=aj.Default or false,Callback=aj.Callback or function(ak)end,Type='Toggle'}
,aj.Input if al==true then al={}end local am=type(al)=='table'if am then al.Size
=(al.Size=='Large')and'Large'or'Small'end local an=H.M local ao,ap,aq=an.ToggleW
-an.Knob-3,D('Frame',{AnchorPoint=Vector2.new(0,0.5),Size=UDim2.fromOffset(an.
Knob,an.Knob),Position=UDim2.new(0,2,0.5,0),BorderSizePixel=0,PaintTag={
BackgroundColor3='ToggleKnob'}},{D('UICorner',{CornerRadius=UDim.new(1,0)})}),D(
'UIStroke',{Transparency=0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,PaintTag=
{Color='InputBorder'}})local ar,as,at,au,av,aw,ax,ay=D('Frame',{Size=UDim2.
fromOffset(an.ToggleW,an.ToggleH),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-10,0.5,0),BackgroundTransparency=0,PaintTag={BackgroundColor3=
'ToggleTrackOff'}},{D('UICorner',{CornerRadius=UDim.new(0,math.floor(an.ToggleH/
2))}),aq,ap}),nil,nil,nil,nil,nil,nil,C.ToggleHosts[ah.Container]if not am then
as=ac.Element(aj.Title,aj.Description,ah.Container,true,aj)as.DescLabel.Size=
UDim2.new(1,-(an.ToggleW+18),0,an.DescHeight)ar.Parent=as.Frame at=as.Frame else
local az az,at,aw,ax,au,av=BuildConnectedCard(ah.Container,aj,al,an.ToggleW+18)
ar.Parent=at as={Frame=az}end ak.Elements=as function ak.SetTitle(az,aA)if am
then aw.Text=aA aw.Visible=aA~=nil and aA~=''else as:SetTitle(aA)end end
function ak.SetDesc(az,aA)if am then ax.Text=aA or''ax.Visible=aA~=nil and aA~=
''else as:SetDesc(aA)end end function ak.Visible(az,aA)as.Frame.Visible=aA end
function ak.OnChanged(az,aA)ak.Changed=aA aA(ak.Value)end function ak.SetValue(
az,aA)aA=not not aA ak.Value=aA local aB=ak.Value and'Accent'or'ToggleTrackOff'C
.Paint(aq,{Color=ak.Value and'Accent'or'InputBorder'})C.Painted[ar]={
BackgroundColor3=aB}b:Create(ap,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),{Position=UDim2.new(0,ak.Value and ao or 2,0.5,0),Size=
UDim2.fromOffset(an.Knob,an.Knob)}):Play()b:Create(ar,TweenInfo.new(0.2,Enum.
EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundColor3=C.GetThemeProperty(
aB)}):Play()if ay then ay.Update()end n:SafeCallback(ak.Callback,ak.Value)n:
SafeCallback(ak.Changed,ak.Value)end function ak.Destroy(az)as.Frame:Destroy()n.
Options[ai]=nil if ay then ay.Update()end end if ay then ay.Add(ak)end C.
AddSignal(at.MouseButton1Click,function()ak:SetValue(not ak.Value)end)local az,
aA,aB=5,TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),false
C.AddSignal(at.MouseButton1Down,function()aB=true b:Create(ap,aA,{Size=UDim2.
fromOffset(an.Knob+az,an.Knob),Position=UDim2.new(0,ak.Value and(ao-az)or 2,0.5,
0)}):Play()end)C.AddSignal(at.MouseLeave,function()if not aB then return end aB=
false b:Create(ap,aA,{Size=UDim2.fromOffset(an.Knob,an.Knob),Position=UDim2.new(
0,ak.Value and ao or 2,0.5,0)}):Play()end)C.AddSignal(at.MouseButton1Up,function
()aB=false end)ak:SetValue(ak.Value)if am then HookConnectedInput(ak,al,au,av)
end n.Options[ai]=ak return ak end return ag end)()ae.Dropdown=(function()local
ag={}ag.__index=ag ag.__type='Dropdown'local ah=C.New function ag.New(ai,aj,ak)
local al=false if n.Window and n.Window.DropdownsOutsideWindow~=nil then al=n.
Window.DropdownsOutsideWindow elseif n.Windows and#n.Windows>0 then for am=#n.
Windows,1,-1 do local an=n.Windows[am]if an and an.DropdownsOutsideWindow~=nil
then al=an.DropdownsOutsideWindow break end end end local am={Values=ak.Values,
Value=ak.Default,Multi=ak.Multi,Buttons={},Opened=false,Type='Dropdown',Callback
=ak.Callback or function()end,Search=(ak.Search==nil)and true or ak.Search,
KeepSearch=ak.KeepSearch==true,OpenToRight=al,Placeholder=ak.Placeholder}if am.
Multi and ak.AllowNull then am.Value={}end local an=math.huge if ak.Multi and
tonumber(ak.MaxSelection)then local ao=math.floor(tonumber(ak.MaxSelection))if
ao>=1 then an=ao end end am.MaxSelection=an local ao=tonumber(ak.
MaxSelectedDisplay)or 2 local function NormalizeOptions(ap)local aq,ar,as={},{},
{}if type(ap)=='table'then local at=(#ap>0)and ipairs or pairs for au,av in at(
ap)do local aw,ax if type(av)=='table'then aw=av.Value if aw==nil then aw=av.
Label end ax=av.Label if ax==nil and aw~=nil then ax=tostring(aw)end else aw,ax=
av,tostring(av)end if aw~=nil and as[aw]==nil then aq[#aq+1]={Value=aw,Label=ax}
ar[#ar+1]=aw as[aw]=ax end end end return aq,ar,as end local ap,aq local 
function ApplyValues(ar)am.Values=ar ap=ar aq=(type(ar)=='table')and#ar or 0 am.
Options,am.ValueList,am.LabelMap=NormalizeOptions(ar)end ApplyValues(ak.Values)
local function SyncOptions()if type(am.Values)~='table'then return end if am.
Values~=ap or#am.Values~=aq then ApplyValues(am.Values)end end local function 
EnsureMultiValue()if ak.Multi and type(am.Value)~='table'then am.Value={}end end
function am.GetLabel(ar,as)if as==nil then return''end SyncOptions()local at=am.
LabelMap[as]if at==nil then return tostring(as)end return at end local ar,as=ac.
Element(ak.Title,ak.Description,ai.Container,false,ak),H.M ar.DescLabel.Size=
UDim2.new(1,-170,0,as.DescHeight)am.SetTitle=ar.SetTitle am.SetDesc=ar.SetDesc
am.Visible=ar.Visible am.Elements=ar local at,au,av,aw,ax,ay=ai.Container,ah(
'TextLabel',{FontFace=Font.new(n.FontFamily,Enum.FontWeight.Regular,Enum.
FontStyle.Normal),Text='',TextColor3=Color3.fromRGB(240,240,240),TextSize=as.
ControlText,AutomaticSize=Enum.AutomaticSize.Y,TextYAlignment=Enum.
TextYAlignment.Center,TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,-
40,0.5,0),Position=UDim2.new(0,8,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,TextTruncate=Enum.TextTruncate.AtEnd,ThemeTag={
TextColor3='Text'}}),ah('ImageLabel',{Image='rbxassetid://10709797508',Size=
UDim2.fromOffset(as.Icon,as.Icon),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.
new(1,-8,0.5,0),BackgroundTransparency=1,ThemeTag={ImageColor3='SubText'}}),8,
ah('UISizeConstraint',{MinSize=Vector2.new(70,0),MaxSize=Vector2.new(160,math.
huge)}),ah('UIStroke',{Transparency=0,ApplyStrokeMode=Enum.ApplyStrokeMode.
Border,ThemeTag={Color='InElementBorder'}})local az=ah('TextButton',{Size=UDim2.
new(0.45,0,0,as.Control),Position=UDim2.new(1,-10,0.5,0),AnchorPoint=Vector2.
new(1,0.5),BackgroundTransparency=0,Parent=ar.Frame,ThemeTag={BackgroundColor3=
'DropdownFrame'}},{ax,ah('UICorner',{CornerRadius=UDim.new(0,4)}),ay,av,au})am.
DisplayLabel=au am.Inner=az if ak.FullWidth then ar.DescLabel.Size=UDim2.new(1,0
,0,as.DescHeight)ax.MaxSize=Vector2.new(math.huge,math.huge)local aA=ah('Frame',
{BackgroundTransparency=1,Size=UDim2.new(1,0,0,as.Control+aw),LayoutOrder=5,
Parent=ar.LabelHolder},{ah('UIPadding',{PaddingTop=UDim.new(0,aw)})})az.
AnchorPoint=Vector2.new(0,0)az.Position=UDim2.fromOffset(0,0)az.Size=UDim2.new(1
,0,1,0)az.Parent=aA else local function FitDropdownDesc()local aA=ar.Frame.
AbsoluteSize.X if aA<=0 then return end local aB,aC=az.AbsoluteSize.X+10,math.
max(0,aA-28-60)ar.DescLabel.Size=UDim2.new(1,-math.min(aB,aC),0,as.DescHeight)
end af(az:GetPropertyChangedSignal'AbsoluteSize',FitDropdownDesc)af(ar.Frame:
GetPropertyChangedSignal'AbsoluteSize',FitDropdownDesc)FitDropdownDesc()end
local aA,aB,aC,aD=ak.NoSelect and as.ListRow or(as.ListRow-6),2,as.ListSearch,ak
.NoSelect and 10 or 28 local aE=ah('UIListLayout',{Padding=UDim.new(0,aB)})local
aF,aG,aH,aI,aJ,aK=ah('ScrollingFrame',{Size=UDim2.new(1,-5,1,-10),Position=UDim2
.fromOffset(5,5),BackgroundTransparency=1,BottomImage='rbxassetid://6889812791',
MidImage='rbxassetid://6889812721',TopImage='rbxassetid://6276641225',
ScrollBarImageColor3=Color3.fromRGB(255,255,255),ScrollBarImageTransparency=0.5,
ScrollBarThickness=3,ThemeTag={ScrollBarImageColor3='SubText'},BorderSizePixel=0
,CanvasSize=UDim2.fromScale(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y},{aE}),nil,nil,nil,nil,nil if am.
Search then local aL=ah('UIStroke',{Transparency=0,ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,ThemeTag={Color='InElementBorder'}})aJ=ah('Frame',{Size=
UDim2.new(1,-10,0,aC),Position=UDim2.fromOffset(5,5),BackgroundTransparency=0,
BackgroundColor3=Color3.fromRGB(20,20,20),ThemeTag={BackgroundColor3=
'DropdownFrame'},ZIndex=24},{ah('UICorner',{CornerRadius=UDim.new(0,4)}),aL})aK=
ah('TextBox',{FontFace=Font.new(n.FontFamily),TextColor3=Color3.fromRGB(200,200,
200),TextSize=as.ListText,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment
=Enum.TextYAlignment.Center,BackgroundTransparency=1,Size=UDim2.new(1,-(as.Icon+
20),1,0),Position=UDim2.new(0,as.Icon+14,0,0),ClipsDescendants=true,
PlaceholderText=o.t'fluent.search.placeholder',PlaceholderColor3=Color3.fromRGB(
120,120,120),ClearTextOnFocus=false,Text='',Parent=aJ,ThemeTag={TextColor3=
'Text',PlaceholderColor3='SubText'},ZIndex=24})o.OnChanged(function()if aK and
aK.Parent then aK.PlaceholderText=o.t'fluent.search.placeholder'end end)ah(
'ImageLabel',{Size=UDim2.fromOffset(as.Icon-2,as.Icon-2),Position=UDim2.new(0,8,
0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,Image=
'rbxassetid://10734943674',Parent=aJ,ZIndex=25,ThemeTag={ImageColor3='SubText'}}
)C.AddSignal(aK.Focused,function()C.Retag(aL,'Color','FocusBorder')end)C.
AddSignal(aK.FocusLost,function()C.Retag(aL,'Color','InElementBorder')end)aF.
Position=UDim2.fromOffset(5,aC+10)aF.Size=UDim2.new(1,-5,1,-(aC+15))local aM=0
local function ApplyFilter()aM=aM+1 local aN=aM task.spawn(function()task.wait(
0.01)if aN~=aM then return end local aO=(aK.Text or''):lower()for aP,aQ in next,
aF:GetChildren()do if not aQ:IsA'UIListLayout'then local aR=aQ:FindFirstChild
'ButtonLabel'and aQ.ButtonLabel.Text or''aQ.Visible=aO==''or aR:lower():find(aO,
1,true)~=nil end end task.wait()aI()task.wait()aH()task.wait()aG()end)end C.
AddSignal(aK:GetPropertyChangedSignal'Text',ApplyFilter)end local aL if ak.
DropdownsOutsideWindow then aL=0.25 else aL=0 end local aM,aN=ah('TextLabel',{
FontFace=Font.new(n.FontFamily),Text=o.t'fluent.dropdown.empty',TextSize=as.
ListText,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,Size=
UDim2.new(1,-10,0,aA),Position=UDim2.fromOffset(5+aD,am.Search and(aC+10)or 5),
Visible=false,ThemeTag={TextColor3='SubText'}}),ah('UIScale',{Scale=1})local aO,
aP=ah('Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=aL,ThemeTag={
BackgroundColor3='DropdownHolder'}},{aN,aJ,aM,aF,ah('UICorner',{CornerRadius=
UDim.new(0,6)}),ah('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
ThemeTag={Color='DropdownBorder'}}),ah('ImageLabel',{BackgroundTransparency=1,
Image='http://www.roblox.com/asset/?id=5554236805',ScaleType=Enum.ScaleType.
Slice,SliceCenter=Rect.new(23,23,277,277),Size=UDim2.fromScale(1,1)+UDim2.
fromOffset(30,30),Position=UDim2.fromOffset(-15,-15),ImageColor3=Color3.fromRGB(
0,0,0),ImageTransparency=0.1})}),ah('UISizeConstraint',{MinSize=Vector2.new(170,
0)})local aQ=ah('Frame',{BackgroundTransparency=1,Size=UDim2.fromOffset(170,300)
,Parent=n.GUI,Visible=false},{aO,aP})table.insert(n.OpenFrames,aQ)local aR local 
function ResolveWindowRoot()if aR and aR.Parent then return aR end aR=nil if n.
Window and n.Window.Root then aR=n.Window.Root elseif n.Windows and#n.Windows>0
then for aS=#n.Windows,1,-1 do local aT=n.Windows[aS]if aT and aT.Root then aR=
aT.Root break end end end if not aR and at then local aS=at.Parent while aS do
if aS:IsA'Frame'then if aS:FindFirstChild'ContainerCanvas'or(aS.Name and aS:
FindFirstChild'TitleBar')then aR=aS break end end if aS:IsA'ScreenGui'then break
end aS=aS.Parent end end return aR end ResolveWindowRoot()local aS,aT,aU=5,5,80
local function GuiOrigin()local aV=aQ.AbsoluteSize if aV.X>0 or aV.Y>0 then
local aW,aX=aQ.AbsolutePosition,aQ.Position return aW.X-aX.X.Offset,aW.Y-aX.Y.
Offset end local aW=n.GUI.AbsoluteSize if aW.Y>0 then return math.max(d.
ViewportSize.X-aW.X,0),math.max(d.ViewportSize.Y-aW.Y,0)end return 0,0 end local 
function ToLocal(aV,aW)local aX,aY=GuiOrigin()return aV-aX,aW-aY end local aV=0
local function VerifyPlacement(aW,aX)aV=aV+1 local aY=aV task.spawn(function()
for aZ=1,2 do g.Heartbeat:Wait()if aY~=aV or not am.Opened then return end local
a_=aQ.AbsolutePosition local a0,a1=aW-a_.X,aX-a_.Y if math.abs(a0)<1 and math.
abs(a1)<1 then return end local a2=aQ.Position aQ.Position=UDim2.fromOffset(math
.floor(a2.X.Offset+a0),math.floor(a2.Y.Offset+a1))end end)end local function 
GetScreenRect()local aW=n.GUI.AbsoluteSize if aW.X<1 or aW.Y<1 then aW=d.
ViewportSize end return aW.X,aW.Y end local function GetBounds()local aW,aX=
GetScreenRect()if not am.OpenToRight then local aY=ResolveWindowRoot()if aY then
local aZ,a_=ToLocal(aY.AbsolutePosition.X,aY.AbsolutePosition.Y)local a0=aY.
AbsoluteSize return math.max(aZ,0),math.max(a_,0),math.min(aZ+a0.X,aW),math.min(
a_+a0.Y,aX)end end return 0,0,aW,aX end local function ResolvePlacement(aW)local
aX,aY,aZ,a_=GetBounds()local a0,a1=ToLocal(az.AbsolutePosition.X,az.
AbsolutePosition.Y)local a2=a1+az.AbsoluteSize.Y local a3,a4,a5=(a_-aT)-(a2+aS),
(a1-aS)-(aY+aT),nil if aW<=a3 then a5=false elseif aW<=a4 then a5=true else a5=
a4>a3 end local a6=math.max(a5 and a4 or a3,0)local a7,a8=math.max(aU,math.min(
aW,a6)),(a_-aY)-aT*2 if a8>0 and a7>a8 then a7=a8 end return a5,math.floor(a7),
aY,a_ end function aG()if not aQ or not az then return end local aW,aY,a_,a0=
GetBounds()local a1,a2=ToLocal(az.AbsolutePosition.X,az.AbsolutePosition.Y)local
a3,a4,a5=az.AbsoluteSize.Y,math.max(aQ.Size.X.Offset,aQ.AbsoluteSize.X),aQ.Size.
Y.Offset if a5<=0 then a5=aQ.AbsoluteSize.Y end local a6,a7 if am.OpenToRight
then local a8,a9,ba=ResolveWindowRoot(),nil,nil if a8 then local bb,bc=ToLocal(
a8.AbsolutePosition.X,a8.AbsolutePosition.Y)a9=bb ba=bb+a8.AbsoluteSize.X a7=bc+
a8.AbsoluteSize.Y/2-a5/2 else a9=a1 ba=a1+az.AbsoluteSize.X a7=a2+a3/2-a5/2 end
a6=ba+aS if a6+a4>a_-aT then local bb=a9-a4-aS a6=(bb>=aW+aT)and bb or math.max(
aW+aT,a_-aT-a4)end am.OpenUp=false else local a8 a8,a5=ResolvePlacement(a5)am.
OpenUp=a8 if a5~=aQ.Size.Y.Offset then aQ.Size=UDim2.fromOffset(aQ.Size.X.Offset
,a5)end a6=a1-1 if a6+a4>a_-aT then a6=a_-aT-a4 end if a6<aW+aT then a6=aW+aT
end a7=a8 and(a2-aS-a5)or(a2+a3+aS)end local a8=math.max(aY+aT,a0-aT-a5)a7=math.
clamp(a7,aY+aT,a8)if am.OpenUp then aO.AnchorPoint=Vector2.new(0,1)aO.Position=
UDim2.fromScale(0,1)else aO.AnchorPoint=Vector2.new(0,0)aO.Position=UDim2.
fromScale(0,0)end am.SavedY=nil aQ.Position=UDim2.fromOffset(math.floor(a6),math
.floor(a7))if am.Opened then local a9,ba=GuiOrigin()VerifyPlacement(math.floor(
a6)+a9,math.floor(a7)+ba)end end local aW=0 function aH()if not aQ or not aO
then return end local aY=0 for a_,a0 in next,aF:GetChildren()do if not a0:IsA
'UIListLayout'and a0.Visible then aY=aY+1 end end aM.Visible=aY==0 local a_,a0,
a1,a2,a3=math.max(aY,1),aA,aB,am.Search and(aC+10)or 0,10 local a4,a5=a_*a0+(a_-
1)*a1+a3+a2,392 local a6=math.min(a4,a5)if am.OpenToRight then local a7,a8,a9,ba
=GetBounds()local bb=(ba-a8)-aT*2 if bb>0 then a6=math.floor(math.min(a6,bb))end
else local a8 a8,a6=ResolvePlacement(a6)end local a8=math.max(170,aW>0 and(aW+20
)or 170)if ak.FullWidth and az then a8=math.max(a8,az.AbsoluteSize.X)end local
a9,ba,bb=GetBounds()local bc=math.floor((bb-a9)-aT*2)if bc>0 then a8=math.min(a8
,bc)end if aP then aP.MinSize=Vector2.new(math.min(170,math.max(a8,1)),0)end aQ.
Size=UDim2.fromOffset(a8,a6)local bd=aY>10 aO.Size=UDim2.fromScale(1,bd and(a6/
math.max(a6,1))or 1)end function aI()aF.CanvasSize=UDim2.fromOffset(0,aE.
AbsoluteContentSize.Y)end aH()aG()aI()local function Reflow()if not am.Opened
then return end aH()aG()end C.AddSignal(az:GetPropertyChangedSignal
'AbsolutePosition',function()if am.OpenToRight then return end aH()aG()end)if aR
then C.AddSignal(aR:GetPropertyChangedSignal'AbsolutePosition',Reflow)C.
AddSignal(aR:GetPropertyChangedSignal'AbsoluteSize',Reflow)end C.AddSignal(d:
GetPropertyChangedSignal'ViewportSize',Reflow)C.AddSignal(aE:
GetPropertyChangedSignal'AbsoluteContentSize',function()aI()task.wait()aH()task.
wait()aG()end)C.AddSignal(az.MouseButton1Click,function()if am.Opened then am:
Close()return end am:Open()end)C.AddSignal(az.InputBegan,function(aY)if aY.
UserInputType==Enum.UserInputType.Touch then if am.Opened then am:Close()return
end am:Open()end end)C.AddSignal(au:GetPropertyChangedSignal'Text',function()for
aY,a_ in next,aF:GetChildren()do if not a_:IsA'UIListLayout'then a_.Visible=true
end end aH()aG()end)C.AddSignal(h.InputBegan,function(aY)if aY.UserInputType==
Enum.UserInputType.MouseButton1 or aY.UserInputType==Enum.UserInputType.Touch
then local a_,a0,a1=aO.AbsolutePosition,aO.AbsoluteSize,21 if e.X<a_.X or e.X>a_
.X+a0.X or e.Y<(a_.Y-a1)or e.Y>a_.Y+a0.Y+a1 then am:Close()end end end)local aY,
a_,a0,a1,a2=ai.ScrollFrame,{},0,TweenInfo.new(0.16,Enum.EasingStyle.Quint,Enum.
EasingDirection.Out),TweenInfo.new(0.1,Enum.EasingStyle.Quad,Enum.
EasingDirection.In)local function ShowAllRows()for a3,a4 in next,aF:GetChildren(
)do if not a4:IsA'UIListLayout'then a4.Visible=true end end end function am.Open
(a3)am.Opened=true if am.OpenToRight then am.SavedY=nil end for a4,a5 in ipairs(
n.OpenFrames)do if a5~=aQ and a5.Visible then a5.Visible=false end end if aK and
not am.KeepSearch then aK.Text=''end a0=a0+1 aO.Size=UDim2.fromScale(1,1)aN.
Scale=0.94 aQ.Visible=true C.Retag(ay,'Color','FocusBorder')aH()aG()aI()b:
Create(aN,a1,{Scale=1}):Play()task.wait()am:ScrollToSelected()end function am.
ScrollToSelected(a3)local a4 if ak.Multi then if type(am.Value)=='table'then for
a5,a6 in ipairs(am.Options)do if am.Value[a6.Value]then a4=a6.Value break end
end end else a4=am.Value end local a5=a4~=nil and am.RowByValue and am.
RowByValue[a4]if not a5 or not a5.Parent or not a5.Visible then aF.
CanvasPosition=Vector2.zero return end local a6=0 for a8,a9 in ipairs(aF:
GetChildren())do if a9:IsA'GuiObject'and a9.Visible and a9.LayoutOrder<a5.
LayoutOrder then a6=a6+aA+aB end end local a8=aF.AbsoluteSize.Y local a9=math.
max(0,aF.CanvasSize.Y.Offset-a8)local ba=math.clamp(math.floor(a6-(a8-aA)/2),0,
a9)aF.CanvasPosition=Vector2.new(0,ba)end function am.Close(a3)local a4=am.
Opened if a4 then C.Retag(ay,'Color','InElementBorder')for a5,a6 in next,a_ do
a6:SetHovered(false)end end am.Opened=false if am.OpenToRight then am.SavedY=nil
end am:Display()if a4 and aQ.Visible then a0=a0+1 local a5,a6=a0,b:Create(aN,a2,
{Scale=0.96})a6.Completed:Connect(function()if a5~=a0 or am.Opened then return
end aQ.Visible=false aN.Scale=1 aO.Size=UDim2.fromScale(1,1)ShowAllRows()end)a6:
Play()else aQ.Visible=false aO.Size=UDim2.fromScale(1,1)ShowAllRows()end end
function am.Toggle(a3)if am.Opened then am:Close()else am:Open()end end function
am.SetPlaceholder(a3,a4)am.Placeholder=a4 am:Display()end local function 
PlaceholderText()if am.Placeholder~=nil then return tostring(o.Text(am.
Placeholder)or'')end return o.t'fluent.dropdown.placeholder'end function am.
Display(a3)SyncOptions()EnsureMultiValue()local a4=''if ak.Multi then local a5={
}for a6,a8 in ipairs(am.Options)do if am.Value[a8.Value]then a5[#a5+1]=tostring(
a8.Label)end end if#a5>ao then a4=o.t('fluent.dropdown.selected',{count=#a5})
else a4=table.concat(a5,', ')end else a4=am:GetLabel(am.Value)end local a5=a4==
''C.Retag(au,'TextColor3',a5 and'SubText'or'Text')au.Text=a5 and
PlaceholderText()or a4 end o.OnChanged(function()if not au.Parent then return
end aM.Text=o.t'fluent.dropdown.empty'am:Display()end)function am.
GetActiveValues(a3)EnsureMultiValue()if ak.Multi then local a4={}for a5,a6 in
next,am.Value do table.insert(a4,a5)end return a4 else return am.Value and 1 or
0 end end function am.SetActiveValues(a3,a4)am.Value=a4 n:SafeCallback(am.
Callback,am.Value)n:SafeCallback(am.Changed,am.Value)am:BuildDropdownList()end
function am.BuildDropdownList(a3)SyncOptions()EnsureMultiValue()local a4,a5={},{
}for a6,a8 in next,aF:GetChildren()do if not a8:IsA'UIListLayout'then a8:
Destroy()end end local a6=0 for a8,a9 in ipairs(am.Options)do local ba,bb,bc={},
a9.Value,a9.Label a6=a6+1 local bd,be,bf=ah('Frame',{Size=UDim2.fromOffset(4,14)
,Position=UDim2.new(0,-1,0.5,0),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,Visible=false,ThemeTag={BackgroundColor3='Accent'}}),
ah('TextLabel',{FontFace=Font.new(n.FontFamily),Text=bc,TextColor3=Color3.
fromRGB(200,200,200),TextSize=as.ListText,TextXAlignment=Enum.TextXAlignment.
Left,BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=1,Size=
UDim2.new(1,-(aD+8),1,0),Position=UDim2.fromOffset(aD,0),Name='ButtonLabel',
ThemeTag={TextColor3='Text'}}),ah('ImageLabel',{Image='rbxassetid://10709790644'
,Size=UDim2.fromOffset(as.Icon-2,as.Icon-2),AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0,aD/2,0.5,0),BackgroundTransparency=1,Visible=false,Name=
'ButtonCheck',ThemeTag={ImageColor3='Text'}})local bg,bh,bi=ah('TextButton',{
Size=UDim2.new(1,-5,0,aA),BackgroundTransparency=1,ZIndex=23,Text='',
AutoButtonColor=false,LayoutOrder=a8,Parent=aF,ThemeTag={BackgroundColor3=
'Accent'}},{bd,bf,be,ah('UICorner',{CornerRadius=UDim.new(0,4)})}),nil,false if
ak.Multi then bh=am.Value[bb]else bh=am.Value==bb end local bj=TweenInfo.new(
0.08,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)local function Paint(bk)
local bl=bi and 0 or 1 if bk then b:Create(bg,bj,{BackgroundTransparency=bl}):
Play()else bg.BackgroundTransparency=bl end local bm=bi and'ButtonPrimaryFg'or
'Text'C.Retag(be,'TextColor3',bm)C.Retag(bf,'ImageColor3',bm)bf.Visible=bh and
true or false end function ba.SetHovered(bk,bl)if bi~=bl then bi=bl Paint(true)
end end C.AddSignal(bg.MouseEnter,function()ba:SetHovered(true)end)C.AddSignal(
bg.MouseLeave,function()ba:SetHovered(false)end)C.AddSignal(bg.InputEnded,
function(bk)if bk.UserInputType==Enum.UserInputType.Touch then ba:SetHovered(
false)end end)function ba.UpdateButton(bk)if ak.Multi then bh=am.Value[bb]else
bh=am.Value==bb end Paint()end af(bg.Activated,function()if ak.NoSelect then
return end local bk=not bh if am:GetActiveValues()==1 and not bk and not ak.
AllowNull then else if ak.Multi then if bk and an~=math.huge then local bl,bm=0
for bn,P in ipairs(am.Options)do if am.Value[P.Value]then bl=bl+1 bm=bm==nil and
P.Value or bm end end if bl>=an and bm~=nil then am.Value[bm]=nil for bn,P in
next,a4 do P:UpdateButton()end end end bh=bk am.Value[bb]=bh and true or nil
else bh=bk am.Value=bh and bb or nil for bl,bm in next,a4 do bm:UpdateButton()
end end ba:UpdateButton()am:Display()n:SafeCallback(am.Callback,am.Value)n:
SafeCallback(am.Changed,am.Value)end end)ba:UpdateButton()am:Display()if ak.
OnRowBuilt then n:SafeCallback(ak.OnRowBuilt,{Button=bg,Label=be,Selector=bd,
Value=bb,Text=be.Text})end a4[bg]=ba a5[bb]=bg end am.RowByValue=a5 a_=a4 aW=0
for a8,a9 in next,a4 do if a8.ButtonLabel then local ba=a8.ButtonLabel.
TextBounds.X if ba>aW then aW=ba end end end aW=math.max(150,aW+40+aD)aI()aH()if
am.Opened then aG()end end function am.SetValues(a3,a4)if a4 then ApplyValues(a4
)end am:BuildDropdownList()end function am.OnChanged(a3,a4)am.Changed=a4 a4(am.
Value)end function am.SetValue(a3,a4)SyncOptions()if am.Multi then local a5={}
for a6,a8 in next,a4 do if table.find(am.ValueList,a6)then a5[a6]=true end end
if an~=math.huge then local a6=0 for a8,a9 in ipairs(am.Options)do if a5[a9.
Value]then a6=a6+1 if a6>an then a5[a9.Value]=nil end end end end am.Value=a5
else if not a4 then am.Value=nil elseif table.find(am.ValueList,a4)then am.Value
=a4 end end am:BuildDropdownList()n:SafeCallback(am.Callback,am.Value)n:
SafeCallback(am.Changed,am.Value)end function am.Destroy(a3)ar:Destroy()n.
Options[aj]=nil end am:BuildDropdownList()am:Display()local a3={}if type(ak.
Default)=='string'then local a4=table.find(am.ValueList,ak.Default)if a4 then
table.insert(a3,a4)end elseif type(ak.Default)=='table'then for a4,a5 in next,ak
.Default do local a6=table.find(am.ValueList,a5)if a6 then table.insert(a3,a6)
end end elseif type(ak.Default)=='number'and am.ValueList[ak.Default]~=nil then
table.insert(a3,ak.Default)end if ak.Multi and#a3>an then for a4=#a3,an+1,-1 do
table.remove(a3,a4)end end if next(a3)then for a4=1,#a3 do local a5=a3[a4]if ak.
Multi then am.Value[am.ValueList[a5] ]=true else am.Value=am.ValueList[a5]end if
not ak.Multi then break end end am:BuildDropdownList()am:Display()end n.Options[
aj]=am return am end return ag end)()ae.Paragraph=(function()local ag={}ag.
__index=ag ag.__type='Paragraph'function ag.New(ah,ai)ai.Content=ai.Content or''
local aj=ac.Element(ai.Title,ai.Content,ag.Container,false,ai)aj.Frame.
BackgroundTransparency=0.92 aj.Border.Transparency=0.6 aj.SetTitle=aj.SetTitle
aj.SetDesc=aj.SetDesc aj.Visible=aj.Visible aj.Elements=aj return aj end return
ag end)()ae.Slider=(function()local ag={}ag.__index=ag ag.__type='Slider'
function ag.New(ah,ai,aj)assert(aj.Title,'Slider - Missing Title.')assert(aj.
Default,'Slider - Missing default value.')assert(aj.Min,
'Slider - Missing minimum value.')assert(aj.Max,
'Slider - Missing maximum value.')assert(aj.Rounding,
'Slider - Missing rounding value.')local ak,al,am,an={Value=nil,Min=aj.Min,Max=
aj.Max,Rounding=aj.Rounding,Suffix=(type(aj.Suffix)=='string'and aj.Suffix)or'',
Callback=aj.Callback or function(ak)end,Type='Slider'},false,ac.Element(aj.Title
,aj.Description,ah.Container,false,aj),H.M.DescHeight am.DescLabel.Size=UDim2.
new(1,-170,0,an)ak.Elements=am ak.SetTitle=am.SetTitle ak.SetDesc=am.SetDesc ak.
Visible=am.Visible local ao,ap,aq=14,16,18 local ar,as=D('ImageLabel',{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.
fromOffset(ao,ao),ZIndex=2,Image='http://www.roblox.com/asset/?id=12266946128',
ThemeTag={ImageColor3='Accent'}}),D('Frame',{AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(0,0),BackgroundTransparency=
0.82,ZIndex=1,ThemeTag={BackgroundColor3='Accent'}},{D('UICorner',{CornerRadius=
UDim.new(1,0)})})local at,au=D('Frame',{BackgroundTransparency=1,Position=UDim2.
fromOffset(7,0),Size=UDim2.new(1,-14,1,0)},{as,ar}),false local function 
SizeKnob()local av=(al and aq)or(au and ap)or ao b:Create(ar,TweenInfo.new(0.18,
Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(av,av)}):
Play()local aw=al and 28 or 0 b:Create(as,TweenInfo.new(0.22,Enum.EasingStyle.
Quart,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(aw,aw)}):Play()end local
av,aw,ax=D('Frame',{Size=UDim2.new(0,0,1,0),ThemeTag={BackgroundColor3='Accent'}
},{D('UICorner',{CornerRadius=UDim.new(1,0)})}),D('TextLabel',{FontFace=Font.
new(n.FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.Normal),Text='Value',
TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,BackgroundColor3=Color3.
fromRGB(255,255,255),BackgroundTransparency=0,Size=UDim2.new(0,0,0,20),
AutomaticSize=Enum.AutomaticSize.X,Position=UDim2.new(0,-10,0.5,0),AnchorPoint=
Vector2.new(1,0.5),ThemeTag={TextColor3='Text',BackgroundColor3='InputBg'}},{D(
'UICorner',{CornerRadius=UDim.new(0,4)}),D('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Transparency=0,ThemeTag={Color='InputBorder'}}),D(
'UIPadding',{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})}),D(
'TextBox',{FontFace=Font.new(n.FontFamily),Text='',TextSize=12,TextXAlignment=
Enum.TextXAlignment.Right,BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=0.8,Size=UDim2.new(0,0,0,14),Position=UDim2.new(0,-4,0.5,
0),AnchorPoint=Vector2.new(1,0.5),PlaceholderText=o.t'fluent.common.value',
ClearTextOnFocus=false,Visible=true,TextWrapped=false,TextTransparency=1,
BackgroundTransparency=1,ThemeTag={TextColor3='SubText',BackgroundColor3=
'Element'}},{D('UICorner',{CornerRadius=UDim.new(0,3)}),D('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=Color3.fromRGB(0,0,0),
Transparency=1,Thickness=1})})o.OnChanged(function()if ax and ax.Parent then ax.
PlaceholderText=o.t'fluent.common.value'end end)local ay=D('Frame',{Size=UDim2.
new(1,0,0,4),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),
BackgroundTransparency=0,Parent=am.Frame,ThemeTag={BackgroundColor3='SliderRail'
}},{D('UICorner',{CornerRadius=UDim.new(1,0)}),D('UISizeConstraint',{MinSize=
Vector2.new(70,0),MaxSize=Vector2.new(150,math.huge)}),aw,ax,av,at})local 
function FitSliderDesc()local az=am.Frame.AbsoluteSize.X if az<=0 then return
end local aA,aB=ay.AbsoluteSize.X+20,math.max(0,az-28-60)am.DescLabel.Size=UDim2
.new(1,-math.min(aA,aB),0,an)end af(ay:GetPropertyChangedSignal'AbsoluteSize',
FitSliderDesc)af(am.Frame:GetPropertyChangedSignal'AbsoluteSize',FitSliderDesc)
FitSliderDesc()local az,aA=false,false local function calculateInputWidth(aB)
local aC,aD,aE,aF=game:GetService'TextService':GetTextSize(aB or'0',12,n.
FontEnum,Vector2.new(1000,14)),8,25,80 return math.max(aE,math.min(aF,aC.X+aD))
end C.AddSignal(am.Frame.MouseEnter,function()az=true au=true SizeKnob()if not
ax:IsFocused()then aw.Visible=false ax.Text=tostring(ak.Value)local aB=
calculateInputWidth(tostring(ak.Value))ax.Size=UDim2.new(0,aB,0,14)aA=true local
aC=TweenInfo.new(0.25,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)b:Create(
ax,aC,{TextTransparency=0,BackgroundTransparency=0.8}):Play()b:Create(ax.
UIStroke,aC,{Transparency=0.7}):Play()end end)C.AddSignal(am.Frame.MouseLeave,
function()az=false au=false SizeKnob()if not ax:IsFocused()and aA then local aB=
TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.In)b:Create(ax,aB,
{TextTransparency=1,BackgroundTransparency=1}):Play()b:Create(ax.UIStroke,aB,{
Transparency=1}):Play()task.wait(0.2)aw.Visible=true aA=false end end)C.
AddSignal(ax.Changed,function(aB)if aB=='Text'then local aC=ax.Text local aD=aC:
gsub('[^%d%.%-]','')if aD:find'%-'and aD:find'%-'~=1 then aD=aD:gsub('%-','')end
local aE=0 aD=aD:gsub('%.',function()aE=aE+1 return aE==1 and'.'or''end)if aD~=
aC then ax.Text=aD end if ax.Visible then local aF=calculateInputWidth(aD)ax.
Size=UDim2.new(0,aF,0,14)end end end)C.AddSignal(ax.FocusLost,function(aB)local
aC=tonumber(ax.Text)if aC then ak:SetValue(aC)else ax.Text=tostring(ak.Value)end
if not az then local aD=TweenInfo.new(0.2,Enum.EasingStyle.Quart,Enum.
EasingDirection.In)b:Create(ax,aD,{TextTransparency=1,BackgroundTransparency=1})
:Play()b:Create(ax.UIStroke,aD,{Transparency=1}):Play()task.wait(0.2)aw.Visible=
true aA=false end end)C.AddSignal(ax.Focused,function()ax.Text=tostring(ak.Value
)end)local aB=D('TextLabel',{Name='SliderBubble',AnchorPoint=Vector2.new(0.5,1),
Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,Text='',FontFace=
Font.new(n.FontFamily,Enum.FontWeight.SemiBold,Enum.FontStyle.Normal),TextSize=
12,BackgroundTransparency=0,BorderSizePixel=0,Visible=false,ZIndex=60,Parent=E,
PaintTag={BackgroundColor3='Accent',TextColor3='ButtonPrimaryFg'}},{D('UICorner'
,{CornerRadius=UDim.new(0,6)}),D('UIPadding',{PaddingLeft=UDim.new(0,7),
PaddingRight=UDim.new(0,7)})})local aC,aD=D('UIScale',{Scale=0.6,Parent=aB}),0
local function PlaceBubble()if not aB.Visible then return end local aE,aF=ar.
AbsolutePosition,ar.AbsoluteSize local aG,aH=aE.X+aF.X/2,aE.Y+aF.Y/2 aB.Text=aw.
Text aB.Position=UDim2.fromOffset(math.floor(aG+0.5),math.floor(aH-aq/2-6))end
af(ar:GetPropertyChangedSignal'AbsolutePosition',PlaceBubble)local function 
SetDragging(aE)if al==aE then return end al=aE SizeKnob()aD=aD+1 local aF=aD if
aE then aB.Visible=true aC.Scale=0.6 aB.BackgroundTransparency=1 aB.
TextTransparency=1 PlaceBubble()local aG=TweenInfo.new(0.18,Enum.EasingStyle.
Back,Enum.EasingDirection.Out)b:Create(aC,aG,{Scale=1}):Play()b:Create(aB,aG,{
BackgroundTransparency=0,TextTransparency=0}):Play()else local aG=TweenInfo.new(
0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.In)b:Create(aC,aG,{Scale=0.6}):
Play()local aH=b:Create(aB,aG,{BackgroundTransparency=1,TextTransparency=1})aH.
Completed:Connect(function()if aD==aF then aB.Visible=false end end)aH:Play()end
end C.AddSignal(ax.InputBegan,function(aE)if aE.UserInputType==Enum.
UserInputType.MouseButton1 or aE.UserInputType==Enum.UserInputType.Touch then
SetDragging(false)end end)C.AddSignal(ar.InputBegan,function(aE)if aE.
UserInputType==Enum.UserInputType.MouseButton1 or aE.UserInputType==Enum.
UserInputType.Touch then SetDragging(true)end end)C.AddSignal(ar.InputEnded,
function(aE)if aE.UserInputType==Enum.UserInputType.MouseButton1 or aE.
UserInputType==Enum.UserInputType.Touch then SetDragging(false)end end)C.
AddSignal(h.InputEnded,function(aE)if al and(aE.UserInputType==Enum.
UserInputType.MouseButton1 or aE.UserInputType==Enum.UserInputType.Touch)then
SetDragging(false)end end)C.AddSignal(h.InputChanged,function(aE)if al then
local aF if aE.UserInputType==Enum.UserInputType.MouseMovement then aF=aE.
Position elseif aE.UserInputType==Enum.UserInputType.Touch then aF=aE.Position
end if aF then local aG=math.clamp((aF.X-at.AbsolutePosition.X)/at.AbsoluteSize.
X,0,1)ak:SetValue(ak.Min+((ak.Max-ak.Min)*aG))end end end)C.AddSignal(at.
InputBegan,function(aE)if aE.UserInputType==Enum.UserInputType.Touch then
SetDragging(true)local aF=math.clamp((aE.Position.X-at.AbsolutePosition.X)/at.
AbsoluteSize.X,0,1)ak:SetValue(ak.Min+((ak.Max-ak.Min)*aF))end end)C.AddSignal(
at.InputEnded,function(aE)if aE.UserInputType==Enum.UserInputType.Touch then
SetDragging(false)end end)function ak.OnChanged(aE,aF)ak.Changed=aF aF(ak.Value)
end local aE=false function ak.SetValue(aF,aG)aF.Value=n:Round(math.clamp(aG,ak.
Min,ak.Max),ak.Rounding)local aH=(aF.Value-ak.Min)/(ak.Max-ak.Min)local aI,aJ=
UDim2.new(aH,0,0.5,0),UDim2.fromScale(aH,1)if aE then local aK=al and TweenInfo.
new(0.07,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)or TweenInfo.new(0.3,
Enum.EasingStyle.Quart,Enum.EasingDirection.Out)b:Create(ar,aK,{Position=aI}):
Play()b:Create(as,aK,{Position=aI}):Play()b:Create(av,aK,{Size=aJ}):Play()else
ar.Position=aI as.Position=aI av.Size=aJ end aw.Text=tostring(aF.Value)..ak.
Suffix PlaceBubble()if ax.Visible then ax.Text=tostring(aF.Value)local aK=
calculateInputWidth(tostring(aF.Value))ax.Size=UDim2.new(0,aK,0,14)end n:
SafeCallback(ak.Callback,aF.Value)n:SafeCallback(ak.Changed,aF.Value)end
function ak.Destroy(aF)am:Destroy()aB:Destroy()n.Options[ai]=nil end ak:
SetValue(aj.Default)aE=true n.Options[ai]=ak return ak end return ag end)()ae.
Keybind=(function()local ag={}ag.__index=ag ag.__type='Keybind'function ag.New(
ah,ai,aj)assert(aj.Title,'KeyBind - Missing Title')assert(aj.Default,
'KeyBind - Missing default value.')local ak,al,am={Value=aj.Default,Toggled=
false,Mode=aj.Mode or'Toggle',Type='Keybind',Callback=aj.Callback or function(ak
)end,ChangedCallback=aj.ChangedCallback or function(ak)end},false,ac.Element(aj.
Title,aj.Description,ah.Container,true,aj)ak.SetTitle=am.SetTitle ak.SetDesc=am.
SetDesc ak.Visible=am.Visible ak.Elements=am local an=D('TextLabel',{FontFace=
Font.new(n.FontFamily,Enum.FontWeight.Regular,Enum.FontStyle.Normal),Text=aj.
Default,TextColor3=Color3.fromRGB(240,240,240),TextSize=H.M.TitleSize,
TextXAlignment=Enum.TextXAlignment.Center,Size=UDim2.new(0,0,0,14),Position=
UDim2.new(0,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=Color3.
fromRGB(255,255,255),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1
,ThemeTag={TextColor3='Text'}})local ao=D('TextButton',{Size=UDim2.fromOffset(0,
H.M.Control),Position=UDim2.new(1,-10,0.5,0),AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=0,Parent=am.Frame,AutomaticSize=Enum.AutomaticSize.X,
ThemeTag={BackgroundColor3='Keybind'}},{D('UICorner',{CornerRadius=UDim.new(0,4)
}),D('UIPadding',{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)}),D(
'UIStroke',{Transparency=0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,ThemeTag=
{Color='KbdBorder'}}),an})function ak.GetState(ap)if h:GetFocusedTextBox()and ak
.Mode~='Always'then return false end if ak.Mode=='Always'then return true elseif
ak.Mode=='Hold'then if ak.Value=='None'then return false end local aq=ak.Value
if aq=='MouseLeft'or aq=='MouseRight'then return aq=='MouseLeft'and h:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)or aq=='MouseRight'and h:
IsMouseButtonPressed(Enum.UserInputType.MouseButton2)else return h:IsKeyDown(
Enum.KeyCode[ak.Value])end else return ak.Toggled end end function ak.SetValue(
ap,aq,ar)aq=aq or ak.Key ar=ar or ak.Mode an.Text=aq ak.Value=aq ak.Mode=ar end
function ak.OnClick(ap,aq)ak.Clicked=aq end function ak.OnChanged(ap,aq)ak.
Changed=aq aq(ak.Value)end function ak.DoClick(ap)n:SafeCallback(ak.Callback,ak.
Toggled)n:SafeCallback(ak.Clicked,ak.Toggled)end function ak.Destroy(ap)am:
Destroy()n.Options[ai]=nil end C.AddSignal(ao.InputBegan,function(ap)if ap.
UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.
UserInputType.Touch then al=true an.Text='...'wait(0.2)local aq aq=h.InputBegan:
Connect(function(ar)local as if ar.UserInputType==Enum.UserInputType.Keyboard
then as=ar.KeyCode.Name elseif ar.UserInputType==Enum.UserInputType.MouseButton1
then as='MouseLeft'elseif ar.UserInputType==Enum.UserInputType.MouseButton2 then
as='MouseRight'end local at at=h.InputEnded:Connect(function(au)if au.KeyCode.
Name==as or as=='MouseLeft'and au.UserInputType==Enum.UserInputType.MouseButton1
or as=='MouseRight'and au.UserInputType==Enum.UserInputType.MouseButton2 then al
=false an.Text=as ak.Value=as n:SafeCallback(ak.ChangedCallback,au.KeyCode or au
.UserInputType)n:SafeCallback(ak.Changed,au.KeyCode or au.UserInputType)aq:
Disconnect()at:Disconnect()end end)end)end end)C.AddSignal(h.InputBegan,function
(ap)if not al and not h:GetFocusedTextBox()then if ak.Mode=='Toggle'then local
aq=ak.Value if aq=='MouseLeft'or aq=='MouseRight'then if aq=='MouseLeft'and ap.
UserInputType==Enum.UserInputType.MouseButton1 or aq=='MouseRight'and ap.
UserInputType==Enum.UserInputType.MouseButton2 then ak.Toggled=not ak.Toggled ak
:DoClick()end elseif ap.UserInputType==Enum.UserInputType.Keyboard then if ap.
KeyCode.Name==aq then ak.Toggled=not ak.Toggled ak:DoClick()end end end end end)
n.Options[ai]=ak return ak end return ag end)()ae.Colorpicker=(function()local
ag={}ag.__index=ag ag.__type='Colorpicker'function ag.New(ah,ai,aj)assert(aj.
Title,'Colorpicker - Missing Title')assert(aj.Default,
'AddColorPicker: Missing default value.')local ak={Value=aj.Default,Transparency
=aj.Transparency or 0,Type='Colorpicker',Title=type(aj.Title)=='string'and aj.
Title or'Colorpicker',Callback=aj.Callback or function(ak)end}function ak.
SetHSVFromRGB(al,am)local an,ao,ap=Color3.toHSV(am)ak.Hue=an ak.Sat=ao ak.Vib=ap
end ak:SetHSVFromRGB(ak.Value)local al=ac.Element(aj.Title,aj.Description,ah.
Container,true,aj)ak.SetTitle=al.SetTitle ak.SetDesc=al.SetDesc ak.Visible=al.
Visible ak.Elements=al local am=D('Frame',{Size=UDim2.fromScale(1,1),
BackgroundColor3=ak.Value,Parent=al.Frame},{D('UICorner',{CornerRadius=UDim.new(
0,6)})})D('ImageLabel',{Size=UDim2.fromOffset(H.M.Swatch,H.M.Swatch),Position=
UDim2.new(1,-10,0.5,0),AnchorPoint=Vector2.new(1,0.5),Parent=al.Frame,Image=
'http://www.roblox.com/asset/?id=14204231522',ImageTransparency=0.45,ScaleType=
Enum.ScaleType.Tile,TileSize=UDim2.fromOffset(40,40)},{D('UICorner',{
CornerRadius=UDim.new(0,6)}),D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.
Border,Transparency=0,ThemeTag={Color='InputBorder'}}),am})local function 
CreateColorDialog()local an=ac.Dialog:Create()an.Title.Text=ak.Title an.Root.
Size=UDim2.fromOffset(430,330)local ao,ap,aq,ar=ak.Hue,ak.Sat,ak.Vib,ak.
Transparency local function CreateInput()local as=ac.Textbox()as.Frame.Parent=an
.Root as.Frame.Size=UDim2.new(0,90,0,32)return as end local function 
CreateInputLabel(as,at)return D('TextLabel',{FontFace=Font.new(n.FontFamily,Enum
.FontWeight.Medium,Enum.FontStyle.Normal),Text=as,TextColor3=Color3.fromRGB(240,
240,240),TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,0,
0,32),Position=at,BackgroundTransparency=1,Parent=an.Root,ThemeTag={TextColor3=
'Text'}})end local function GetRGB()local as=Color3.fromHSV(ao,ap,aq)return{R=
math.floor(as.r*255),G=math.floor(as.g*255),B=math.floor(as.b*255)}end local as=
D('ImageLabel',{Size=UDim2.new(0,18,0,18),ScaleType=Enum.ScaleType.Fit,
AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Image=
'http://www.roblox.com/asset/?id=4805639000'})local at,au=D('ImageLabel',{Size=
UDim2.fromOffset(180,160),Position=UDim2.fromOffset(20,55),Image=
'rbxassetid://4155801252',BackgroundColor3=ak.Value,BackgroundTransparency=0,
Parent=an.Root},{D('UICorner',{CornerRadius=UDim.new(0,4)}),as}),D('Frame',{
BackgroundColor3=ak.Value,Size=UDim2.fromScale(1,1),BackgroundTransparency=ak.
Transparency},{D('UICorner',{CornerRadius=UDim.new(0,4)})})D('ImageLabel',{Image
='http://www.roblox.com/asset/?id=14204231522',ImageTransparency=0.45,ScaleType=
Enum.ScaleType.Tile,TileSize=UDim2.fromOffset(40,40),BackgroundTransparency=1,
Position=UDim2.fromOffset(112,220),Size=UDim2.fromOffset(88,24),Parent=an.Root},
{D('UICorner',{CornerRadius=UDim.new(0,4)}),D('UIStroke',{Thickness=2,
Transparency=0.75}),au})local av=D('Frame',{BackgroundColor3=ak.Value,Size=UDim2
.fromScale(1,1),BackgroundTransparency=0},{D('UICorner',{CornerRadius=UDim.new(0
,4)})})D('ImageLabel',{Image='http://www.roblox.com/asset/?id=14204231522',
ImageTransparency=0.45,ScaleType=Enum.ScaleType.Tile,TileSize=UDim2.fromOffset(
40,40),BackgroundTransparency=1,Position=UDim2.fromOffset(20,220),Size=UDim2.
fromOffset(88,24),Parent=an.Root},{D('UICorner',{CornerRadius=UDim.new(0,4)}),D(
'UIStroke',{Thickness=2,Transparency=0.75}),av})local aw={}for ax=0,1,0.1 do
table.insert(aw,ColorSequenceKeypoint.new(ax,Color3.fromHSV(ax,1,1)))end local
ax,ay=D('UIGradient',{Color=ColorSequence.new(aw),Rotation=90}),D('Frame',{Size=
UDim2.new(1,0,1,-10),Position=UDim2.fromOffset(0,5),BackgroundTransparency=1})
local az,aA,aB=D('ImageLabel',{Size=UDim2.fromOffset(14,14),Image=
'http://www.roblox.com/asset/?id=12266946128',Parent=ay,ThemeTag={ImageColor3=
'DialogInput'}}),D('Frame',{Size=UDim2.fromOffset(12,190),Position=UDim2.
fromOffset(210,55),Parent=an.Root},{D('UICorner',{CornerRadius=UDim.new(1,0)}),
ax,ay}),CreateInput()aB.Frame.Position=UDim2.fromOffset(aj.Transparency and 260
or 240,55)CreateInputLabel('Hex',UDim2.fromOffset(aj.Transparency and 360 or 340
,55))local aC=CreateInput()aC.Frame.Position=UDim2.fromOffset(aj.Transparency
and 260 or 240,95)CreateInputLabel('Red',UDim2.fromOffset(aj.Transparency and
360 or 340,95))local aD=CreateInput()aD.Frame.Position=UDim2.fromOffset(aj.
Transparency and 260 or 240,135)CreateInputLabel('Green',UDim2.fromOffset(aj.
Transparency and 360 or 340,135))local aE=CreateInput()aE.Frame.Position=UDim2.
fromOffset(aj.Transparency and 260 or 240,175)CreateInputLabel('Blue',UDim2.
fromOffset(aj.Transparency and 360 or 340,175))local aF if aj.Transparency then
aF=CreateInput()aF.Frame.Position=UDim2.fromOffset(260,215)CreateInputLabel(
'Alpha',UDim2.fromOffset(360,215))end local aG,aH,aI if aj.Transparency then
local aJ=D('Frame',{Size=UDim2.new(1,0,1,-10),Position=UDim2.fromOffset(0,5),
BackgroundTransparency=1})aH=D('ImageLabel',{Size=UDim2.fromOffset(14,14),Image=
'http://www.roblox.com/asset/?id=12266946128',Parent=aJ,ThemeTag={ImageColor3=
'DialogInput'}})aI=D('Frame',{Size=UDim2.fromScale(1,1)},{D('UIGradient',{
Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1)},Rotation=270}),D('UICorner',{CornerRadius=UDim.
new(1,0)})})aG=D('Frame',{Size=UDim2.fromOffset(12,190),Position=UDim2.
fromOffset(230,55),Parent=an.Root,BackgroundTransparency=1},{D('UICorner',{
CornerRadius=UDim.new(1,0)}),D('ImageLabel',{Image=
'http://www.roblox.com/asset/?id=14204231522',ImageTransparency=0.45,ScaleType=
Enum.ScaleType.Tile,TileSize=UDim2.fromOffset(40,40),BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),Parent=an.Root},{D('UICorner',{CornerRadius=UDim.new(1
,0)})}),aI,aJ})end local function Display()at.BackgroundColor3=Color3.fromHSV(ao
,1,1)az.Position=UDim2.new(0,-1,ao,-6)as.Position=UDim2.new(ap,0,1-aq,0)av.
BackgroundColor3=Color3.fromHSV(ao,ap,aq)aB.Input.Text='#'..Color3.fromHSV(ao,ap
,aq):ToHex()aC.Input.Text=GetRGB().R aD.Input.Text=GetRGB().G aE.Input.Text=
GetRGB().B if aj.Transparency then aI.BackgroundColor3=Color3.fromHSV(ao,ap,aq)
av.BackgroundTransparency=ar aH.Position=UDim2.new(0,-1,1-ar,-6)aF.Input.Text=n:
Round((1-ar)*100,0)..'%'end end C.AddSignal(aB.Input.FocusLost,function(aJ)if aJ
then local aK,aL=pcall(Color3.fromHex,aB.Input.Text)if aK and typeof(aL)==
'Color3'then ao,ap,aq=Color3.toHSV(aL)end end Display()end)C.AddSignal(aC.Input.
FocusLost,function(aJ)if aJ then local aK=GetRGB()local aL,aM=pcall(Color3.
fromRGB,aC.Input.Text,aK.G,aK.B)if aL and typeof(aM)=='Color3'then if tonumber(
aC.Input.Text)<=255 then ao,ap,aq=Color3.toHSV(aM)end end end Display()end)C.
AddSignal(aD.Input.FocusLost,function(aJ)if aJ then local aK=GetRGB()local aL,aM
=pcall(Color3.fromRGB,aK.R,aD.Input.Text,aK.B)if aL and typeof(aM)=='Color3'then
if tonumber(aD.Input.Text)<=255 then ao,ap,aq=Color3.toHSV(aM)end end end
Display()end)C.AddSignal(aE.Input.FocusLost,function(aJ)if aJ then local aK=
GetRGB()local aL,aM=pcall(Color3.fromRGB,aK.R,aK.G,aE.Input.Text)if aL and
typeof(aM)=='Color3'then if tonumber(aE.Input.Text)<=255 then ao,ap,aq=Color3.
toHSV(aM)end end end Display()end)if aj.Transparency then C.AddSignal(aF.Input.
FocusLost,function(aJ)if aJ then pcall(function()local aK=tonumber(aF.Input.Text
)if aK>=0 and aK<=100 then ar=1-aK*0.01 end end)end Display()end)end C.
AddSignal(at.InputBegan,function(aJ)if aJ.UserInputType==Enum.UserInputType.
MouseButton1 or aJ.UserInputType==Enum.UserInputType.Touch then while h:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do local aK=at.
AbsolutePosition.X local aL=aK+at.AbsoluteSize.X local aM,aN=math.clamp(e.X,aK,
aL),at.AbsolutePosition.Y local aO=aN+at.AbsoluteSize.Y local aP=math.clamp(e.Y,
aN,aO)ap=(aM-aK)/(aL-aK)aq=1-((aP-aN)/(aO-aN))Display()k:Wait()end end end)C.
AddSignal(aA.InputBegan,function(aJ)if aJ.UserInputType==Enum.UserInputType.
MouseButton1 or aJ.UserInputType==Enum.UserInputType.Touch then while h:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do local aK=aA.
AbsolutePosition.Y local aL=aK+aA.AbsoluteSize.Y local aM=math.clamp(e.Y,aK,aL)
ao=((aM-aK)/(aL-aK))Display()k:Wait()end end end)if aj.Transparency then C.
AddSignal(aG.InputBegan,function(aJ)if aJ.UserInputType==Enum.UserInputType.
MouseButton1 or aJ.UserInputType==Enum.UserInputType.Touch then while h:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do local aK=aG.
AbsolutePosition.Y local aL=aK+aG.AbsoluteSize.Y local aM=math.clamp(e.Y,aK,aL)
ar=1-((aM-aK)/(aL-aK))Display()k:Wait()end end end)end Display()an:Button(o.t
'fluent.common.done',function()ak:SetValue({ao,ap,aq},ar)end)an:Button(o.t
'fluent.common.cancel')an:Open()end function ak.Display(an)ak.Value=Color3.
fromHSV(ak.Hue,ak.Sat,ak.Vib)am.BackgroundColor3=ak.Value am.
BackgroundTransparency=ak.Transparency ag.Library:SafeCallback(ak.Callback,ak.
Value)ag.Library:SafeCallback(ak.Changed,ak.Value)end function ak.SetValue(an,ao
,ap)local aq=Color3.fromHSV(ao[1],ao[2],ao[3])ak.Transparency=ap or 0 ak:
SetHSVFromRGB(aq)ak:Display()end function ak.SetValueRGB(an,ao,ap)ak.
Transparency=ap or 0 ak:SetHSVFromRGB(ao)ak:Display()end function ak.OnChanged(
an,ao)ak.Changed=ao ao(ak.Value)end function ak.Destroy(an)al:Destroy()n.Options
[ai]=nil end C.AddSignal(al.Frame.MouseButton1Click,function()CreateColorDialog(
)end)C.AddSignal(al.Frame.InputBegan,function(an)if an.UserInputType==Enum.
UserInputType.Touch then CreateColorDialog()end end)ak:Display()n.Options[ai]=ak
return ak end return ag end)()ae.Input=(function()local ag={}ag.__index=ag ag.
__type='Input'function ag.New(ah,ai,aj)assert(aj.Title,'Input - Missing Title')
aj.Callback=aj.Callback or function()end local ak,al={Value=aj.Default or'',
Numeric=aj.Numeric or false,Finished=aj.Finished or false,Callback=aj.Callback
or function(ak)end,Type='Input'},ac.Element(aj.Title,aj.Description,ah.Container
,false,aj)ak.SetTitle=al.SetTitle ak.SetDesc=al.SetDesc ak.Visible=al.Visible ak
.Elements=al local am=ac.Textbox(al.Frame,true)am.Frame.Position=UDim2.new(1,-10
,0.5,0)am.Frame.AnchorPoint=Vector2.new(1,0.5)am.Frame.Size=UDim2.fromOffset(160
,H.M.Control)am.Input.Text=aj.Default or''function ak.SetPlaceholder(an,ao)am.
Input.PlaceholderText=o.Text(ao)or''end if o.IsTagged(aj.Placeholder)then ak.
RemoveLocalePlaceholder=o.Attach(ak,'Placeholder',aj.Placeholder)else ak:
SetPlaceholder(aj.Placeholder)end local an=am.Input function ak.SetValue(ao,ap)
if aj.MaxLength and#ap>aj.MaxLength then ap=ap:sub(1,aj.MaxLength)end if ak.
Numeric then if(not tonumber(ap))and ap:len()>0 then ap=ak.Value end end ak.
Value=ap an.Text=ap n:SafeCallback(ak.Callback,ak.Value)n:SafeCallback(ak.
Changed,ak.Value)end if ak.Finished then af(an.FocusLost,function(ao)if not ao
then return end ak:SetValue(an.Text)end)else af(an:GetPropertyChangedSignal
'Text',function()ak:SetValue(an.Text)end)end function ak.OnChanged(ao,ap)ak.
Changed=ap ap(ak.Value)end function ak.Destroy(ao)al:Destroy()n.Options[ai]=nil
end n.Options[ai]=ak return ak end return ag end)()ae.Priority=(function()local
ag={}ag.__index=ag ag.__type='Priority'function ag.New(ah,ai,aj)aj=aj or{}
assert(aj.Title,'Priority - Missing Title')local ak,al={Values={},Value={},Min=
aj.Min or 0,Max=aj.Max or 99,Type='Priority',Callback=aj.Callback or function()
end},nil local function declaredIndex(am)for an,ao in ipairs(ak.Values)do if ao
==am then return an end end return math.huge end function ak.GetOrder(am)local
an={}for ao,ap in ipairs(ak.Values)do an[#an+1]=ap end table.sort(an,function(ao
,ap)local aq,ar=ak.Value[ao]or 0,ak.Value[ap]or 0 if aq==ar then return
declaredIndex(ao)<declaredIndex(ap)end return aq>ar end)return an end local 
function rerender(am)local an=ak:GetOrder()if al then al:SetValues(an)al:
Display()end if am then n:SafeCallback(ak.Callback,an)n:SafeCallback(ak.Changed,
an)end return an end local function commit(am,an)local ao=tonumber(an)if not ao
then rerender(false)return end ak.Value[am]=math.clamp(math.floor(ao),ak.Min,ak.
Max)rerender(true)end ae.Dropdown.Container=ah.Container ae.Dropdown.Type=ah.
Type ae.Dropdown.ScrollFrame=ah.ScrollFrame ae.Dropdown.Library=n al=ae.Dropdown
:New(ai,{Title=aj.Title,Description=aj.Description,Values={},Multi=false,
AllowNull=true,Search=aj.Search,NoSelect=true,FullWidth=(aj.FullWidth~=false),
OnRowBuilt=function(am)local an=ak.Value[am.Value]or 0 am.Label.Text=string.
format('%d. %s',an,am.Value)am.Label.Size=UDim2.new(1,-85,1,0)am.Label.
TextTruncate=Enum.TextTruncate.AtEnd local ao=ac.Textbox(am.Button,true)ao.Frame
.Size=UDim2.fromOffset(58,24)ao.Frame.AnchorPoint=Vector2.new(1,0.5)ao.Frame.
Position=UDim2.new(1,-8,0.5,0)ao.Frame.ZIndex=24 ao.Input.ZIndex=25 ao.Input.
TextXAlignment=Enum.TextXAlignment.Center ao.Input.TextSize=13 ao.Input.Position
=UDim2.fromOffset(0,0)ao.Input.Text=tostring(an)C.AddSignal(ao.Input.FocusLost,
function()commit(am.Value,ao.Input.Text)end)end})al.OpenToRight=false function
al.Display(am)if not al.DisplayLabel then return end local an,ao=ak:GetOrder(),o
.Text(aj.Title)or''C.Retag(al.DisplayLabel,'TextColor3',(#an>0)and'Text'or
'SubText')al.DisplayLabel.Text=(#an>0)and(ao..': '..table.concat(an,' > '))or
'--'end if al.Inner then local am=C.New('ImageButton',{Image=n:GetIcon'copy'or
'rbxassetid://10734898355',Size=UDim2.fromOffset(16,16),AnchorPoint=Vector2.new(
1,0.5),Position=UDim2.new(1,-30,0.5,0),BackgroundTransparency=1,Parent=al.Inner,
ThemeTag={ImageColor3='SubText'}})if al.DisplayLabel then al.DisplayLabel.Size=
UDim2.new(1,-64,0.5,0)end C.AddSignal(am.MouseButton1Click,function()local an=
setclipboard or toclipboard or(syn and syn.write_clipboard)if type(an)==
'function'and al.DisplayLabel then pcall(an,al.DisplayLabel.Text)end end)end ak.
Dropdown=al ak.Elements=al.Elements ak.SetTitle=al.SetTitle ak.SetDesc=al.
SetDesc ak.Visible=al.Visible function ak.Open(am)al:Open()end function ak.Close
(am)al:Close()end function ak.SetValues(am,an)ak.Values={}for ao,ap in ipairs(an
or{})do ak.Values[#ak.Values+1]=tostring(ap)end local ao=ak.Value ak.Value={}
local ap=#ak.Values for aq,ar in ipairs(ak.Values)do ak.Value[ar]=ao[ar]or math.
clamp(ap-aq+1,ak.Min,ak.Max)end rerender(false)end function ak.SetValue(am,an)if
type(an)=='table'then for ao,ap in pairs(an)do if ak.Value[tostring(ao)]~=nil
and tonumber(ap)then ak.Value[tostring(ao)]=math.clamp(math.floor(tonumber(ap)),
ak.Min,ak.Max)end end end rerender(true)end function ak.OnChanged(am,an)ak.
Changed=an an(ak:GetOrder())end function ak.Destroy(am)al:Destroy()n.Options[ai]
=nil end ak:SetValues(aj.Values)n.Options[ai]=ak return ak end return ag end)()
ae.Divider=(function()local ag={}ag.__index=ag ag.__type='Divider'function ag.
New(ah,ai)ai=ai or{}local aj,ak=ai.Thickness or 1,{Type='Divider'}local al=D(
'Frame',{Name='TextButton',LayoutOrder=7,Size=UDim2.new(1,0,0,aj+12),
BackgroundTransparency=1,Parent=ah.Container},{D('Frame',{Name='Line',
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.new(1,0,
0,aj),BorderSizePixel=0,ThemeTag={BackgroundColor3='TitleBarLine'}})})ak.
Instance=al function ak.SetVisible(am,an)al.Visible=an end function ak.Destroy(
am)al:Destroy()end return ak end return ag end)()function C.IsPress(ag)local ah=
ag.UserInputType return ah==Enum.UserInputType.MouseButton1 or ah==Enum.
UserInputType.Touch end function C.IsMove(ag)local ah=ag.UserInputType return ah
==Enum.UserInputType.MouseMovement or ah==Enum.UserInputType.Touch end function
C.TrackSignals()local ag={}local function Track(ah,ai)local aj=C.AddSignal(ah,ai
)table.insert(ag,aj)return aj end local function DisconnectAll()for ah=#ag,1,-1
do local ai=ag[ah]ag[ah]=nil pcall(function()ai:Disconnect()end)end end return
Track,DisconnectAll end C.ScrollLocks={}function C.LockScroll(ag)if typeof(ag)~=
'Instance'or not ag:IsA'ScrollingFrame'then return function()end end local ah=C.
ScrollLocks[ag]if not ah then ah={Count=0,Prior=ag.ScrollingEnabled}C.
ScrollLocks[ag]=ah end ah.Count=ah.Count+1 ag.ScrollingEnabled=false local ai=
false return function()if ai then return end ai=true ah.Count=ah.Count-1 if ah.
Count<=0 then C.ScrollLocks[ag]=nil ag.ScrollingEnabled=ah.Prior end end end C.
UIJobs={}function C.StartUIPump()if C.UIPump and C.UIPump.Connected then return
end C.UIPump=C.AddSignal(g.Heartbeat,function()if next(C.UIJobs)==nil then
return end local ag=C.UIJobs C.UIJobs={}for ah,ai in next,ag do pcall(ai)end end
)end function C.Defer(ag,ah)C.UIJobs[ag]=ah end function C.ElementBody(ag,ah,ai)
local aj=ag.Header.Visible or ag.DescLabel.Visible ai=ai or(aj and 6 or 0)ag.
LabelHolder.Size=UDim2.new(1,-20,0,0)if not aj then local ak=ag.LabelHolder:
FindFirstChildOfClass'UIPadding'if ak then local al=UDim.new(0,math.max(H.M.Pad-
5,6))ak.PaddingTop=al ak.PaddingBottom=al end end local ak=D('Frame',{Name=
'Body',BackgroundTransparency=1,Size=UDim2.new(1,0,0,ah and(ah+ai)or 0),
AutomaticSize=ah and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,LayoutOrder
=5,Parent=ag.LabelHolder},{D('UIPadding',{PaddingTop=UDim.new(0,ai)})})local 
function SetHeight(al)ak.AutomaticSize=Enum.AutomaticSize.None ak.Size=UDim2.
new(1,0,0,al+ai)end return ak,SetHeight end function C.Decimals(ag)ag=tonumber(
ag)if not ag or ag<=0 then return 0 end local ah=string.format('%.6f',ag)ah=
string.gsub(ah,'0+$','')local ai=string.find(ah,'.',1,true)return ai and(#ah-ai)
or 0 end function C.RoundTo(ag,ah)local ai=10^(ah or 0)return math.floor(ag*ai+
0.5)/ai end function C.FormatNumber(ag,ah)ah=ah or 0 if ah<=0 then return
tostring(math.floor(ag+0.5))end return string.format('%.'..ah..'f',ag)end
function C.ResolveImage(ag)if type(ag)=='number'then return'rbxassetid://'..
tostring(ag),false end if type(ag)~='string'or ag==''then return'',false end if
tonumber(ag)then return'rbxassetid://'..ag,false end local ah=n:GetIcon(ag)if ah
then return ah,true end return ag,false end C.SeverityNames={info='Info',warning
='Warning',warn='Warning',error='Error',success='Success'}C.SeverityIcons={Info=
'info',Warning='alert-triangle',Error='x-circle',Success='check-circle'}function
C.Severity(ag,ah)return C.SeverityNames[string.lower(tostring(ag or''))]or ah
end C.Motion={Fast=TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection
.Out),Color=TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
Move=TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),Pop=
TweenInfo.new(0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out)}function C.
Tween(ag,ah,ai)if typeof(ah)~='TweenInfo'then ah=C.Motion[ah]or C.Motion.Color
end local aj=b:Create(ag,ah,ai)aj:Play()return aj end function C.LayoutScale()
local ag=n.Windows local ah=ag and ag[#ag]local ai=(ah and ah.RootScale and ah.
RootScale.Scale)or 1 return ai>0 and ai or 1 end function C.CollapseOut(ag,ah)
local ai=ag.AbsoluteSize.Y/C.LayoutScale()ag.ClipsDescendants=true ag.
AutomaticSize=Enum.AutomaticSize.None ag.Size=UDim2.new(ag.Size.X.Scale,ag.Size.
X.Offset,0,ai)for aj,ak in ipairs(ag:GetDescendants())do if ak:IsA'TextLabel'or
ak:IsA'TextButton'or ak:IsA'TextBox'then C.Tween(ak,'Fast',{TextTransparency=1})
elseif ak:IsA'ImageLabel'or ak:IsA'ImageButton'then C.Tween(ak,'Fast',{
ImageTransparency=1})elseif ak:IsA'UIStroke'then C.Tween(ak,'Fast',{Transparency
=1})end end local aj=C.Tween(ag,'Move',{Size=UDim2.new(ag.Size.X.Scale,ag.Size.X
.Offset,0,0),BackgroundTransparency=1})aj.Completed:Connect(function()if ah then
ah()end end)end function C.PaintTween(ag,ah,ai)local aj={}for ak,al in next,C.
Painted[ag]or{}do aj[ak]=al end local ak={}for al,am in next,ah do aj[al]=am
local an=C.GetThemeProperty(am)if an~=nil then ak[al]=an end end C.Painted[ag]=
aj if next(ak)~=nil then C.Tween(ag,ai or'Color',ak)end end ae.Header=(function(
)local ag={}ag.__index=ag ag.__type='Header'function ag.New(ah,ai)ai=ai or{}
local aj,ak=H.M,{Type='Header'}local al,am,an=aj.Icon-2,D('Frame',{Name=
'TextButton',LayoutOrder=7,BackgroundTransparency=1,Size=UDim2.new(1,0,0,aj.
TitleHeight+10),Parent=ah.Container},{D('UIPadding',{PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,4)}),D('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.
VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0
,6)})}),nil if ai.Icon then an=D('ImageLabel',{Image=(C.ResolveImage(ai.Icon)),
Size=UDim2.fromOffset(al,al),BackgroundTransparency=1,LayoutOrder=1,Parent=am,
PaintTag={ImageColor3='SideBarHeaderFg'}})end local ao=D('TextLabel',{FontFace=
Font.new(n.FontFamily,Enum.FontWeight.Bold,Enum.FontStyle.Normal),Text='',
TextSize=aj.DescSize-1,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum
.TextTruncate.AtEnd,BackgroundTransparency=1,Size=UDim2.new(1,an and-(al+6)or 0,
1,0),LayoutOrder=2,Parent=am,PaintTag={TextColor3='SideBarHeaderFg'}})function
ak.SetTitle(ap,aq)aq=o.Text(aq)ao.Text=string.upper(aq==nil and''or tostring(aq)
)end function ak.SetVisible(ap,aq)am.Visible=aq and true or false end ak.Visible
=ak.SetVisible local ap=o.Attach(ak,'Title',ai.Title)if not o.IsTagged(ai.Title)
then ak:SetTitle(ai.Title)end function ak.Destroy(aq)ap()am:Destroy()end ak.
Frame=am ak.Instance=am return ak end return ag end)()ae.Spacer=(function()local
ag={}ag.__index=ag ag.__type='Spacer'function ag.New(ah,ai)ai=ai or{}local aj,ak
={Type='Spacer'},D('Frame',{Name='TextButton',LayoutOrder=7,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,tonumber(ai.Height)or 8),Parent=ah
.Container})function aj.SetHeight(al,am)ak.Size=UDim2.new(1,0,0,tonumber(am)or 8
)end function aj.SetVisible(al,am)ak.Visible=am and true or false end aj.Visible
=aj.SetVisible function aj.Destroy(al)ak:Destroy()end aj.Frame=ak aj.Instance=ak
return aj end return ag end)()ae.Alert=(function()local ag={}ag.__index=ag ag.
__type='Alert'function ag.New(ah,ai)ai=ai or{}local aj,ak,al=H.M,C.TrackSignals(
)local am,an,ao=ai.Icon~=nil,{Type='Alert',Severity=C.Severity(ai.Severity,
'Info')},table.clone(ai)ao.Icon=ai.Icon or C.SeverityIcons[an.Severity]local ap=
ac.Element(ai.Title,ai.Content or ai.Description or'',ah.Container,false,ao)an.
Elements=ap an.Frame=ap.Frame local aq=D('Frame',{Name='SeverityBar',
BorderSizePixel=0,Position=UDim2.fromOffset(4,6),Size=UDim2.new(0,3,1,-12),
Parent=ap.Frame},{D('UICorner',{CornerRadius=UDim.new(0,2)})})ap.LabelHolder.
Position=UDim2.fromOffset(14,0)ap.LabelHolder.Size=UDim2.new(1,ai.Dismissible
and-46 or-24,0,0)local function Paint(ar)local as,at='Severity'..an.Severity,ar
and C.PaintTween or C.Paint at(aq,{BackgroundColor3=as})for au,av in ipairs{ap.
IconImage,ap.DescIconImage}do if typeof(av)=='Instance'then C.Registry[av]=nil
at(av,{ImageColor3=as})end end end function an.SetSeverity(ar,as)an.Severity=C.
Severity(as,an.Severity)if not am then local at=C.ResolveImage(C.SeverityIcons[
an.Severity])for au,av in ipairs{ap.IconImage,ap.DescIconImage}do if typeof(av)
=='Instance'then av.Image=at end end end Paint(true)end function an.SetTitle(ar,
as)as=o.Text(as)ap:SetTitle(as==nil and''or tostring(as))Paint()end function an.
SetDesc(ar,as)as=o.Text(as)ap:SetDesc(as==nil and''or tostring(as))Paint()end an
.SetContent=an.SetDesc function an.SetVisible(ar,as)ap.Frame.Visible=as and true
or false end an.Visible=an.SetVisible function an.Destroy(ar)al()ap:Destroy()end
local ar=false function an.Dismiss(as)if ar then return end ar=true C.
CollapseOut(ap.Frame,function()an:Destroy()n:SafeCallback(ai.OnDismiss)end)end
if ai.Dismissible then local as=D('ImageButton',{Image=(C.ResolveImage'x'),
AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,aj.Pad),Size=UDim2.
fromOffset(aj.Icon,aj.Icon),BackgroundTransparency=1,Parent=ap.Frame,PaintTag={
ImageColor3='SubText'}})ak(as.MouseEnter,function()C.PaintTween(as,{ImageColor3=
'Text'},'Fast')end)ak(as.MouseLeave,function()C.PaintTween(as,{ImageColor3=
'SubText'},'Fast')end)ak(as.MouseButton1Click,function()an:Dismiss()end)end
Paint()return an end return ag end)()ae.Progress=(function()local ag={}ag.
__index=ag ag.__type='Progress'function ag.New(ah,ai)ai=ai or{}local aj=H.M C.
StartUIPump()local ak={Type='Progress',Value=tonumber(ai.Value or ai.Default)or
0,Max=tonumber(ai.Max)or 1,Severity=ai.Severity and C.Severity(ai.Severity,nil)
or nil,Format=ai.Format}if ak.Max<=0 then ak.Max=1 end local al=ac.Element(ai.
Title,ai.Description,ah.Container,false,ai)ak.Elements=al ak.Frame=al.Frame
local am=C.ElementBody(al,6)local an=D('Frame',{BorderSizePixel=0,Size=UDim2.
fromScale(1,1),Parent=am,PaintTag={BackgroundColor3='SliderRail'}},{D('UICorner'
,{CornerRadius=UDim.new(1,0)})})local ao,ap=D('Frame',{BorderSizePixel=0,Size=
UDim2.fromScale(0,1),Parent=an,PaintTag={BackgroundColor3='Accent'}},{D(
'UICorner',{CornerRadius=UDim.new(1,0)})}),D('TextLabel',{FontFace=Font.new(n.
FontFamily),Text='',TextSize=aj.DescSize,TextXAlignment=Enum.TextXAlignment.
Right,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1
,-10,0,aj.Pad),Size=UDim2.new(0,80,0,aj.TitleHeight),Parent=al.Frame,PaintTag={
TextColor3='SubText'}})al.TitleLabel.Size=UDim2.new(1,-90,0,aj.TitleHeight)local
aq,ar,as,at,au=false,nil,nil,nil,{}local function Render()if aq then return end
local av,aw=math.clamp(ak.Value/ak.Max,0,1),ar==nil if aw then ao.Size=UDim2.
fromScale(av,1)elseif ar~=av then C.Tween(ao,'Move',{Size=UDim2.fromScale(av,1)}
)end ar=av local ax=at if ax==nil then if type(ak.Format)=='function'then local
ay,az=pcall(ak.Format,ak.Value,ak.Max)ax=ay and tostring(az)or''else ax=
tostring(math.floor(av*100+0.5))..'%'end end ap.Text=ax local ay=ak.Severity and
('Severity'..ak.Severity)or'Accent'if aw then C.Paint(ao,{BackgroundColor3=ay})
elseif ay~=as then C.PaintTween(ao,{BackgroundColor3=ay})end as=ay end local 
function Queue()C.Defer(au,Render)end function ak.SetValue(av,aw,ax)ak.Value=
tonumber(aw)or 0 if tonumber(ax)and tonumber(ax)>0 then ak.Max=tonumber(ax)end
at=nil Queue()end function ak.SetText(av,aw)aw=o.Text(aw)at=aw~=nil and
tostring(aw)or nil Queue()end function ak.SetSeverity(av,aw)ak.Severity=aw and C
.Severity(aw,nil)or nil Queue()end function ak.SetTitle(av,aw)aw=o.Text(aw)al:
SetTitle(aw==nil and''or tostring(aw))end function ak.SetDesc(av,aw)aw=o.Text(aw
)al:SetDesc(aw==nil and''or tostring(aw))end function ak.SetVisible(av,aw)al.
Frame.Visible=aw and true or false end ak.Visible=ak.SetVisible function ak.
Destroy(av)aq=true C.UIJobs[au]=nil al:Destroy()end Render()return ak end return
ag end)()ae.Stats=(function()local ag={}ag.__index=ag ag.__type='Stats'function
ag.New(ah,ai)ai=ai or{}local aj=H.M C.StartUIPump()local ak,al,am,an=(tonumber(
ai.Columns)==2)and 2 or 1,aj.TitleHeight+8,{Type='Stats',Values={}},ac.Element(
ai.Title,ai.Description,ah.Container,false,ai)am.Elements=an am.Frame=an.Frame
local ao=C.ElementBody(an)D('UIGridLayout',{CellSize=ak==2 and UDim2.new(0.5,-6,
0,al)or UDim2.new(1,0,0,al),CellPadding=UDim2.fromOffset(12,2),SortOrder=Enum.
SortOrder.LayoutOrder,Parent=ao})local ap,aq,ar,as,at,au={},{},0,false,false,{}
local function BuildRow(av)local aw=aj.Icon-2 av.Inst=D('Frame',{
BackgroundTransparency=1,LayoutOrder=av.Order,Parent=ao})av.IconImage=D(
'ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=
UDim2.fromOffset(aw,aw),BackgroundTransparency=1,Visible=false,Parent=av.Inst,
PaintTag={ImageColor3='SubText'}})av.KeyLabel=D('TextLabel',{FontFace=Font.new(n
.FontFamily),TextSize=aj.DescSize,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency=1,Size=UDim2.new(0.6
,0,1,0),Parent=av.Inst,PaintTag={TextColor3='SubText'}})av.ValueLabel=D(
'TextLabel',{FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.
FontStyle.Normal),TextSize=aj.TitleSize,TextXAlignment=Enum.TextXAlignment.Right
,TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency=1,AnchorPoint=
Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0.4,-4,1,0),Parent=
av.Inst,PaintTag={TextColor3='Text'}})end local function PaintRow(av)local aw=av
.Icon~=nil and av.Icon~=''av.IconImage.Visible=aw if aw then av.IconImage.Image=
(C.ResolveImage(av.Icon))end local ax=aw and(aj.Icon+4)or 0 av.KeyLabel.Position
=UDim2.fromOffset(ax,0)av.KeyLabel.Size=UDim2.new(0.6,-ax,1,0)av.KeyLabel.Text=
av.Key local ay=av.ValueLabel.Text~=av.Value av.ValueLabel.Text=av.Value if ay
and at and not av.Fresh then av.ValueLabel.TextColor3=C.GetThemeProperty'Accent'
C.PaintTween(av.ValueLabel,{TextColor3='Text'},TweenInfo.new(0.6,Enum.
EasingStyle.Quad,Enum.EasingDirection.Out))end end local function FadeRow(av,aw)
local ax=aw and 0 or 1 C.Tween(av.KeyLabel,'Color',{TextTransparency=ax})C.
Tween(av.ValueLabel,'Color',{TextTransparency=ax})return C.Tween(av.IconImage,
'Color',{ImageTransparency=ax})end local function Render()if as then return end
for av in next,aq do aq[av]=nil if av.Removed then local aw=av.Inst av.Inst=nil
if aw then if at then FadeRow(av,false).Completed:Connect(function()aw:Destroy()
end)else aw:Destroy()end end else av.Fresh=false if not av.Inst then BuildRow(av
)av.Fresh=true if at then av.KeyLabel.TextTransparency=1 av.ValueLabel.
TextTransparency=1 av.IconImage.ImageTransparency=1 FadeRow(av,true)end end
PaintRow(av)end end end local function Mark(av)aq[av]=true C.Defer(au,Render)end
local function Plain(av)av=o.Text(av)return av==nil and''or tostring(av)end
function am.SetStat(av,aw,ax,ay)aw=Plain(aw)local az=ap[aw]if not az then ar=ar+
1 az={Key=aw,Order=ar}ap[aw]=az end az.Value=Plain(ax)if ay~=nil then az.Icon=ay
end am.Values[aw]=az.Value Mark(az)end function am.SetStats(av,aw)for ax,ay in
ipairs(aw or{})do if type(ay)=='table'then local az=ay.Key if az==nil then az=ay
[1]end local aA=ay.Value if aA==nil then aA=ay[2]end if az~=nil then am:SetStat(
az,aA,ay.Icon or ay[3])end end end end function am.GetStat(av,aw)return am.
Values[Plain(aw)]end function am.RemoveStat(av,aw)aw=Plain(aw)local ax=ap[aw]if
ax then ap[aw]=nil am.Values[aw]=nil ax.Removed=true Mark(ax)end end function am
.Clear(av)for aw in next,ap do am:RemoveStat(aw)end end function am.SetTitle(av,
aw)an:SetTitle(Plain(aw))end function am.SetDesc(av,aw)an:SetDesc(Plain(aw))end
function am.SetVisible(av,aw)an.Frame.Visible=aw and true or false end am.
Visible=am.SetVisible function am.Destroy(av)as=true C.UIJobs[au]=nil an:
Destroy()end am:SetStats(ai.Stats)Render()at=true return am end return ag end)()
ae.ButtonRow=(function()local ag={}ag.__index=ag ag.__type='ButtonRow'local ah,
ai={primary='Primary',secondary='Secondary',destructive='Destructive',danger=
'Destructive'},{Primary={Bg='ButtonPrimaryBg',Fg='ButtonPrimaryFg'},Secondary={
Bg='ButtonSecondaryBg',Fg='ButtonSecondaryFg'},Destructive={Bg='SeverityError',
Fg='ButtonPrimaryFg'}}function ag.New(aj,ak)ak=ak or{}local al,am,an=H.M,C.
TrackSignals()local ao,ap={Type='ButtonRow',Buttons={}},ac.Element(ak.Title or''
,ak.Description,aj.Container,false,ak)ao.Elements=ap ao.Frame=ap.Frame local aq=
C.ElementBody(ap,al.Control)D('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=aq}
)local ar=ak.Buttons or{}local as=math.max(#ar,1)local at=UDim2.new(1/as,-(6*(as
-1))/as,1,0)local function BuildButton(au,av)local aw,ax={Spec=av},D(
'TextButton',{Text='',AutoButtonColor=false,BackgroundTransparency=0,Size=at,
LayoutOrder=au,Parent=aq},{D('UICorner',{CornerRadius=UDim.new(0,4)})})local ay,
az=D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=ax,PaintTag=
{Color='InputBorder'}}),D('Frame',{BackgroundTransparency=1,ClipsDescendants=
true,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=
UDim2.new(1,-8,1,0),Parent=ax},{D('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,
VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,6),SortOrder=
Enum.SortOrder.LayoutOrder})})local aA,aB=D('ImageLabel',{Size=UDim2.fromOffset(
al.Icon-2,al.Icon-2),BackgroundTransparency=1,Visible=false,LayoutOrder=1,Parent
=az}),D('TextLabel',{FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.
FontStyle.Normal),Text='',TextSize=al.ControlText-1,AutomaticSize=Enum.
AutomaticSize.X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,LayoutOrder=2,
Parent=az})local function Rest()return aw.Spec.Disabled and 0.6 or 0 end
function aw.Apply(aC)local aD=aw.Spec local aE=ah[string.lower(tostring(aD.
Variant or''))]or(au==1 and'Primary'or'Secondary')local aF,aG=ai[aE],aC and C.
PaintTween or C.Paint aG(ax,{BackgroundColor3=aF.Bg})aG(aB,{TextColor3=aF.Fg})
aG(aA,{ImageColor3=aF.Fg})ay.Enabled=aE=='Secondary'local aH=o.Text(aD.Title)aB.
Text=aH==nil and''or tostring(aH)local aI=aD.Icon and C.ResolveImage(aD.Icon)or
''aA.Image=aI aA.Visible=aI~=''local aJ={[ax]={BackgroundTransparency=Rest()},[
aB]={TextTransparency=aD.Disabled and 0.5 or 0},[aA]={ImageTransparency=aD.
Disabled and 0.5 or 0}}for aK,aL in next,aJ do if aC then C.Tween(aK,'Color',aL)
else for aM,aN in next,aL do aK[aM]=aN end end end end local aC=false am(ax.
MouseEnter,function()aC=true if not aw.Spec.Disabled then C.Tween(ax,'Fast',{
BackgroundTransparency=0.15})end end)am(ax.MouseLeave,function()aC=false C.
Tween(ax,'Fast',{BackgroundTransparency=Rest()})end)am(ax.MouseButton1Down,
function()if not aw.Spec.Disabled then C.Tween(ax,'Fast',{BackgroundTransparency
=0.3})end end)am(ax.MouseButton1Up,function()if not aw.Spec.Disabled then C.
Tween(ax,'Fast',{BackgroundTransparency=aC and 0.15 or Rest()})end end)am(ax.
MouseButton1Click,function()if not aw.Spec.Disabled then n:SafeCallback(aw.Spec.
Callback)end end)aw.Instance=ax aw.Apply()return aw end for au,av in ipairs(ar)
do if type(av)=='table'then ao.Buttons[au]=BuildButton(au,table.clone(av))end
end function ao.SetButton(au,av,aw)local ax=ao.Buttons[av]if not ax or type(aw)
~='table'then return end for ay,az in next,aw do ax.Spec[ay]=az end ax.Apply(
true)end function ao.GetButton(au,av)local aw=ao.Buttons[av]return aw and aw.
Instance or nil end function ao.SetTitle(au,av)av=o.Text(av)ap:SetTitle(av==nil
and''or tostring(av))end function ao.SetDesc(au,av)av=o.Text(av)ap:SetDesc(av==
nil and''or tostring(av))end function ao.SetVisible(au,av)ap.Frame.Visible=av
and true or false end ao.Visible=ao.SetVisible function ao.Destroy(au)an()ap:
Destroy()end return ao end return ag end)()ae.Image=(function()local ag={}ag.
__index=ag ag.__type='Image'local ah={fit=Enum.ScaleType.Fit,crop=Enum.ScaleType
.Crop,stretch=Enum.ScaleType.Stretch}function ag.New(ai,aj)aj=aj or{}local ak,al
=H.M,table.clone(aj)if al.Icon==aj.Image then al.Icon=nil end local am,an,ao={
Type='Image'},tonumber(aj.Height)or(H.Compact and 120 or 150),ac.Element(aj.
Title or'',aj.Description,ai.Container,false,al)am.Elements=ao am.Frame=ao.Frame
local ap=C.ElementBody(ao)D('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder
,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,4),
Parent=ap})local aq=D('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,an)
,LayoutOrder=1,Parent=ap})local ar,as=D('ImageLabel',{AnchorPoint=Vector2.new(
0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,ScaleType=ah[string.lower(tostring(aj.ScaleType or'fit'
))]or Enum.ScaleType.Fit,Parent=aq},{D('UICorner',{CornerRadius=UDim.new(0,4)})}
),nil local function SetRatio(at)at=tonumber(at)if at and at>0 then if not as
then as=D('UIAspectRatioConstraint',{AspectType=Enum.AspectType.FitWithinMaxSize
,DominantAxis=Enum.DominantAxis.Width,Parent=ar})end as.AspectRatio=at elseif as
then as:Destroy()as=nil end end SetRatio(aj.AspectRatio)local at=D('TextLabel',{
FontFace=Font.new(n.FontFamily),Text='',TextSize=ak.DescSize,TextWrapped=true,
TextXAlignment=Enum.TextXAlignment.Center,AutomaticSize=Enum.AutomaticSize.Y,
Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,LayoutOrder=2,Visible=false,
Parent=ap,PaintTag={TextColor3='SubText'}})function am.SetImage(au,av)local aw,
ax=C.ResolveImage(av)if ar.Image~=aw then ar.ImageTransparency=1 C.Tween(ar,
TweenInfo.new(0.3,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
ImageTransparency=0})end ar.Image=aw if ax then C.Paint(ar,{ImageColor3='Text'})
else C.Painted[ar]=nil ar.ImageColor3=Color3.new(1,1,1)end end function am.
SetCaption(au,av)av=o.Text(av)av=av==nil and''or tostring(av)at.Text=av at.
Visible=av~=''end function am.SetHeight(au,av)aq.Size=UDim2.new(1,0,0,tonumber(
av)or an)end function am.SetAspectRatio(au,av)SetRatio(av)end function am.
SetTitle(au,av)av=o.Text(av)ao:SetTitle(av==nil and''or tostring(av))end
function am.SetDesc(au,av)av=o.Text(av)ao:SetDesc(av==nil and''or tostring(av))
end function am.SetVisible(au,av)ao.Frame.Visible=av and true or false end am.
Visible=am.SetVisible function am.Destroy(au)ao:Destroy()end am:SetImage(aj.
Image)am:SetCaption(aj.Caption)return am end return ag end)()ae.Log=(function()
local ag={}ag.__index=ag ag.__type='Log'local ah,ai,aj=Font.new
'rbxasset://fonts/families/RobotoMono.json',50,5 function ag.New(ak,al)al=al or{
}C.StartUIPump()local am,an,ao,ap={Type='Log',Lines={},MaxLines=math.max(
tonumber(al.MaxLines)or 200,1),Timestamps=al.Timestamps~=false},tonumber(al.
Height)or(H.Compact and 110 or 140),H.Compact and 11 or 12,ac.Element(al.Title,
al.Description,ak.Container,false,al)am.Elements=ap am.Frame=ap.Frame local aq=C
.ElementBody(ap,an)local ar,as,at,au,av,aw,ax,ay=D('ScrollingFrame',{Size=UDim2.
fromScale(1,1),BackgroundTransparency=0,BorderSizePixel=0,CanvasSize=UDim2.new(0
,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.
ScrollingDirection.Y,ScrollBarThickness=4,ScrollBarImageTransparency=0.6,Parent=
aq,PaintTag={BackgroundColor3='InputBg',ScrollBarImageColor3='SubText'}},{D(
'UICorner',{CornerRadius=UDim.new(0,4)}),D('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,PaintTag={Color='InputBorder'}}),D('UIPadding',{
PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,8),PaddingTop=UDim.new(0,4),
PaddingBottom=UDim.new(0,4)}),D('UIListLayout',{SortOrder=Enum.SortOrder.
LayoutOrder,Padding=UDim.new(0,1)})}),{},{},0,false,false,{},{}local function 
AtBottom()local az=ar.AbsoluteCanvasSize.Y-ar.AbsoluteWindowSize.Y return az<=0
or ar.CanvasPosition.Y>=az-4 end local function ScrollToBottom()if av then
return end local az=ar.AbsoluteCanvasSize.Y-ar.AbsoluteWindowSize.Y if az>0 then
C.Tween(ar,'Fast',{CanvasPosition=Vector2.new(0,az)})end end local function 
Flush()if av then return end if aw then aw=false for az,aA in ipairs(at)do aA:
Destroy()end at={}end if#as==0 then return end local az=AtBottom()if#as>am.
MaxLines then local aA={}for aB=#as-am.MaxLines+1,#as do aA[#aA+1]=as[aB]end as=
aA end local aA=math.min(#as,ai)local aB=aA<=aj for aC=1,aA do local aD=as[aC]au
=au+1 local aE=D('TextLabel',{FontFace=ah,Text=aD.Text,TextSize=ao,TextWrapped=
true,RichText=false,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.
TextYAlignment.Top,AutomaticSize=Enum.AutomaticSize.Y,Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,LayoutOrder=au,TextTransparency=aB and 1 or 0,Parent=ar
,PaintTag={TextColor3=aD.Color}})if aB then C.Tween(aE,'Color',{TextTransparency
=0})end at[#at+1]=aE end local aC={}for aD=aA+1,#as do aC[#aC+1]=as[aD]end as=aC
if#at>am.MaxLines then local aD=#at-am.MaxLines for aE=1,aD do at[aE]:Destroy()
end local aE={}for aF=aD+1,#at do aE[#aE+1]=at[aF]end at=aE end if az then C.
Defer(ay,ScrollToBottom)end if#as>0 then C.Defer(ax,Flush)end end function am.
AddLine(az,aA,aB)if av then return end aA=o.Text(aA)aA=aA==nil and''or tostring(
aA)if am.Timestamps then aA='['..os.date'%H:%M:%S'..'] '..aA end local aC,aD=
'Text',string.lower(tostring(aB or''))if aD=='debug'or aD=='muted'then aC=
'SubText'else local aE=C.Severity(aB,nil)if aE then aC='Severity'..aE end end as
[#as+1]={Text=aA,Color=aC}table.insert(am.Lines,aA)if#am.Lines>am.MaxLines then
table.remove(am.Lines,1)end C.Defer(ax,Flush)end am.Add=am.AddLine function am.
Clear(az)as={}am.Lines={}aw=true C.Defer(ax,Flush)end function am.GetText(az)
return table.concat(am.Lines,'\n')end function am.SetTitle(az,aA)aA=o.Text(aA)ap
:SetTitle(aA==nil and''or tostring(aA))end function am.SetDesc(az,aA)aA=o.Text(
aA)ap:SetDesc(aA==nil and''or tostring(aA))end function am.SetVisible(az,aA)ap.
Frame.Visible=aA and true or false end am.Visible=am.SetVisible function am.
Destroy(az)av=true C.UIJobs[ax]=nil C.UIJobs[ay]=nil ap:Destroy()end return am
end return ag end)()ae.Radio=(function()local ag={}ag.__index=ag ag.__type=
'Radio'local function NormalizeItems(ah)local ai={}for aj,ak in ipairs(type(ah)
=='table'and ah or{})do if type(ak)=='table'and not o.IsTagged(ak)then local al=
ak.Value if al==nil then al=ak.Label end if al~=nil then table.insert(ai,{Label=
ak.Label~=nil and ak.Label or tostring(al),Value=al})end elseif o.IsTagged(ak)
then table.insert(ai,{Label=ak,Value=ak.Key})elseif ak~=nil then table.insert(ai
,{Label=ak,Value=ak})end end return ai end function ag.New(ah,ai,aj)aj=aj or{}
assert(aj.Title,'Radio - Missing Title')local ak,al,am=H.M,C.TrackSignals()local
an=string.lower(tostring(aj.Style or'Segmented'))~='list'local ao,ap={Type=
'Dropdown',Kind='Radio',Style=an and'Segmented'or'List',Multi=false,Items=
NormalizeItems(aj.Values or aj.Options),Values={},Value=nil,AllowNone=aj.
AllowNone==true,Callback=aj.Callback or function()end},ac.Element(aj.Title,aj.
Description,ah.Container,false,aj)ao.Elements=ap ao.Frame=ap.Frame local aq,ar,
as=C.ElementBody(ap,an and ak.Control or nil),nil,nil if an then local at=D(
'Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,Parent=aq,PaintTag={
BackgroundColor3='InputBg'}},{D('UICorner',{CornerRadius=UDim.new(0,4)}),D(
'UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,PaintTag={Color=
'InputBorder'}}),D('UIPadding',{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(
0,2),PaddingLeft=UDim.new(0,2),PaddingRight=UDim.new(0,2)})})as=D('Frame',{Name=
'Selection',Visible=false,ZIndex=1,Parent=at,PaintTag={BackgroundColor3=
'ButtonPrimaryBg'}},{D('UICorner',{CornerRadius=UDim.new(0,3)})})ar=D('Frame',{
Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2,Parent=at},{D(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2
),SortOrder=Enum.SortOrder.LayoutOrder})})else ar=D('Frame',{Size=UDim2.new(1,0,
0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=aq},{D(
'UIListLayout',{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder})})
end local at,au,av={},nil,false local function IndexOf(aw)for ax,ay in ipairs(ao
.Items)do if ay.Value==aw then return ax end end for ax,ay in ipairs(ao.Items)do
if tostring(ay.Value)==tostring(aw)then return ax end end return nil end local 
function SlotOf(aw)local ax=math.max(#ao.Items,1)local ay,az=UDim2.new((aw-1)/ax
,2*(aw-1)/ax,0,0),UDim2.new(1/ax,-(2*(ax-1))/ax,1,0)return ay,az end local 
function MovePill(aw)if not as then return end if not au then as.Visible=false
return end local ax,ay=SlotOf(au)if aw and as.Visible then C.Tween(as,'Move',{
Position=ax,Size=ay})else as.Position=ax as.Size=ay end as.Visible=true end
local function PaintButton(aw,ax)local ay=at[aw]if not ay then return end local
az,aA=au==aw,ax and C.PaintTween or C.Paint if an then ay.Button.
BackgroundTransparency=1 aA(ay.Label,{TextColor3=az and'ButtonPrimaryFg'or'Text'
})else aA(ay.Ring,{Color=az and'Accent'or'InputBorder'})local aB=UDim2.
fromOffset(ay.DotSize,ay.DotSize)if az and not ay.Dot.Visible then ay.Dot.
Visible=true if ax then ay.Dot.Size=UDim2.fromOffset(0,0)C.Tween(ay.Dot,'Pop',{
Size=aB})else ay.Dot.Size=aB end elseif not az and ay.Dot.Visible then if ax
then local aC=C.Tween(ay.Dot,'Fast',{Size=UDim2.fromOffset(0,0)})aC.Completed:
Connect(function(aD)if aD==Enum.PlaybackState.Completed and au~=aw then ay.Dot.
Visible=false end end)else ay.Dot.Visible=false end end end end local function 
Build()for aw,ax in ipairs(at)do ax.Button:Destroy()end at={}ao.Values={}local
aw=math.max(#ao.Items,1)for ax,ay in ipairs(ao.Items)do ao.Values[ax]=ay.Value
local az=o.Text(ay.Label)az=az==nil and''or tostring(az)local aA={}if an then aA
.Button=D('TextButton',{Text='',AutoButtonColor=false,BackgroundTransparency=1,
Size=UDim2.new(1/aw,-(2*(aw-1))/aw,1,0),LayoutOrder=ax,Parent=ar,PaintTag={
BackgroundColor3='ListHover'}},{D('UICorner',{CornerRadius=UDim.new(0,3)})})aA.
Label=D('TextLabel',{FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.
FontStyle.Normal),Text=az,TextSize=ak.ControlText-1,TextTruncate=Enum.
TextTruncate.AtEnd,BackgroundTransparency=1,Position=UDim2.fromOffset(4,0),Size=
UDim2.new(1,-8,1,0),Parent=aA.Button})al(aA.Button.MouseEnter,function()if au~=
ax then C.Tween(aA.Button,'Fast',{BackgroundTransparency=0})end end)al(aA.Button
.MouseLeave,function()C.Tween(aA.Button,'Fast',{BackgroundTransparency=1})end)
else local aB=ak.Icon aA.Button=D('TextButton',{Text='',AutoButtonColor=false,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,ak.ListRow-6),LayoutOrder=ax,
Parent=ar})local aC=D('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.
new(0,0,0.5,0),Size=UDim2.fromOffset(aB,aB),BackgroundTransparency=0,Parent=aA.
Button,PaintTag={BackgroundColor3='InputBg'}},{D('UICorner',{CornerRadius=UDim.
new(1,0)})})aA.Ring=D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
Parent=aC,PaintTag={Color='InputBorder'}})aA.DotSize=aB-8 aA.Dot=D('Frame',{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromOffset(aB-8,aB-8),Visible=false,Parent=aC,PaintTag={BackgroundColor3=
'Accent'}},{D('UICorner',{CornerRadius=UDim.new(1,0)})})aA.Label=D('TextLabel',{
FontFace=Font.new(n.FontFamily),Text=az,TextSize=ak.ListText,TextXAlignment=Enum
.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency
=1,Position=UDim2.fromOffset(aB+8,0),Size=UDim2.new(1,-(aB+8),1,0),Parent=aA.
Button,PaintTag={TextColor3='Text'}})end local aB=ay.Value al(aA.Button.
MouseButton1Click,function()ao:SetValue(aB)end)at[ax]=aA PaintButton(ax)end
MovePill(false)end local function Fire()n:SafeCallback(ao.Callback,ao.Value)n:
SafeCallback(ao.Changed,ao.Value)end function ao.SetValue(aw,ax)local ay=(ax~=
nil)and IndexOf(ax)or nil if ay then au=ay ao.Value=ao.Items[ay].Value elseif ax
==nil and ao.AllowNone then au=nil ao.Value=nil else return end for az in
ipairs(at)do PaintButton(az,av)end MovePill(av)Fire()end function ao.SetValues(
aw,ax)local ay=ao.Value ao.Items=NormalizeItems(ax)local az=(ay~=nil)and
IndexOf(ay)or nil au=az ao.Value=az and ao.Items[az].Value or nil Build()if ao.
Value==nil and not ao.AllowNone and ao.Items[1]then ao:SetValue(ao.Items[1].
Value)elseif ao.Value~=ay then Fire()end end function ao.OnChanged(aw,ax)ao.
Changed=ax ax(ao.Value)end function ao.SetTitle(aw,ax)ax=o.Text(ax)ap:SetTitle(
ax==nil and''or tostring(ax))end function ao.SetDesc(aw,ax)ax=o.Text(ax)ap:
SetDesc(ax==nil and''or tostring(ax))end function ao.SetVisible(aw,ax)ap.Frame.
Visible=ax and true or false end ao.Visible=ao.SetVisible function ao.Destroy(aw
)am()ap:Destroy()n.Options[ai]=nil end Build()local aw=aj.Default if type(aw)==
'table'and not o.IsTagged(aw)then aw=aw[1]end local ax=(aw~=nil)and IndexOf(aw)
or nil if not ax and type(aw)=='number'and ao.Items[aw]then ax=aw end if not ax
and not ao.AllowNone and ao.Items[1]then ax=1 end if ax then ao:SetValue(ao.
Items[ax].Value)elseif ao.AllowNone then ao:SetValue(nil)end av=true n.Options[
ai]=ao return ao end return ag end)()ae.Stepper=(function()local ag={}ag.__index
=ag ag.__type='Stepper'function ag.New(ah,ai,aj)aj=aj or{}assert(aj.Title,
'Stepper - Missing Title')local ak,al,am=H.M,C.TrackSignals()local an=tonumber(
aj.Step)or 1 if an<=0 then an=1 end local ao=o.Text(aj.Suffix)local ap={Type=
'Slider',Kind='Stepper',Min=tonumber(aj.Min)or-math.huge,Max=tonumber(aj.Max)or
math.huge,Step=an,Rounding=tonumber(aj.Rounding)or C.Decimals(an),Suffix=ao==nil
and''or tostring(ao),Value=0,Callback=aj.Callback or function()end}if ap.Min>ap.
Max then ap.Min,ap.Max=ap.Max,ap.Min end local aq=ac.Element(aj.Title,aj.
Description,ah.Container,false,aj)ap.Elements=aq ap.Frame=aq.Frame local ar,as=
ak.Control,tonumber(aj.Width)or 56 local at=ar*2+as aq.LabelHolder.Size=UDim2.
new(1,-(at+28),0,0)local au=D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.
Border,PaintTag={Color='InputBorder'}})local av=D('Frame',{AnchorPoint=Vector2.
new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(at,ar),
BackgroundTransparency=0,Parent=aq.Frame,PaintTag={BackgroundColor3='InputBg'}},
{D('UICorner',{CornerRadius=UDim.new(0,4)}),au,D('UIListLayout',{FillDirection=
Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,
SortOrder=Enum.SortOrder.LayoutOrder})})local function MakeButton(aw,ax)local ay
,az=D('TextButton',{Text='',AutoButtonColor=false,BackgroundTransparency=1,Size=
UDim2.fromOffset(ar,ar),LayoutOrder=ax,Parent=av,PaintTag={BackgroundColor3=
'ListHover'}},{D('UICorner',{CornerRadius=UDim.new(0,4)}),D('ImageLabel',{Image=
(C.ResolveImage(aw)),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),Size=UDim2.fromOffset(ak.Icon-2,ak.Icon-2),BackgroundTransparency=1,
PaintTag={ImageColor3='Text'}})}),false al(ay.MouseEnter,function()az=true C.
Tween(ay,'Fast',{BackgroundTransparency=0})end)al(ay.MouseLeave,function()az=
false C.Tween(ay,'Fast',{BackgroundTransparency=1})end)al(ay.MouseButton1Down,
function()C.Tween(ay,'Fast',{BackgroundTransparency=0.5})end)al(ay.
MouseButton1Up,function()C.Tween(ay,'Fast',{BackgroundTransparency=az and 0 or 1
})end)return ay end local aw,ax,ay=MakeButton('minus',1),D('TextBox',{FontFace=
Font.new(n.FontFamily),Text='',TextSize=ak.ControlText-1,ClearTextOnFocus=false,
TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,
BackgroundTransparency=1,Size=UDim2.fromOffset(as,ar),LayoutOrder=2,Parent=av,
PaintTag={TextColor3='Text',PlaceholderColor3='SubText'}}),MakeButton('plus',3)
local function Show()if not ax:IsFocused()then ax.Text=C.FormatNumber(ap.Value,
ap.Rounding)..ap.Suffix end end function ap.SetValue(az,aA)local aB=tonumber(aA)
if aB==nil or aB~=aB then Show()return end aB=math.clamp(aB,ap.Min,ap.Max)aB=
math.clamp(C.RoundTo(aB,ap.Rounding),ap.Min,ap.Max)ap.Value=aB Show()n:
SafeCallback(ap.Callback,ap.Value)n:SafeCallback(ap.Changed,ap.Value)end
function ap.Increment(az,aA)ap:SetValue(ap.Value+ap.Step*(tonumber(aA)or 1))end
function ap.OnChanged(az,aA)ap.Changed=aA aA(ap.Value)end local az=0 local 
function StartHold(aA)az=az+1 local aB=az ap:Increment(aA)task.delay(0.4,
function()while az==aB do local aC=ap.Value ap:Increment(aA)if ap.Value==aC then
break end task.wait(0.06)end end)end local function StopHold()az=az+1 end al(aw.
InputBegan,function(aA)if C.IsPress(aA)then StartHold(-1)end end)al(ay.
InputBegan,function(aA)if C.IsPress(aA)then StartHold(1)end end)al(h.InputEnded,
function(aA)if C.IsPress(aA)then StopHold()end end)al(ax.Focused,function()C.
PaintTween(au,{Color='FocusBorder'},'Fast')ax.Text=C.FormatNumber(ap.Value,ap.
Rounding)end)al(ax.FocusLost,function()C.PaintTween(au,{Color='InputBorder'},
'Fast')local aA=string.gsub(ax.Text,',','.')aA=string.gsub(aA,'[^%d%.%-eE+]','')
local aB=tonumber(aA)if aB then ap:SetValue(aB)else Show()end end)function ap.
SetTitle(aA,aB)aB=o.Text(aB)aq:SetTitle(aB==nil and''or tostring(aB))end
function ap.SetDesc(aA,aB)aB=o.Text(aB)aq:SetDesc(aB==nil and''or tostring(aB))
end function ap.SetVisible(aA,aB)aq.Frame.Visible=aB and true or false end ap.
Visible=ap.SetVisible function ap.Destroy(aA)StopHold()am()aq:Destroy()n.Options
[ai]=nil end local aA=tonumber(aj.Default)if aA==nil then aA=(ap.Min>-math.huge)
and ap.Min or 0 end ap:SetValue(aA)n.Options[ai]=ap return ap end return ag end
)()ae.RangeSlider=(function()local ag={}ag.__index=ag ag.__type='RangeSlider'
function ag.New(ah,ai,aj)aj=aj or{}assert(aj.Title,'RangeSlider - Missing Title'
)assert(tonumber(aj.Min)and tonumber(aj.Max),'RangeSlider - Missing Min/Max')
local ak,al,am=H.M,C.TrackSignals()local an,ao=ah.ScrollFrame,o.Text(aj.Suffix)
local ap={Type='Priority',Kind='RangeSlider',Min=tonumber(aj.Min),Max=tonumber(
aj.Max),Step=tonumber(aj.Step),Suffix=ao==nil and''or tostring(ao),MinGap=math.
max(tonumber(aj.MinGap)or 0,0),Callback=aj.Callback or function()end}if ap.Min>
ap.Max then ap.Min,ap.Max=ap.Max,ap.Min end if ap.Step and ap.Step<=0 then ap.
Step=nil end ap.Rounding=tonumber(aj.Rounding)or(ap.Step and C.Decimals(ap.Step)
)or 0 ap.MinGap=math.min(ap.MinGap,ap.Max-ap.Min)ap.Value={Min=ap.Min,Max=ap.Max
}local aq=ac.Element(aj.Title,aj.Description,ah.Container,false,aj)ap.Elements=
aq ap.Frame=aq.Frame local ar=ak.Knob local as=C.ElementBody(aq,ar+4)local at=D(
'TextButton',{Text='',AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.
fromScale(1,1),Parent=as})local au=D('Frame',{AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,-ar,0,4),BorderSizePixel=0,
Parent=at,PaintTag={BackgroundColor3='SliderRail'}},{D('UICorner',{CornerRadius=
UDim.new(1,0)})})local av=D('Frame',{BorderSizePixel=0,Parent=au,PaintTag={
BackgroundColor3='Accent'}},{D('UICorner',{CornerRadius=UDim.new(1,0)})})local 
function MakeKnob()return D('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2
.fromOffset(ar,ar),Parent=au,PaintTag={BackgroundColor3='ToggleKnob'}},{D(
'UICorner',{CornerRadius=UDim.new(1,0)}),D('UIStroke',{Thickness=2,PaintTag={
Color='Accent'}})})end local aw,ax,ay=MakeKnob(),MakeKnob(),D('TextLabel',{
FontFace=Font.new(n.FontFamily),Text='',TextSize=ak.DescSize,TextXAlignment=Enum
.TextXAlignment.Right,BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,-10,0,ak.Pad),Size=UDim2.new(0,120,0,ak.TitleHeight),Parent
=aq.Frame,PaintTag={TextColor3='SubText'}})aq.TitleLabel.Size=UDim2.new(1,-130,0
,ak.TitleHeight)local function Ratio(az)local aA=ap.Max-ap.Min if aA<=0 then
return 0 end return(az-ap.Min)/aA end local function Clean(az)if ap.Step then az
=ap.Min+math.floor((az-ap.Min)/ap.Step+0.5)*ap.Step end return math.clamp(C.
RoundTo(math.clamp(az,ap.Min,ap.Max),ap.Rounding),ap.Min,ap.Max)end local az={}
local function Render(aA)for aB=#az,1,-1 do az[aB]:Cancel()az[aB]=nil end local
aB,aC=Ratio(ap.Value.Min),Ratio(ap.Value.Max)local aD={[aw]={Position=UDim2.new(
aB,0,0.5,0)},[ax]={Position=UDim2.new(aC,0,0.5,0)},[av]={Position=UDim2.
fromScale(aB,0),Size=UDim2.fromScale(aC-aB,1)}}for aE,aF in next,aD do if aA
then table.insert(az,C.Tween(aE,'Move',aF))else for aG,aH in next,aF do aE[aG]=
aH end end end ay.Text=C.FormatNumber(ap.Value.Min,ap.Rounding)..' \u{2013} '..C
.FormatNumber(ap.Value.Max,ap.Rounding)..ap.Suffix end local aA=false local 
function Commit(aB,aC,aD)ap.Value={Min=aB,Max=aC}Render(aD)n:SafeCallback(ap.
Callback,ap.Value)n:SafeCallback(ap.Changed,ap.Value)end function ap.SetValue(aB
,aC)local aD,aE=ap.Value.Min,ap.Value.Max if type(aC)=='table'then aD=tonumber(
aC.Min or aC[1])or aD aE=tonumber(aC.Max or aC[2])or aE end if aD>aE then aD,aE=
aE,aD end aD,aE=Clean(aD),Clean(aE)if aE-aD<ap.MinGap then aE=math.min(aD+ap.
MinGap,ap.Max)aD=math.max(aE-ap.MinGap,ap.Min)end Commit(aD,aE,aA)end function
ap.GetRange(aB)return ap.Value.Min,ap.Value.Max end function ap.OnChanged(aB,aC)
ap.Changed=aC aC(ap.Value)end local aB,aC local function ValueAt(aD)local aE=au.
AbsoluteSize.X if aE<=0 then return nil end local aF=math.clamp((aD-au.
AbsolutePosition.X)/aE,0,1)return ap.Min+(ap.Max-ap.Min)*aF end local function 
DragTo(aD,aE)local aF=ValueAt(aD)if aF==nil or aB==nil then return end aF=Clean(
aF)local aG,aH=ap.Value.Min,ap.Value.Max if aB=='Min'then aG=math.max(math.min(
aF,aH-ap.MinGap),ap.Min)else aH=math.min(math.max(aF,aG+ap.MinGap),ap.Max)end if
aG~=ap.Value.Min or aH~=ap.Value.Max then Commit(aG,aH,aE)end end local function 
KnobOf(aD)return aD=='Min'and aw or ax end local function GrowKnob(aD,aE)local
aF=aE and(ar+4)or ar C.Tween(KnobOf(aD),'Fast',{Size=UDim2.fromOffset(aF,aF)})
end local function EndDrag()if aB then GrowKnob(aB,false)end aB=nil if aC then
aC()aC=nil end end al(at.InputBegan,function(aD)if not C.IsPress(aD)then return
end local aE=ValueAt(aD.Position.X)if aE==nil then return end local aF,aG=math.
abs(aE-ap.Value.Min),math.abs(aE-ap.Value.Max)if aF<aG then aB='Min'elseif aG<aF
then aB='Max'else aB=(aE<ap.Value.Min)and'Min'or'Max'end if aC then aC()end aC=C
.LockScroll(an)GrowKnob(aB,true)DragTo(aD.Position.X,true)end)al(h.InputChanged,
function(aD)if aB and C.IsMove(aD)then DragTo(aD.Position.X)end end)al(h.
InputEnded,function(aD)if aB and C.IsPress(aD)then EndDrag()end end)function ap.
SetTitle(aD,aE)aE=o.Text(aE)aq:SetTitle(aE==nil and''or tostring(aE))end
function ap.SetDesc(aD,aE)aE=o.Text(aE)aq:SetDesc(aE==nil and''or tostring(aE))
end function ap.SetVisible(aD,aE)aq.Frame.Visible=aE and true or false end ap.
Visible=ap.SetVisible function ap.Destroy(aD)EndDrag()am()aq:Destroy()n.Options[
ai]=nil end ap:SetValue(aj.Default)aA=true n.Options[ai]=ap return ap end return
ag end)()ae.Sortable=(function()local ag={}ag.__index=ag ag.__type='Sortable'
local ah,ai=28,6 function ag.New(aj,ak,al)al=al or{}assert(al.Title,
'Sortable - Missing Title')local am,an,ao=H.M,C.TrackSignals()local ap,aq,ar,as,
at=aj.ScrollFrame,am.ListRow-2,4,{Type='Priority',Kind='Sortable',Values={},
Value={},Numbered=al.Numbered~=false,Callback=al.Callback or function()end},ac.
Element(al.Title,al.Description,aj.Container,false,al)as.Elements=at as.Frame=at
.Frame local au,av=C.ElementBody(at,0)local aw,ax,ay,az,aA=D('Frame',{
BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Parent=au}),{},nil,false,nil
local function SlotY(aB)return(aB-1)*(aq+ar)end local function ListHeight()local
aB=#as.Values return aB>0 and(aB*aq+(aB-1)*ar)or 0 end local function ListScale(
)local aB=ListHeight()local aC=aB>0 and(aw.AbsoluteSize.Y/aB)or 0 if aC>0 then
return aC end return C.LayoutScale()end local function SlotPosition(aB)return
UDim2.new(0.5,0,0,SlotY(aB)+aq/2)end local function Arrange(aB)for aC,aD in
ipairs(as.Values)do local aE=ax[aD]if aE and not(ay and ay.Name==aD)then local
aF=SlotPosition(aC)if aE.Slide then aE.Slide:Cancel()aE.Slide=nil end if aB and
aE.Placed then aE.Slide=C.Tween(aE.Frame,'Move',{Position=aF})else aE.Frame.
Position=aF end aE.Placed=true end end end local function Rebuild()local aB,aC=#
as.Values,{}for aD,aE in ipairs(as.Values)do aC[aE]=aB-aD+1 local aF=ax[aE]if aF
then aF.Number.Text=tostring(aD)..'.'end end as.Value=aC Arrange(az)end local 
function FitHeight()av(ListHeight())end local function BuildRow(aB)local aC,aD={
},as.Numbered and 22 or 0 aC.Frame=D('Frame',{AnchorPoint=Vector2.new(0.5,0.5),
Size=UDim2.new(1,0,0,aq),BackgroundTransparency=0,ZIndex=1,Parent=aw,PaintTag={
BackgroundColor3='InputBg'}},{D('UICorner',{CornerRadius=UDim.new(0,4)})})aC.
Lift=D('UIScale',{Parent=aC.Frame})if az then aC.Lift.Scale=0.92 C.Tween(aC.Lift
,'Pop',{Scale=1})end aC.Stroke=D('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,Parent=aC.Frame,PaintTag={Color='InputBorder'}})aC.Grip=
D('TextButton',{Text='',AutoButtonColor=false,BackgroundTransparency=1,Size=
UDim2.new(0,aq,1,0),Parent=aC.Frame})aC.GripIcon=D('ImageLabel',{Image=(C.
ResolveImage'grip-vertical'),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.
fromScale(0.5,0.5),Size=UDim2.fromOffset(am.Icon,am.Icon),BackgroundTransparency
=1,Parent=aC.Grip,PaintTag={ImageColor3='SubText'}})aC.Number=D('TextLabel',{
FontFace=Font.new(n.FontFamily),Text='',TextSize=am.ListText,TextXAlignment=Enum
.TextXAlignment.Left,BackgroundTransparency=1,Position=UDim2.fromOffset(aq,0),
Size=UDim2.new(0,aD,1,0),Visible=as.Numbered,Parent=aC.Frame,PaintTag={
TextColor3='SubText'}})aC.Label=D('TextLabel',{FontFace=Font.new(n.FontFamily),
Text=aB,TextSize=am.ListText,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency=1,Position=UDim2.
fromOffset(aq+aD,0),Size=UDim2.new(1,-(aq+aD+8),1,0),Parent=aC.Frame,PaintTag={
TextColor3='Text'}})an(aC.Grip.InputBegan,function(aE)if C.IsPress(aE)then aA(aB
,aE)end end)an(aC.Grip.MouseEnter,function()C.PaintTween(aC.GripIcon,{
ImageColor3='Text'},'Fast')end)an(aC.Grip.MouseLeave,function()C.PaintTween(aC.
GripIcon,{ImageColor3='SubText'},'Fast')end)ax[aB]=aC end local function 
Highlight(aB,aC)local aD=ax[aB]if not aD then return end C.PaintTween(aD.Stroke,
{Color=aC and'FocusBorder'or'InputBorder'},'Fast')C.PaintTween(aD.Frame,{
BackgroundColor3=aC and'ListActiveSelection'or'InputBg'},'Fast')end local 
function Settle(aB)local aC=ax[aB]if not aC then return end aC.Stroke.Color=C.
GetThemeProperty'Accent'C.PaintTween(aC.Stroke,{Color='InputBorder'},TweenInfo.
new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out))end local function 
IndexOf(aB)for aC,aD in ipairs(as.Values)do if aD==aB then return aC end end
return nil end local function MoveTo(aB,aC)local aD=IndexOf(aB)if not aD then
return false end aC=math.clamp(math.floor(tonumber(aC)or aD),1,#as.Values)if aC
==aD then return false end table.remove(as.Values,aD)table.insert(as.Values,aC,
aB)Rebuild()return true end local function SameOrder(aB,aC)if#aB~=#aC then
return false end for aD,aE in ipairs(aB)do if aC[aD]~=aE then return false end
end return true end local function Fire()local aB=table.clone(as.Values)n:
SafeCallback(as.Callback,aB)n:SafeCallback(as.Changed,aB)end local function 
DragUpdate()if not ay then return end local aB=ax[ay.Name]if not aB then return
end local aC=ap and(ap.CanvasPosition.Y-ay.CanvasY)or 0 local aD=((ay.PointerY-
ay.StartY)+aC)/ListScale()local aE=math.clamp(ay.StartTop+aD,0,SlotY(#as.Values)
)aB.Frame.Position=UDim2.new(0.5,0,0,aE+aq/2)MoveTo(ay.Name,math.floor((aE+aq/2)
/(aq+ar))+1)end aA=function(aB,aC)if ay then return end local aD,aE=ax[aB],
IndexOf(aB)if not aD or not aE then return end if aD.Slide then aD.Slide:Cancel(
)aD.Slide=nil end ay={Name=aB,StartY=aC.Position.Y,PointerY=aC.Position.Y,
StartTop=SlotY(aE),CanvasY=ap and ap.CanvasPosition.Y or 0,GuiY=aD.Frame.
AbsolutePosition.Y+aD.Frame.AbsoluteSize.Y/2,Before=table.clone(as.Values),
Release=C.LockScroll(ap)}aD.Frame.ZIndex=5 C.Tween(aD.Lift,'Fast',{Scale=1.03})
Highlight(aB,true)end local function CancelDrag()if not ay then return nil end
local aB=ay ay=nil aB.Release()Highlight(aB.Name,false)local aC,aD=ax[aB.Name],
IndexOf(aB.Name)if aC and aD then C.Tween(aC.Lift,'Fast',{Scale=1})if aC.Slide
then aC.Slide:Cancel()end aC.Slide=C.Tween(aC.Frame,'Move',{Position=
SlotPosition(aD)})aC.Slide.Completed:Connect(function(aE)if aE==Enum.
PlaybackState.Completed and not(ay and ay.Name==aB.Name)then aC.Frame.ZIndex=1
end end)end return aB end local function EndDrag()local aB=CancelDrag()if aB and
not SameOrder(aB.Before,as.Values)then Settle(aB.Name)Fire()end end an(h.
InputChanged,function(aB)if ay and C.IsMove(aB)then ay.PointerY=aB.Position.Y
DragUpdate()end end)an(h.InputEnded,function(aB)if ay and C.IsPress(aB)then
EndDrag()end end)an(g.Heartbeat,function()if not ay or not ap or not ap.Parent
then return end local aB,aC=ay.GuiY+(ay.PointerY-ay.StartY),ap.AbsolutePosition.
Y local aD,aE=aC+ap.AbsoluteSize.Y,0 if aB<aC+ah then aE=-ai elseif aB>aD-ah
then aE=ai end if aE==0 then return end local aF,aG=math.max(ap.
AbsoluteCanvasSize.Y-ap.AbsoluteWindowSize.Y,0),ap.CanvasPosition local aH=math.
clamp(aG.Y+aE,0,aF)if aH~=aG.Y then ap.CanvasPosition=Vector2.new(aG.X,aH)
DragUpdate()end end)local function ApplyValues(aB)local aC,aD={},{}for aE,aF in
ipairs(type(aB)=='table'and aB or{})do aF=tostring(o.Text(aF))if not aD[aF]then
aD[aF]=true table.insert(aC,aF)end end local aE,aF={},{}for aG,aH in ipairs(as.
Values)do if aD[aH]then table.insert(aE,aH)aF[aH]=true end end for aG,aH in
ipairs(aC)do if not aF[aH]then table.insert(aE,aH)end end if ay and not aD[ay.
Name]then CancelDrag()end for aG,aH in next,ax do if not aD[aG]then aH.Frame:
Destroy()ax[aG]=nil end end as.Values=aE for aG,aH in ipairs(aE)do if not ax[aH]
then BuildRow(aH)end end Rebuild()FitHeight()end function as.SetValues(aB,aC)
local aD=table.clone(as.Values)ApplyValues(aC)if not SameOrder(aD,as.Values)then
Fire()end end function as.SetValue(aB,aC)if type(aC)~='table'then return end
local aD={}if#aC>0 then for aE,aF in ipairs(aC)do aD[tostring(aF)]=#aC-aE+1 end
else for aE,aF in next,aC do aD[tostring(aE)]=tonumber(aF)end end local aE,aF,aG
={},{},{}for aH,aI in ipairs(as.Values)do aE[aI]=aH if aD[aI]~=nil then table.
insert(aF,aH)table.insert(aG,aI)end end table.sort(aG,function(aH,aI)if aD[aH]~=
aD[aI]then return aD[aH]>aD[aI]end return aE[aH]<aE[aI]end)for aH,aI in ipairs(
aF)do as.Values[aI]=aG[aH]end Rebuild()Fire()end function as.Move(aB,aC,aD)if
MoveTo(tostring(aC),tonumber(aD)or 1)then Fire()end end function as.GetOrder(aB)
return table.clone(as.Values)end function as.OnChanged(aB,aC)as.Changed=aC aC(
table.clone(as.Values))end function as.SetTitle(aB,aC)aC=o.Text(aC)at:SetTitle(
aC==nil and''or tostring(aC))end function as.SetDesc(aB,aC)aC=o.Text(aC)at:
SetDesc(aC==nil and''or tostring(aC))end function as.SetVisible(aB,aC)at.Frame.
Visible=aC and true or false end as.Visible=as.SetVisible function as.Destroy(aB
)CancelDrag()ao()at:Destroy()n.Options[ak]=nil end ApplyValues(al.Values or al.
Options)if type(al.Default)=='table'then as:SetValue(al.Default)else Fire()end
az=true n.Options[ak]=as return as end return ag end)()ae.Chips=(function()local
ag={}ag.__index=ag ag.__type='Chips'function ag.New(ah,ai,aj)aj=aj or{}assert(aj
.Title,'Chips - Missing Title')local ak,al,am=H.M,C.TrackSignals()local an,ao={
Type='Priority',Kind='Chips',List={},Value={},MaxItems=tonumber(aj.MaxItems),
Unique=aj.Unique~=false,Callback=aj.Callback or function()end},ac.Element(aj.
Title,aj.Description,ah.Container,false,aj)an.Elements=ao an.Frame=ao.Frame
local ap=C.ElementBody(ao)D('UIListLayout',{Padding=UDim.new(0,6),SortOrder=Enum
.SortOrder.LayoutOrder,Parent=ap})local aq=D('UIStroke',{ApplyStrokeMode=Enum.
ApplyStrokeMode.Border,PaintTag={Color='InputBorder'}})local ar,as=D('Frame',{
Size=UDim2.new(1,0,0,ak.Control),LayoutOrder=1,Parent=ap,PaintTag={
BackgroundColor3='InputBg'}},{D('UICorner',{CornerRadius=UDim.new(0,4)}),aq}),o.
Text(aj.Placeholder)local at,au=D('TextBox',{FontFace=Font.new(n.FontFamily),
Text='',PlaceholderText=as==nil and'Type, then Enter'or tostring(as),TextSize=ak
.ControlText-1,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,
BackgroundTransparency=1,Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-16,1,0
),Parent=ar,PaintTag={TextColor3='Text',PlaceholderColor3='SubText'}}),D('Frame'
,{BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,LayoutOrder=2,Visible=false,Parent=ap})local av=D('UIListLayout'
,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),SortOrder=
Enum.SortOrder.LayoutOrder,Parent=au})if not pcall(function()av.Wraps=true end)
then av.FillDirection=Enum.FillDirection.Vertical end local aw,ax,ay={},0,false
local function SyncAreaVisible()au.Visible=#an.List>0 or ax>0 end local function 
RemoveCell(az)local aA=aw[az]aw[az]=nil if not aA then return end if not ay then
aA.Cell:Destroy()return end ax=ax+1 local aB=C.Tween(aA.Scale,'Fast',{Scale=0.01
})aB.Completed:Connect(function()aA.Cell:Destroy()ax=ax-1 SyncAreaVisible()end)
end local function BuildCell(az)local aA,aB=D('Frame',{BackgroundTransparency=1,
AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,25),Parent=au}),D(
'UIScale',{Scale=ay and 0.01 or 1})do local aC=D('Frame',{AutomaticSize=Enum.
AutomaticSize.X,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),
Size=UDim2.fromOffset(0,22),Parent=aA,PaintTag={BackgroundColor3=
'ButtonSecondaryBg'}},{D('UICorner',{CornerRadius=UDim.new(1,0)}),D('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,PaintTag={Color='InputBorder'}}),D(
'UIPadding',{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,4)}),D(
'UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=
Enum.VerticalAlignment.Center,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.
LayoutOrder})})D('TextLabel',{FontFace=Font.new(n.FontFamily),Text=az,TextSize=
ak.DescSize,TextTruncate=Enum.TextTruncate.AtEnd,AutomaticSize=Enum.
AutomaticSize.X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,LayoutOrder=1,
Parent=aC,PaintTag={TextColor3='ButtonSecondaryFg'}},{D('UISizeConstraint',{
MaxSize=Vector2.new(200,math.huge)})})local aD=D('ImageButton',{Image=(C.
ResolveImage'x'),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,
LayoutOrder=2,Parent=aC,PaintTag={ImageColor3='SubText'}})aB.Parent=aC al(aD.
MouseEnter,function()C.PaintTween(aD,{ImageColor3='Text'},'Fast')end)al(aD.
MouseLeave,function()C.PaintTween(aD,{ImageColor3='SubText'},'Fast')end)al(aD.
MouseButton1Click,function()an:Remove(az)end)end if ay then C.Tween(aB,'Pop',{
Scale=1})end aw[az]={Cell=aA,Scale=aB}end local function Render()local az={}for
aA,aB in ipairs(an.List)do az[aB]=true end for aA in next,aw do if not az[aA]
then RemoveCell(aA)end end for aA,aB in ipairs(an.List)do if not aw[aB]then
BuildCell(aB)end aw[aB].Cell.LayoutOrder=aA end SyncAreaVisible()end local 
function Sync()local az,aA=#an.List,{}for aB,aC in ipairs(an.List)do aA[aC]=az-
aB+1 end an.Value=aA Render()local aB=table.clone(an.List)n:SafeCallback(an.
Callback,aB)n:SafeCallback(an.Changed,aB)end local function Has(az)for aA,aB in
ipairs(an.List)do if aB==az then return true end end return false end local 
function Accept(az)az=string.match(tostring(az),'^%s*(.-)%s*$')or''if az==''then
return false end if an.Unique and Has(az)then return false end if an.MaxItems
and#an.List>=an.MaxItems then return false end table.insert(an.List,az)return
true end function an.Add(az,aA)local aB=false for aC in string.gmatch(tostring(
aA or''),'[^,\n]+')do if Accept(aC)then aB=true end end if aB then Sync()end
return aB end function an.Remove(az,aA)for aB,aC in ipairs(an.List)do if aC==aA
then table.remove(an.List,aB)Sync()return true end end return false end function
an.Clear(az)an.List={}Sync()end function an.GetList(az)return table.clone(an.
List)end function an.SetValue(az,aA)if type(aA)~='table'then return end local aB
={}if#aA>0 then for aC,aD in ipairs(aA)do table.insert(aB,aD)end else local aC={
}for aD,aE in next,aA do table.insert(aC,{Tag=tostring(aD),Rank=tonumber(aE)or 0
})end table.sort(aC,function(aD,aE)if aD.Rank~=aE.Rank then return aD.Rank>aE.
Rank end return aD.Tag<aE.Tag end)for aD,aE in ipairs(aC)do table.insert(aB,aE.
Tag)end end an.List={}for aC,aD in ipairs(aB)do Accept(aD)end Sync()end an.
SetValues=an.SetValue function an.OnChanged(az,aA)an.Changed=aA aA(table.clone(
an.List))end al(at.Focused,function()C.PaintTween(aq,{Color='FocusBorder'},
'Fast')end)al(at.FocusLost,function(az)C.PaintTween(aq,{Color='InputBorder'},
'Fast')if az and at.Text~=''then an:Add(at.Text)at.Text=''end end)function an.
SetTitle(az,aA)aA=o.Text(aA)ao:SetTitle(aA==nil and''or tostring(aA))end
function an.SetDesc(az,aA)aA=o.Text(aA)ao:SetDesc(aA==nil and''or tostring(aA))
end function an.SetVisible(az,aA)ao.Frame.Visible=aA and true or false end an.
Visible=an.SetVisible function an.Destroy(az)am()ao:Destroy()n.Options[ai]=nil
end an:SetValue(type(aj.Default)=='table'and aj.Default or{})ay=true n.Options[
ai]=an return an end return ag end)()ae.CheckboxGroup=(function()local ag={}ag.
__index=ag ag.__type='CheckboxGroup'local function NormalizeItems(ah)local ai,aj
={},{}for ak,al in ipairs(type(ah)=='table'and ah or{})do local am,an if type(al
)=='table'and not o.IsTagged(al)then an=al.Value if an==nil then an=al.Label end
am=al.Label~=nil and al.Label or tostring(an)elseif o.IsTagged(al)then am,an=al,
al.Key else am,an=al,al end if an~=nil and not aj[an]then aj[an]=true table.
insert(ai,{Label=am,Value=an})end end return ai end function ag.New(ah,ai,aj)aj=
aj or{}assert(aj.Title,'CheckboxGroup - Missing Title')local ak,al,am=H.M,C.
TrackSignals()local an={Type='Dropdown',Kind='CheckboxGroup',Multi=true,Items=
NormalizeItems(aj.Values or aj.Options),Values={},Value={},Max=tonumber(aj.Max),
Callback=aj.Callback or function()end}local ao,ap=aj.SelectAll~=false and an.Max
==nil,o.Text(aj.SelectAllText)ap=ap==nil and'Select all'or tostring(ap)local aq=
ac.Element(aj.Title,aj.Description,ah.Container,false,aj)an.Elements=aq an.Frame
=aq.Frame local ar=C.ElementBody(aq)D('UIListLayout',{Padding=UDim.new(0,1),
SortOrder=Enum.SortOrder.LayoutOrder,Parent=ar})local as,at,au,av,aw=ak.Icon,ak.
ListRow-6,false,{},nil local function MakeRow(ax,ay,az)local aA={State='off'}aA.
Button=D('TextButton',{Text='',AutoButtonColor=false,BackgroundTransparency=1,
Size=UDim2.new(1,0,0,at),LayoutOrder=ay,Parent=ar,PaintTag={BackgroundColor3=
'ListHover'}},{D('UICorner',{CornerRadius=UDim.new(0,4)})})aA.Box=D('Frame',{
AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,4,0.5,0),Size=UDim2.
fromOffset(as,as),Parent=aA.Button,PaintTag={BackgroundColor3='InputBg'}},{D(
'UICorner',{CornerRadius=UDim.new(0,3)})})aA.Stroke=D('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=aA.Box,PaintTag={Color=
'InputBorder'}})aA.Mark=D('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(as-4,as-4),
BackgroundTransparency=1,Visible=false,Parent=aA.Box,PaintTag={ImageColor3=
'ButtonPrimaryFg'}})aA.Scale=D('UIScale',{Parent=aA.Mark})aA.Label=D('TextLabel'
,{FontFace=Font.new(n.FontFamily,az and Enum.FontWeight.Medium or Enum.
FontWeight.Regular,Enum.FontStyle.Normal),Text=ax,TextSize=ak.ListText,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
BackgroundTransparency=1,Position=UDim2.fromOffset(as+12,0),Size=UDim2.new(1,-(
as+16),1,0),Parent=aA.Button,PaintTag={TextColor3='Text'}})al(aA.Button.
MouseEnter,function()C.Tween(aA.Button,'Fast',{BackgroundTransparency=0})end)al(
aA.Button.MouseLeave,function()C.Tween(aA.Button,'Fast',{BackgroundTransparency=
1})end)return aA end local function PaintRow(ax,ay)if ax.State==ay then return
end ax.State=ay local az,aA=ay~='off',au and C.PaintTween or C.Paint aA(ax.Box,{
BackgroundColor3=az and'Accent'or'InputBg'})aA(ax.Stroke,{Color=az and'Accent'or
'InputBorder'})if az then ax.Mark.Image=(C.ResolveImage(ay=='mixed'and'minus'or
'check'))local aB=ax.Mark.Visible ax.Mark.Visible=true if au and not aB then ax.
Scale.Scale=0.01 C.Tween(ax.Scale,'Pop',{Scale=1})else ax.Scale.Scale=1 end
elseif au and ax.Mark.Visible then local aB=C.Tween(ax.Scale,'Fast',{Scale=0.01}
)aB.Completed:Connect(function(aC)if aC==Enum.PlaybackState.Completed and ax.
State=='off'then ax.Mark.Visible=false end end)else ax.Mark.Visible=false end
end local function Count()local ax=0 for ay in next,an.Value do ax=ax+1 end
return ax end local function PaintAll()local ax=Count()local ay=an.Max~=nil and
ax>=an.Max for az,aA in ipairs(an.Items)do local aB=av[az]if aB then local aC=an
.Value[aA.Value]==true PaintRow(aB,aC and'on'or'off')local aD=ay and not aC if
au then C.Tween(aB.Label,'Fast',{TextTransparency=aD and 0.5 or 0})else aB.Label
.TextTransparency=aD and 0.5 or 0 end end end if aw then local az,aA=#an.Items,
'mixed'if ax==0 or az==0 then aA='off'elseif ax>=az then aA='on'end PaintRow(aw,
aA)end end local function Fire()local ax={}for ay,az in next,an.Value do ax[ay]=
az end n:SafeCallback(an.Callback,ax)n:SafeCallback(an.Changed,ax)end local 
function Toggle(ax)if an.Value[ax]then an.Value[ax]=nil else if an.Max and
Count()>=an.Max then return end an.Value[ax]=true end PaintAll()Fire()end local 
function Build()for ax,ay in ipairs(av)do ay.Button:Destroy()end if aw then aw.
Button:Destroy()aw=nil end av={}an.Values={}if ao and#an.Items>1 then aw=
MakeRow(ap,0,true)al(aw.Button.MouseButton1Click,function()local ax=Count()>=#an
.Items an.Value={}if not ax then for ay,az in ipairs(an.Items)do an.Value[az.
Value]=true end end PaintAll()Fire()end)end for ax,ay in ipairs(an.Items)do an.
Values[ax]=ay.Value local az=o.Text(ay.Label)local aA,aB=MakeRow(az==nil and''or
tostring(az),ax,false),ay.Value al(aA.Button.MouseButton1Click,function()Toggle(
aB)end)av[ax]=aA end end local function ItemValue(ax)for ay,az in ipairs(an.
Items)do if az.Value==ax then return az.Value end end for ay,az in ipairs(an.
Items)do if tostring(az.Value)==tostring(ax)then return az.Value end end return
nil end function an.SetValue(ax,ay)if type(ay)~='table'then return end local az=
{}if#ay>0 then for aA,aB in ipairs(ay)do local aC=ItemValue(aB)if aC~=nil then
az[aC]=true end end else for aA,aB in next,ay do local aC=ItemValue(aA)if aB and
aC~=nil then az[aC]=true end end end if an.Max then local aA=0 for aB,aC in
ipairs(an.Items)do if az[aC.Value]then aA=aA+1 if aA>an.Max then az[aC.Value]=
nil end end end end an.Value=az PaintAll()Fire()end function an.GetSelected(ax)
local ay={}for az,aA in ipairs(an.Items)do if an.Value[aA.Value]then table.
insert(ay,aA.Value)end end return ay end function an.SetValues(ax,ay)local az=an
:GetSelected()an.Items=NormalizeItems(ay)local aA={}for aB,aC in ipairs(az)do
local aD=ItemValue(aC)if aD~=nil then aA[aD]=true end end an.Value=aA local aB=
au au=false Build()PaintAll()au=aB if#an:GetSelected()~=#az then Fire()end end
an.SetOptions=an.SetValues function an.OnChanged(ax,ay)an.Changed=ay local az={}
for aA,aB in next,an.Value do az[aA]=aB end ay(az)end function an.SetTitle(ax,ay
)ay=o.Text(ay)aq:SetTitle(ay==nil and''or tostring(ay))end function an.SetDesc(
ax,ay)ay=o.Text(ay)aq:SetDesc(ay==nil and''or tostring(ay))end function an.
SetVisible(ax,ay)aq.Frame.Visible=ay and true or false end an.Visible=an.
SetVisible function an.Destroy(ax)am()aq:Destroy()n.Options[ai]=nil end Build()
an:SetValue(type(aj.Default)=='table'and aj.Default or{})au=true n.Options[ai]=
an return an end return ag end)()ae.TextArea=(function()local ag={}ag.__index=ag
ag.__type='TextArea'local function CharCount(ah)return utf8.len(ah)or#ah end
local function Cut(ah,ai)local aj=tonumber(ai)if aj==nil or CharCount(ah)<=aj
then return ah end local ak=utf8.offset(ah,aj+1)if type(ak)=='number'then return
string.sub(ah,1,ak-1)end return string.sub(ah,1,aj)end function ag.New(ah,ai,aj)
aj=aj or{}assert(aj.Title,'TextArea - Missing Title')local ak,al,am=H.M,C.
TrackSignals()local an,ao={Type='Input',Kind='TextArea',Value='',MaxLength=
tonumber(aj.MaxLength),Finished=aj.Finished~=false,Callback=aj.Callback or
function()end},ac.Element(aj.Title,aj.Description,ah.Container,false,aj)an.
Elements=ao an.Frame=ao.Frame local ap=C.ElementBody(ao)D('UIListLayout',{
Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=ap})local aq=o
.Text(aj.Placeholder)local ar,as=BuildLargeInputBox(ap,{Default='',Placeholder=
aq==nil and''or tostring(aq),Height=tonumber(aj.Height)or(H.Compact and 80 or
100)})ar.LayoutOrder=1 ar.BackgroundTransparency=0 local at=ar:
FindFirstChildOfClass'UIStroke'if at then C.Registry[at]=nil at.Transparency=0 C
.Paint(at,{Color='InputBorder'})end local au=D('TextLabel',{FontFace=Font.new(n.
FontFamily),Text='',TextSize=ak.DescSize-1,TextXAlignment=Enum.TextXAlignment.
Right,BackgroundTransparency=1,Size=UDim2.new(1,0,0,ak.DescHeight),LayoutOrder=2
,Visible=aj.ShowCount~=false,Parent=ap,PaintTag={TextColor3='SubText'}})local 
function UpdateCount()local av,aw=as.Text,0 if av~=''then local ax,ay=string.
gsub(av,'\n','')aw=ay+1 end local ax=CharCount(av)local ay=an.MaxLength and(ax..
'/'..an.MaxLength)or tostring(ax)au.Text=aw..(aw==1 and' line \u{b7} 'or
' lines \u{b7} ')..ay..' chars'end function an.SetValue(av,aw)aw=Cut(aw==nil and
''or tostring(aw),an.MaxLength)an.Value=aw if as.Text~=aw then as.Text=aw end
UpdateCount()n:SafeCallback(an.Callback,an.Value)n:SafeCallback(an.Changed,an.
Value)end function an.GetLines(av)local aw={}for ax in string.gmatch(an.Value,
'[^\n]+')do ax=string.match(ax,'^%s*(.-)%s*$')if ax~=''then table.insert(aw,ax)
end end return aw end function an.OnChanged(av,aw)an.Changed=aw aw(an.Value)end
al(as:GetPropertyChangedSignal'Text',function()if an.MaxLength and CharCount(as.
Text)>an.MaxLength then as.Text=Cut(as.Text,an.MaxLength)return end UpdateCount(
)if not an.Finished and as.Text~=an.Value then an:SetValue(as.Text)end end)al(as
.Focused,function()if at then C.PaintTween(at,{Color='FocusBorder'},'Fast')end
end)al(as.FocusLost,function()if at then C.PaintTween(at,{Color='InputBorder'},
'Fast')end if as.Text~=an.Value then an:SetValue(as.Text)end end)function an.
SetTitle(av,aw)aw=o.Text(aw)ao:SetTitle(aw==nil and''or tostring(aw))end
function an.SetDesc(av,aw)aw=o.Text(aw)ao:SetDesc(aw==nil and''or tostring(aw))
end function an.SetVisible(av,aw)ao.Frame.Visible=aw and true or false end an.
Visible=an.SetVisible function an.Destroy(av)am()ao:Destroy()n.Options[ai]=nil
end an:SetValue(aj.Default)n.Options[ai]=an return an end return ag end)()ae.
Steps=(function()local ag={}ag.__index=ag ag.__type='Steps'local ah={done='Done'
,current='Current',pending='Pending',error='Error'}function ag.New(ai,aj)aj=aj
or{}local ak=H.M C.StartUIPump()local al,am={Type='Steps',Steps={},Current=math.
max(math.floor(tonumber(aj.Current)or 1),1),States={}},ac.Element(aj.Title or'',
aj.Description,ai.Container,false,aj)al.Elements=am al.Frame=am.Frame local an,
ao=ak.Icon+6,ak.DescHeight+2 local ap=C.ElementBody(am,an+4+ao)local aq,ar,as,at
,au,av,aw,ax,ay=D('Frame',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),
Parent=ap}),{},0,0,false,false,{},nil,nil local function StateOf(az)return al.
States[az]or(az<al.Current and'Done')or(az==al.Current and'Current')or'Pending'
end local function Build()for az,aA in ipairs(ar)do aA.Circle:Destroy()aA.Label:
Destroy()if aA.Line then aA.Line:Destroy()end end ar={}ax,ay=nil,nil local az=#
al.Steps for aA,aB in ipairs(al.Steps)do local aC,aD={},(aA-0.5)/az if aA<az
then aC.Line=D('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(aD,an/
2+4,0,an/2),Size=UDim2.new(1/az,-(an+8),0,2),BorderSizePixel=0,Parent=aq,
PaintTag={BackgroundColor3='SliderRail'}})aC.Fill=D('Frame',{Size=UDim2.
fromScale(0,1),BorderSizePixel=0,Parent=aC.Line,PaintTag={BackgroundColor3=
'Accent'}})end aC.Circle=D('Frame',{AnchorPoint=Vector2.new(0.5,0),Position=
UDim2.new(aD,0,0,0),Size=UDim2.fromOffset(an,an),ZIndex=2,Parent=aq,PaintTag={
BackgroundColor3='InputBg'}},{D('UICorner',{CornerRadius=UDim.new(1,0)})})aC.
Stroke=D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=aC.
Circle,PaintTag={Color='InputBorder'}})aC.Number=D('TextLabel',{FontFace=Font.
new(n.FontFamily,Enum.FontWeight.Medium,Enum.FontStyle.Normal),Text=tostring(aA)
,TextSize=ak.DescSize,BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=
3,Parent=aC.Circle,PaintTag={TextColor3='SubText'}})aC.Icon=D('ImageLabel',{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromOffset(an-8,an-8),BackgroundTransparency=1,Visible=false,ZIndex=3,Parent=aC.
Circle,PaintTag={ImageColor3='ButtonPrimaryFg'}})local aE=o.Text(aB)aC.Label=D(
'TextLabel',{FontFace=Font.new(n.FontFamily),Text=aE==nil and''or tostring(aE),
TextSize=ak.DescSize,TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency
=1,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(aD,0,0,an+4),Size=UDim2.
new(1/az,-4,0,ao),Parent=aq,PaintTag={TextColor3='SubText'}})ar[aA]=aC end end
local function MovePulse(az)if ay==az and ax and ax.Parent then return end if ax
then ax:Destroy()ax=nil end ay=az local aA=az and ar[az]if not aA then return
end ax=D('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,
0.5),Size=UDim2.fromOffset(an,an),BackgroundTransparency=1,ZIndex=1,Parent=aA.
Circle},{D('UICorner',{CornerRadius=UDim.new(1,0)})})local aB,aC=D('UIStroke',{
Thickness=2,Transparency=0.3,Parent=ax,PaintTag={Color='Accent'}}),TweenInfo.
new(1.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,-1)C.Tween(ax,aC,{Size=
UDim2.fromOffset(an+10,an+10)})C.Tween(aB,aC,{Transparency=1})end local function 
Paint(az,aA)local aB=ar[az]if not aB then return end local aC,aD,aE,aF,aG,aH=
StateOf(az),aA and C.PaintTween or C.Paint,'InputBg','InputBorder','SubText',1
if aC=='Done'then aE,aF,aG='Accent','Accent','Text'elseif aC=='Current'then aF,
aG,aH='Accent','Text',2 elseif aC=='Error'then aE,aF,aG='SeverityError',
'SeverityError','SeverityError'end aD(aB.Circle,{BackgroundColor3=aE})aD(aB.
Stroke,{Color=aF})aD(aB.Label,{TextColor3=aG})aD(aB.Number,{TextColor3=aC==
'Current'and'Accent'or'SubText'})aB.Stroke.Thickness=aH local aI=(aC=='Done'and
'check')or(aC=='Error'and'x')or nil aB.Number.Visible=aI==nil aB.Icon.Visible=aI
~=nil if aI then aB.Icon.Image=(C.ResolveImage(aI))end if aB.Fill then local aJ=
UDim2.fromScale(aC=='Done'and 1 or 0,1)if aA then C.Tween(aB.Fill,'Move',{Size=
aJ})else aB.Fill.Size=aJ end end end local function Render()if av then return
end local az=as~=at if az then Build()as=at end for aA in ipairs(ar)do Paint(aA,
au and not az)end local aA for aB in ipairs(ar)do if StateOf(aB)=='Current'then
aA=aB break end end MovePulse(aA)end local function Queue()C.Defer(aw,Render)end
local function Plain(az)local aA={}for aB,aC in ipairs(type(az)=='table'and az
or{})do table.insert(aA,aC)end return aA end function al.SetCurrent(az,aA)aA=
math.floor(tonumber(aA)or 1)al.Current=math.clamp(aA,1,#al.Steps+1)Queue()end
function al.Next(az)al:SetCurrent(al.Current+1)end function al.Complete(az)al:
SetCurrent(#al.Steps+1)end function al.SetState(az,aA,aB)aA=math.floor(tonumber(
aA)or 0)al.States[aA]=aB and ah[string.lower(tostring(aB))]or nil Queue()end
function al.SetSteps(az,aA,aB)al.Steps=Plain(aA)al.States={}at=at+1 al:
SetCurrent(aB or al.Current)end function al.SetTitle(az,aA)aA=o.Text(aA)am:
SetTitle(aA==nil and''or tostring(aA))end function al.SetDesc(az,aA)aA=o.Text(aA
)am:SetDesc(aA==nil and''or tostring(aA))end function al.SetVisible(az,aA)am.
Frame.Visible=aA and true or false end al.Visible=al.SetVisible function al.
Destroy(az)av=true C.UIJobs[aw]=nil am:Destroy()end al.Steps=Plain(aj.Steps)al.
Current=math.clamp(al.Current,1,#al.Steps+1)at=1 Render()au=true return al end
return ag end)()ae.Table=(function()local ag={}ag.__index=ag ag.__type='Table'
local ah,ai={left=Enum.TextXAlignment.Left,center=Enum.TextXAlignment.Center,
right=Enum.TextXAlignment.Right},8 local function NormalizeColumns(aj)local ak={
}for al,am in ipairs(type(aj)=='table'and aj or{})do if type(am)=='table'and not
o.IsTagged(am)then table.insert(ak,{Title=am.Title or am[1]or'',Width=tonumber(
am.Width),Align=ah[string.lower(tostring(am.Align or'left'))]or Enum.
TextXAlignment.Left})else table.insert(ak,{Title=am,Align=Enum.TextXAlignment.
Left})end end return ak end local function Layout(aj)local ak,al=0,0 for am,an
in ipairs(aj)do if an.Width and an.Width>0 then ak=ak+an.Width else al=al+1 end
end local am=ak>1 and(1/ak)or 1 local an,ao,ap=al>0 and math.max(1-ak*am,0)/al
or 0,{},0 for aq,ar in ipairs(aj)do local as=(ar.Width and ar.Width>0)and(ar.
Width*am)or an ao[aq]={ap,as}ap=ap+as end return ao end local function CellText(
aj)if type(aj)=='table'and not o.IsTagged(aj)then aj=aj.Text end aj=o.Text(aj)
return aj==nil and''or tostring(aj)end local function CellColor(aj)if type(aj)==
'table'and not o.IsTagged(aj)and aj.Severity then local ak=C.Severity(aj.
Severity,nil)if ak then return'Severity'..ak end end return'Text'end function ag
.New(aj,ak)ak=ak or{}local al=H.M C.StartUIPump()local am,an,ao,ap,aq={Type=
'Table'},al.ListRow-6,tonumber(ak.MaxHeight)or 200,ak.Striped~=false,ac.Element(
ak.Title or'',ak.Description,aj.Container,false,ak)am.Elements=aq am.Frame=aq.
Frame local ar,as=C.ElementBody(aq,an*2+1)local at=D('Frame',{Size=UDim2.
fromScale(1,1),ClipsDescendants=true,Parent=ar,PaintTag={BackgroundColor3=
'InputBg'}},{D('UICorner',{CornerRadius=UDim.new(0,4)}),D('UIStroke',{
ApplyStrokeMode=Enum.ApplyStrokeMode.Border,PaintTag={Color='InputBorder'}})})
local au=D('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,an),Parent=at}
)D('Frame',{BorderSizePixel=0,Position=UDim2.fromOffset(0,an),Size=UDim2.new(1,0
,0,1),Parent=at,PaintTag={BackgroundColor3='InputBorder'}})local av,aw=D(
'ScrollingFrame',{BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.
fromOffset(0,an+1),Size=UDim2.new(1,0,1,-(an+1)),CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.
ScrollingDirection.Y,ScrollBarThickness=4,ScrollBarImageTransparency=0.6,Parent=
at,PaintTag={ScrollBarImageColor3='SubText'}},{D('UIListLayout',{SortOrder=Enum.
SortOrder.LayoutOrder})}),o.Text(ak.Empty)local ax,ay=D('TextLabel',{FontFace=
Font.new(n.FontFamily),Text=aw==nil and'No rows'or tostring(aw),TextSize=al.
DescSize,BackgroundTransparency=1,Position=UDim2.fromOffset(0,an+1),Size=UDim2.
new(1,0,0,an),Parent=at,PaintTag={TextColor3='SubText'}}),NormalizeColumns(ak.
Columns)local az,aA,aB,aC,aD,aE,aF,aG=Layout(ay),{},{},{},true,false,false,{}
local function PlaceCell(aH,aI)local aJ=az[aI]aH.Position=UDim2.new(aJ[1],8,0,0)
aH.Size=UDim2.new(aJ[2],-16,1,0)aH.TextXAlignment=ay[aI].Align end local 
function BuildHeader()au:ClearAllChildren()for aH,aI in ipairs(ay)do local aJ=D(
'TextLabel',{FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.
FontStyle.Normal),Text=CellText(aI.Title),TextSize=al.DescSize,TextTruncate=Enum
.TextTruncate.AtEnd,BackgroundTransparency=1,Parent=au,PaintTag={TextColor3=
'SubText'}})PlaceCell(aJ,aH)end end local function Rest(aH)return(ap and aH%2==0
)and 0.5 or 1 end local function BuildRow(aH)aH.Inst=D('TextButton',{Text='',
AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,an),Parent=
av,PaintTag={BackgroundColor3='ListHover'}})aH.Labels={}for aI in ipairs(ay)do
local aJ=D('TextLabel',{FontFace=Font.new(n.FontFamily),Text='',TextSize=al.
ListText,TextTruncate=Enum.TextTruncate.AtEnd,BackgroundTransparency=1,Parent=aH
.Inst})PlaceCell(aJ,aI)aH.Labels[aI]=aJ end aH.Hover=false aH.Inst.MouseEnter:
Connect(function()aH.Hover=true C.Tween(aH.Inst,'Fast',{BackgroundTransparency=0
})end)aH.Inst.MouseLeave:Connect(function()aH.Hover=false C.Tween(aH.Inst,'Fast'
,{BackgroundTransparency=Rest(aH.Index or 1)})end)end local function Render()if
aF then return end if aD then aD=false BuildHeader()for aH,aI in next,aB do if
aI.Inst then aI.Inst:Destroy()aI.Inst=nil end aI.Dirty=true end end local aH=aE
for aI,aJ in ipairs(aC)do if aH then for aK,aL in ipairs(aJ:GetChildren())do if
aL:IsA'TextLabel'then C.Tween(aL,'Fast',{TextTransparency=1})end end task.delay(
0.13,function()aJ:Destroy()end)else aJ:Destroy()end end aC={}local aI=0 for aJ,
aK in ipairs(aA)do local aL=aB[aK]if aL.Dirty and aL.Inst then for aM in ipairs(
ay)do if aL.Labels[aM].Text~=CellText(aL.Cells[aM])then aI=aI+1 end end end end
local aJ=aH and aI<=ai for aK,aL in ipairs(aA)do local aM=aB[aL]local aN=aM.Inst
==nil if aN then BuildRow(aM)end aM.Index=aK aM.Inst.LayoutOrder=aK if not aM.
Hover then aM.Inst.BackgroundTransparency=Rest(aK)end if aM.Dirty or aN then aM.
Dirty=false for aO in ipairs(ay)do local aP,aQ,aR=aM.Labels[aO],CellText(aM.
Cells[aO]),CellColor(aM.Cells[aO])local aS=aP.Text~=aQ aP.Text=aQ if aN and aH
then C.Paint(aP,{TextColor3=aR})aP.TextTransparency=1 C.Tween(aP,'Color',{
TextTransparency=0})elseif aS and aJ and not aN then aP.TextColor3=C.
GetThemeProperty'Accent'C.PaintTween(aP,{TextColor3=aR},TweenInfo.new(0.6,Enum.
EasingStyle.Quad,Enum.EasingDirection.Out))else C.Paint(aP,{TextColor3=aR})end
end end end ax.Visible=#aA==0 local aK=math.clamp(#aA*an,an,ao)as(an+1+aK)end
local function Queue()C.Defer(aG,Render)end local function Copy(aH)local aI={}
for aJ,aK in ipairs(type(aH)=='table'and aH or{})do aI[aJ]=aK end return aI end
local function Drop(aH)local aI=aB[aH]if not aI then return end aB[aH]=nil if aI
.Inst then table.insert(aC,aI.Inst)aI.Inst=nil end for aJ,aK in ipairs(aA)do if
aK==aH then table.remove(aA,aJ)break end end end function am.SetRow(aH,aI,aJ)aI=
tostring(aI)local aK=aB[aI]if not aK then aK={}aB[aI]=aK table.insert(aA,aI)end
aK.Cells=Copy(aJ)aK.Dirty=true Queue()end function am.SetRows(aH,aI)local aJ,aK=
{},{}for aL,aM in ipairs(type(aI)=='table'and aI or{})do local aN=tostring((
type(aM)=='table'and aM.Key)or aL)if not aJ[aN]then aJ[aN]=aM table.insert(aK,aN
)end end for aL in next,aB do if aJ[aL]==nil then Drop(aL)end end aA=aK for aL,
aM in ipairs(aK)do local aN=aB[aM]if not aN then aN={}aB[aM]=aN end aN.Cells=
Copy(aJ[aM])aN.Dirty=true end Queue()end function am.RemoveRow(aH,aI)Drop(
tostring(aI))Queue()end function am.Clear(aH)for aI in next,aB do Drop(aI)end aA
={}Queue()end function am.GetRow(aH,aI)local aJ=aB[tostring(aI)]return aJ and
Copy(aJ.Cells)or nil end function am.GetRows(aH)local aI={}for aJ,aK in ipairs(
aA)do table.insert(aI,Copy(aB[aK].Cells))end return aI end function am.
SetColumns(aH,aI)ay=NormalizeColumns(aI)az=Layout(ay)aD=true Queue()end function
am.SetTitle(aH,aI)aI=o.Text(aI)aq:SetTitle(aI==nil and''or tostring(aI))end
function am.SetDesc(aH,aI)aI=o.Text(aI)aq:SetDesc(aI==nil and''or tostring(aI))
end function am.SetVisible(aH,aI)aq.Frame.Visible=aI and true or false end am.
Visible=am.SetVisible function am.Destroy(aH)aF=true C.UIJobs[aG]=nil aq:
Destroy()end am:SetRows(ak.Rows)Render()aE=true return am end return ag end)()ae
.StatusBadge=(function()local ag={}ag.__index=ag ag.__type='StatusBadge'local ah
=TweenInfo.new(0.9,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1)
function ag.New(ai,aj)aj=aj or{}local ak=H.M C.StartUIPump()local al,am={Type=
'StatusBadge'},ac.Element(aj.Title or'',aj.Description,ai.Container,false,aj)al.
Elements=am al.Frame=am.Frame local an=C.ElementBody(am)local ao=D('Frame',{
BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y,Parent=an})local ap=D('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.
LayoutOrder,Parent=ao})if not pcall(function()ap.Wraps=true end)then ap.
FillDirection=Enum.FillDirection.Vertical end local aq,ar,as,at,au={},{},false,
false,{}local function Keys(av)local aw=C.Severity(av.Severity,nil)if aw then
return'Severity'..aw,'Severity'..aw end return'SubText','Text'end local function 
BuildPill(av)local aw=D('Frame',{BackgroundTransparency=1,AutomaticSize=Enum.
AutomaticSize.X,Size=UDim2.fromOffset(0,26),Parent=ao})local ax=D('Frame',{
AutomaticSize=Enum.AutomaticSize.X,AnchorPoint=Vector2.new(0,0.5),Position=UDim2
.new(0,0,0.5,0),Size=UDim2.fromOffset(0,22),BackgroundTransparency=0.82,Parent=
aw},{D('UICorner',{CornerRadius=UDim.new(1,0)}),D('UIPadding',{PaddingLeft=UDim.
new(0,9),PaddingRight=UDim.new(0,10)}),D('UIListLayout',{FillDirection=Enum.
FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding
=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder})})av.Cell=aw av.Body=ax av.
Stroke=D('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Transparency=
0.55,Parent=ax})av.Spinner=D('ImageLabel',{Image=(C.ResolveImage'loader-2'),Size
=UDim2.fromOffset(12,12),BackgroundTransparency=1,Visible=false,LayoutOrder=1,
Parent=ax})av.Icon=D('ImageLabel',{Size=UDim2.fromOffset(12,12),
BackgroundTransparency=1,Visible=false,LayoutOrder=2,Parent=ax})av.Label=D(
'TextLabel',{FontFace=Font.new(n.FontFamily,Enum.FontWeight.Medium,Enum.
FontStyle.Normal),Text='',TextSize=ak.DescSize,AutomaticSize=Enum.AutomaticSize.
X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,LayoutOrder=3,Parent=ax})av.
Scale=D('UIScale',{Scale=as and 0.01 or 1,Parent=ax})if as then C.Tween(av.Scale
,'Pop',{Scale=1})end end local function PaintPill(av,aw)local ax=av.Spec local
ay,az=Keys(ax)local aA=(as and not aw)and C.PaintTween or C.Paint aA(av.Body,{
BackgroundColor3=ay})aA(av.Stroke,{Color=ay})aA(av.Label,{TextColor3=az})aA(av.
Icon,{ImageColor3=az})aA(av.Spinner,{ImageColor3=az})local aB=o.Text(ax.Text)av.
Label.Text=aB==nil and''or tostring(aB)local aC=ax.Icon and C.ResolveImage(ax.
Icon)or''av.Icon.Image=aC av.Icon.Visible=aC~=''and not ax.Busy local aD=ax.Busy
==true if aD and not av.Spinning then av.Spinner.Rotation=0 av.Spinning=C.Tween(
av.Spinner,ah,{Rotation=360})elseif not aD and av.Spinning then av.Spinning:
Cancel()av.Spinning=nil av.Spinner.Rotation=0 end av.Spinner.Visible=aD end
local function Render()if at then return end for av,aw in next,ar do if aw.
Removed then ar[av]=nil local ax,ay=aw.Cell,aw.Scale if aw.Spinning then aw.
Spinning:Cancel()end if ax then if as then C.Tween(ay,'Fast',{Scale=0.01}).
Completed:Connect(function()ax:Destroy()end)else ax:Destroy()end end end end for
av,aw in ipairs(aq)do local ax=ar[aw]local ay=ax.Cell==nil if ay then BuildPill(
ax)end ax.Cell.LayoutOrder=av if ax.Dirty or ay then ax.Dirty=false PaintPill(ax
,ay)end end end local function Queue()C.Defer(au,Render)end local function 
Remove(av)local aw=ar[av]if not aw or aw.Removed then return end aw.Removed=true
for ax,ay in ipairs(aq)do if ay==av then table.remove(aq,ax)break end end end
function al.SetBadge(av,aw,ax)aw=tostring(aw)ax=type(ax)=='table'and ax or{Text=
ax}local ay=ar[aw]if ay and ay.Removed then ay.Removed=false ay.Spec={Text=aw}
table.insert(aq,aw)elseif not ay then ay={Spec={Text=aw}}ar[aw]=ay table.insert(
aq,aw)end for az,aA in next,ax do ay.Spec[az]=aA end ay.Dirty=true Queue()end
function al.SetBadges(av,aw)local ax={}for ay,az in ipairs(type(aw)=='table'and
aw or{})do if type(az)=='table'then local aA=tostring(az.Key or az.Text or'')ax[
aA]=true end end for ay in next,ar do if not ax[ay]then Remove(ay)end end for ay
,az in ipairs(type(aw)=='table'and aw or{})do if type(az)=='table'then local aA=
tostring(az.Key or az.Text or'')if ar[aA]and not ar[aA].Removed then ar[aA].Spec
={Text=aA}end al:SetBadge(aA,az)end end local ay={}for az,aA in ipairs(type(aw)
=='table'and aw or{})do if type(aA)=='table'then local aB=tostring(aA.Key or aA.
Text or'')if not table.find(ay,aB)then table.insert(ay,aB)end end end aq=ay
Queue()end function al.SetStatus(av,aw,ax,ay)al:SetBadge('__status',{Text=aw,
Severity=ax or false,Busy=ay==true})end function al.RemoveBadge(av,aw)Remove(
tostring(aw))Queue()end function al.Clear(av)for aw in next,ar do Remove(aw)end
Queue()end function al.SetTitle(av,aw)aw=o.Text(aw)am:SetTitle(aw==nil and''or
tostring(aw))end function al.SetDesc(av,aw)aw=o.Text(aw)am:SetDesc(aw==nil and''
or tostring(aw))end function al.SetVisible(av,aw)am.Frame.Visible=aw and true or
false end al.Visible=al.SetVisible function al.Destroy(av)at=true C.UIJobs[au]=
nil for aw,ax in next,ar do if ax.Spinning then ax.Spinning:Cancel()end end am:
Destroy()end if type(aj.Badges)=='table'then al:SetBadges(aj.Badges)elseif aj.
Text~=nil then al:SetStatus(aj.Text,aj.Severity,aj.Busy)end Render()as=true
return al end return ag end)()local ag=ac.Notification ag:Init(E)local ah,ai=C.
New,{['lucide-accessibility']='rbxassetid://10709751939',['lucide-activity']=
'rbxassetid://10709752035',['lucide-air-vent']='rbxassetid://10709752131',[
'lucide-airplay']='rbxassetid://10709752254',['lucide-alarm-check']=
'rbxassetid://10709752405',['lucide-alarm-clock']='rbxassetid://10709752630',[
'lucide-alarm-clock-off']='rbxassetid://10709752508',['lucide-alarm-minus']=
'rbxassetid://10709752732',['lucide-alarm-plus']='rbxassetid://10709752825',[
'lucide-album']='rbxassetid://10709752906',['lucide-alert-circle']=
'rbxassetid://10709752996',['lucide-alert-octagon']='rbxassetid://10709753064',[
'lucide-alert-triangle']='rbxassetid://10709753149',['lucide-align-center']=
'rbxassetid://10709753570',['lucide-align-center-horizontal']=
'rbxassetid://10709753272',['lucide-align-center-vertical']=
'rbxassetid://10709753421',['lucide-align-end-horizontal']=
'rbxassetid://10709753692',['lucide-align-end-vertical']=
'rbxassetid://10709753808',['lucide-align-horizontal-distribute-center']=
'rbxassetid://10747779791',['lucide-align-horizontal-distribute-end']=
'rbxassetid://10747784534',['lucide-align-horizontal-distribute-start']=
'rbxassetid://10709754118',['lucide-align-horizontal-justify-center']=
'rbxassetid://10709754204',['lucide-align-horizontal-justify-end']=
'rbxassetid://10709754317',['lucide-align-horizontal-justify-start']=
'rbxassetid://10709754436',['lucide-align-horizontal-space-around']=
'rbxassetid://10709754590',['lucide-align-horizontal-space-between']=
'rbxassetid://10709754749',['lucide-align-justify']='rbxassetid://10709759610',[
'lucide-align-left']='rbxassetid://10709759764',['lucide-align-right']=
'rbxassetid://10709759895',['lucide-align-start-horizontal']=
'rbxassetid://10709760051',['lucide-align-start-vertical']=
'rbxassetid://10709760244',['lucide-align-vertical-distribute-center']=
'rbxassetid://10709760351',['lucide-align-vertical-distribute-end']=
'rbxassetid://10709760434',['lucide-align-vertical-distribute-start']=
'rbxassetid://10709760612',['lucide-align-vertical-justify-center']=
'rbxassetid://10709760814',['lucide-align-vertical-justify-end']=
'rbxassetid://10709761003',['lucide-align-vertical-justify-start']=
'rbxassetid://10709761176',['lucide-align-vertical-space-around']=
'rbxassetid://10709761324',['lucide-align-vertical-space-between']=
'rbxassetid://10709761434',['lucide-anchor']='rbxassetid://10709761530',[
'lucide-angry']='rbxassetid://10709761629',['lucide-annoyed']=
'rbxassetid://10709761722',['lucide-aperture']='rbxassetid://10709761813',[
'lucide-apple']='rbxassetid://10709761889',['lucide-archive']=
'rbxassetid://10709762233',['lucide-archive-restore']='rbxassetid://10709762058'
,['lucide-armchair']='rbxassetid://10709762327',['lucide-anvil']=
'rbxassetid://77943964625400',['lucide-arrow-big-down']=
'rbxassetid://10747796644',['lucide-arrow-big-left']='rbxassetid://10709762574',
['lucide-arrow-big-right']='rbxassetid://10709762727',['lucide-arrow-big-up']=
'rbxassetid://10709762879',['lucide-arrow-down']='rbxassetid://10709767827',[
'lucide-arrow-down-circle']='rbxassetid://10709763034',['lucide-arrow-down-left'
]='rbxassetid://10709767656',['lucide-arrow-down-right']=
'rbxassetid://10709767750',['lucide-arrow-left']='rbxassetid://10709768114',[
'lucide-arrow-left-circle']='rbxassetid://10709767936',[
'lucide-arrow-left-right']='rbxassetid://10709768019',['lucide-arrow-right']=
'rbxassetid://10709768347',['lucide-arrow-right-circle']=
'rbxassetid://10709768226',['lucide-arrow-up']='rbxassetid://10709768939',[
'lucide-arrow-up-circle']='rbxassetid://10709768432',['lucide-arrow-up-down']=
'rbxassetid://10709768538',['lucide-arrow-up-left']='rbxassetid://10709768661',[
'lucide-arrow-up-right']='rbxassetid://10709768787',['lucide-asterisk']=
'rbxassetid://10709769095',['lucide-at-sign']='rbxassetid://10709769286',[
'lucide-award']='rbxassetid://10709769406',['lucide-axe']=
'rbxassetid://10709769508',['lucide-axis-3d']='rbxassetid://10709769598',[
'lucide-baby']='rbxassetid://10709769732',['lucide-backpack']=
'rbxassetid://10709769841',['lucide-baggage-claim']='rbxassetid://10709769935',[
'lucide-banana']='rbxassetid://10709770005',['lucide-banknote']=
'rbxassetid://10709770178',['lucide-bar-chart']='rbxassetid://10709773755',[
'lucide-bar-chart-2']='rbxassetid://10709770317',['lucide-bar-chart-3']=
'rbxassetid://10709770431',['lucide-bar-chart-4']='rbxassetid://10709770560',[
'lucide-bar-chart-horizontal']='rbxassetid://10709773669',['lucide-barcode']=
'rbxassetid://10747360675',['lucide-baseline']='rbxassetid://10709773863',[
'lucide-bath']='rbxassetid://10709773963',['lucide-battery']=
'rbxassetid://10709774640',['lucide-battery-charging']=
'rbxassetid://10709774068',['lucide-battery-full']='rbxassetid://10709774206',[
'lucide-battery-low']='rbxassetid://10709774370',['lucide-battery-medium']=
'rbxassetid://10709774513',['lucide-beaker']='rbxassetid://10709774756',[
'lucide-bed']='rbxassetid://10709775036',['lucide-bed-double']=
'rbxassetid://10709774864',['lucide-bed-single']='rbxassetid://10709774968',[
'lucide-beer']='rbxassetid://10709775167',['lucide-bell']=
'rbxassetid://10709775704',['lucide-bell-minus']='rbxassetid://10709775241',[
'lucide-bell-off']='rbxassetid://10709775320',['lucide-bell-plus']=
'rbxassetid://10709775448',['lucide-bell-ring']='rbxassetid://10709775560',[
'lucide-bike']='rbxassetid://10709775894',['lucide-binary']=
'rbxassetid://10709776050',['lucide-bitcoin']='rbxassetid://10709776126',[
'lucide-bluetooth']='rbxassetid://10709776655',['lucide-bluetooth-connected']=
'rbxassetid://10709776240',['lucide-bluetooth-off']='rbxassetid://10709776344',[
'lucide-bluetooth-searching']='rbxassetid://10709776501',['lucide-bold']=
'rbxassetid://10747813908',['lucide-bomb']='rbxassetid://10709781460',[
'lucide-bone']='rbxassetid://10709781605',['lucide-book']=
'rbxassetid://10709781824',['lucide-book-open']='rbxassetid://10709781717',[
'lucide-bookmark']='rbxassetid://10709782154',['lucide-bookmark-minus']=
'rbxassetid://10709781919',['lucide-bookmark-plus']='rbxassetid://10709782044',[
'lucide-bot']='rbxassetid://10709782230',['lucide-box']=
'rbxassetid://10709782497',['lucide-box-select']='rbxassetid://10709782342',[
'lucide-boxes']='rbxassetid://10709782582',['lucide-briefcase']=
'rbxassetid://10709782662',['lucide-brush']='rbxassetid://10709782758',[
'lucide-bug']='rbxassetid://10709782845',['lucide-building']=
'rbxassetid://10709783051',['lucide-building-2']='rbxassetid://10709782939',[
'lucide-bus']='rbxassetid://10709783137',['lucide-cake']=
'rbxassetid://10709783217',['lucide-calculator']='rbxassetid://10709783311',[
'lucide-calendar']='rbxassetid://10709789505',['lucide-calendar-check']=
'rbxassetid://10709783474',['lucide-calendar-check-2']=
'rbxassetid://10709783392',['lucide-calendar-clock']='rbxassetid://10709783577',
['lucide-calendar-days']='rbxassetid://10709783673',['lucide-calendar-heart']=
'rbxassetid://10709783835',['lucide-calendar-minus']='rbxassetid://10709783959',
['lucide-calendar-off']='rbxassetid://10709788784',['lucide-calendar-plus']=
'rbxassetid://10709788937',['lucide-calendar-range']='rbxassetid://10709789053',
['lucide-calendar-search']='rbxassetid://10709789200',['lucide-calendar-x']=
'rbxassetid://10709789407',['lucide-calendar-x-2']='rbxassetid://10709789329',[
'lucide-camera']='rbxassetid://10709789686',['lucide-camera-off']=
'rbxassetid://10747822677',['lucide-car']='rbxassetid://10709789810',[
'lucide-carrot']='rbxassetid://10709789960',['lucide-cast']=
'rbxassetid://10709790097',['lucide-charge']='rbxassetid://10709790202',[
'lucide-check']='rbxassetid://10709790644',['lucide-check-circle']=
'rbxassetid://10709790387',['lucide-check-circle-2']='rbxassetid://10709790298',
['lucide-check-square']='rbxassetid://10709790537',['lucide-chef-hat']=
'rbxassetid://10709790757',['lucide-cherry']='rbxassetid://10709790875',[
'lucide-chevron-down']='rbxassetid://10709790948',['lucide-chevron-first']=
'rbxassetid://10709791015',['lucide-chevron-last']='rbxassetid://10709791130',[
'lucide-chevron-left']='rbxassetid://10709791281',['lucide-chevron-right']=
'rbxassetid://10709791437',['lucide-chevron-up']='rbxassetid://10709791523',[
'lucide-chevrons-down']='rbxassetid://10709796864',['lucide-chevrons-down-up']=
'rbxassetid://10709791632',['lucide-chevrons-left']='rbxassetid://10709797151',[
'lucide-chevrons-left-right']='rbxassetid://10709797006',[
'lucide-chevrons-right']='rbxassetid://10709797382',[
'lucide-chevrons-right-left']='rbxassetid://10709797274',['lucide-chevrons-up']=
'rbxassetid://10709797622',['lucide-chevrons-up-down']=
'rbxassetid://10709797508',['lucide-chrome']='rbxassetid://10709797725',[
'lucide-circle']='rbxassetid://10709798174',['lucide-circle-dot']=
'rbxassetid://10709797837',['lucide-circle-ellipsis']='rbxassetid://10709797985'
,['lucide-circle-slashed']='rbxassetid://10709798100',['lucide-citrus']=
'rbxassetid://10709798276',['lucide-clapperboard']='rbxassetid://10709798350',[
'lucide-clipboard']='rbxassetid://10709799288',['lucide-clipboard-check']=
'rbxassetid://10709798443',['lucide-clipboard-copy']='rbxassetid://10709798574',
['lucide-clipboard-edit']='rbxassetid://10709798682',['lucide-clipboard-list']=
'rbxassetid://10709798792',['lucide-clipboard-signature']=
'rbxassetid://10709798890',['lucide-clipboard-type']='rbxassetid://10709798999',
['lucide-clipboard-x']='rbxassetid://10709799124',['lucide-clock']=
'rbxassetid://10709805144',['lucide-clock-1']='rbxassetid://10709799535',[
'lucide-clock-10']='rbxassetid://10709799718',['lucide-clock-11']=
'rbxassetid://10709799818',['lucide-clock-12']='rbxassetid://10709799962',[
'lucide-clock-2']='rbxassetid://10709803876',['lucide-clock-3']=
'rbxassetid://10709803989',['lucide-clock-4']='rbxassetid://10709804164',[
'lucide-clock-5']='rbxassetid://10709804291',['lucide-clock-6']=
'rbxassetid://10709804435',['lucide-clock-7']='rbxassetid://10709804599',[
'lucide-clock-8']='rbxassetid://10709804784',['lucide-clock-9']=
'rbxassetid://10709804996',['lucide-cloud']='rbxassetid://10709806740',[
'lucide-cloud-cog']='rbxassetid://10709805262',['lucide-cloud-drizzle']=
'rbxassetid://10709805371',['lucide-cloud-fog']='rbxassetid://10709805477',[
'lucide-cloud-hail']='rbxassetid://10709805596',['lucide-cloud-lightning']=
'rbxassetid://10709805727',['lucide-cloud-moon']='rbxassetid://10709805942',[
'lucide-cloud-moon-rain']='rbxassetid://10709805838',['lucide-cloud-off']=
'rbxassetid://10709806060',['lucide-cloud-rain']='rbxassetid://10709806277',[
'lucide-cloud-rain-wind']='rbxassetid://10709806166',['lucide-cloud-snow']=
'rbxassetid://10709806374',['lucide-cloud-sun']='rbxassetid://10709806631',[
'lucide-cloud-sun-rain']='rbxassetid://10709806475',['lucide-cloudy']=
'rbxassetid://10709806859',['lucide-clover']='rbxassetid://10709806995',[
'lucide-code']='rbxassetid://10709810463',['lucide-code-2']=
'rbxassetid://10709807111',['lucide-codepen']='rbxassetid://10709810534',[
'lucide-codesandbox']='rbxassetid://10709810676',['lucide-coffee']=
'rbxassetid://10709810814',['lucide-cog']='rbxassetid://10709810948',[
'lucide-coins']='rbxassetid://10709811110',['lucide-columns']=
'rbxassetid://10709811261',['lucide-command']='rbxassetid://10709811365',[
'lucide-compass']='rbxassetid://10709811445',['lucide-component']=
'rbxassetid://10709811595',['lucide-concierge-bell']='rbxassetid://10709811706',
['lucide-connection']='rbxassetid://10747361219',['lucide-contact']=
'rbxassetid://10709811834',['lucide-contrast']='rbxassetid://10709811939',[
'lucide-cookie']='rbxassetid://10709812067',['lucide-copy']=
'rbxassetid://10709812159',['lucide-copyleft']='rbxassetid://10709812251',[
'lucide-copyright']='rbxassetid://10709812311',['lucide-corner-down-left']=
'rbxassetid://10709812396',['lucide-corner-down-right']=
'rbxassetid://10709812485',['lucide-corner-left-down']=
'rbxassetid://10709812632',['lucide-corner-left-up']='rbxassetid://10709812784',
['lucide-corner-right-down']='rbxassetid://10709812939',[
'lucide-corner-right-up']='rbxassetid://10709813094',['lucide-corner-up-left']=
'rbxassetid://10709813185',['lucide-corner-up-right']='rbxassetid://10709813281'
,['lucide-cpu']='rbxassetid://10709813383',['lucide-croissant']=
'rbxassetid://10709818125',['lucide-crop']='rbxassetid://10709818245',[
'lucide-cross']='rbxassetid://10709818399',['lucide-crosshair']=
'rbxassetid://10709818534',['lucide-crown']='rbxassetid://10709818626',[
'lucide-cup-soda']='rbxassetid://10709818763',['lucide-curly-braces']=
'rbxassetid://10709818847',['lucide-currency']='rbxassetid://10709818931',[
'lucide-container']='rbxassetid://17466205552',['lucide-database']=
'rbxassetid://10709818996',['lucide-delete']='rbxassetid://10709819059',[
'lucide-diamond']='rbxassetid://10709819149',['lucide-dice-1']=
'rbxassetid://10709819266',['lucide-dice-2']='rbxassetid://10709819361',[
'lucide-dice-3']='rbxassetid://10709819508',['lucide-dice-4']=
'rbxassetid://10709819670',['lucide-dice-5']='rbxassetid://10709819801',[
'lucide-dice-6']='rbxassetid://10709819896',['lucide-dices']=
'rbxassetid://10723343321',['lucide-diff']='rbxassetid://10723343416',[
'lucide-disc']='rbxassetid://10723343537',['lucide-divide']=
'rbxassetid://10723343805',['lucide-divide-circle']='rbxassetid://10723343636',[
'lucide-divide-square']='rbxassetid://10723343737',['lucide-dollar-sign']=
'rbxassetid://10723343958',['lucide-download']='rbxassetid://10723344270',[
'lucide-download-cloud']='rbxassetid://10723344088',['lucide-door-open']=
'rbxassetid://124179241653522',['lucide-droplet']='rbxassetid://10723344432',[
'lucide-droplets']='rbxassetid://10734883356',['lucide-drumstick']=
'rbxassetid://10723344737',['lucide-edit']='rbxassetid://10734883598',[
'lucide-edit-2']='rbxassetid://10723344885',['lucide-edit-3']=
'rbxassetid://10723345088',['lucide-egg']='rbxassetid://10723345518',[
'lucide-egg-fried']='rbxassetid://10723345347',['lucide-electricity']=
'rbxassetid://10723345749',['lucide-electricity-off']='rbxassetid://10723345643'
,['lucide-equal']='rbxassetid://10723345990',['lucide-equal-not']=
'rbxassetid://10723345866',['lucide-eraser']='rbxassetid://10723346158',[
'lucide-diamond']='rbxassetid://10709819149',['lucide-dice-1']=
'rbxassetid://10709819266',['lucide-dice-2']='rbxassetid://10709819361',[
'lucide-dice-3']='rbxassetid://10709819508',['lucide-dice-4']=
'rbxassetid://10709819670',['lucide-dice-5']='rbxassetid://10709819801',[
'lucide-dice-6']='rbxassetid://10709819896',['lucide-dices']=
'rbxassetid://10723343321',['lucide-diff']='rbxassetid://10723343416',[
'lucide-disc']='rbxassetid://10723343537',['lucide-divide']=
'rbxassetid://10723343805',['lucide-divide-circle']='rbxassetid://10723343636',[
'lucide-divide-square']='rbxassetid://10723343737',['lucide-dollar-sign']=
'rbxassetid://10723343958',['lucide-download']='rbxassetid://10723344270',[
'lucide-download-cloud']='rbxassetid://10723344088',['lucide-door-open']=
'rbxassetid://124179241653522',['lucide-droplet']='rbxassetid://10723344432',[
'lucide-droplets']='rbxassetid://10734883356',['lucide-drumstick']=
'rbxassetid://10723344737',['lucide-edit']='rbxassetid://10734883598',[
'lucide-edit-2']='rbxassetid://10723344885',['lucide-edit-3']=
'rbxassetid://10723345088',['lucide-egg']='rbxassetid://10723345518',[
'lucide-egg-fried']='rbxassetid://10723345347',['lucide-electricity']=
'rbxassetid://10723345749',['lucide-electricity-off']='rbxassetid://10723345643'
,['lucide-equal']='rbxassetid://10723345990',['lucide-equal-not']=
'rbxassetid://10723345866',['lucide-eraser']='rbxassetid://10723346158',[
'lucide-euro']='rbxassetid://10723346372',['lucide-expand']=
'rbxassetid://10723346553',['lucide-external-link']='rbxassetid://10723346684',[
'lucide-eye']='rbxassetid://10723346959',['lucide-eye-off']=
'rbxassetid://10723346871',['lucide-factory']='rbxassetid://10723347051',[
'lucide-fan']='rbxassetid://10723354359',['lucide-fast-forward']=
'rbxassetid://10723354521',['lucide-feather']='rbxassetid://10723354671',[
'lucide-figma']='rbxassetid://10723354801',['lucide-file']=
'rbxassetid://10723374641',['lucide-file-archive']='rbxassetid://10723354921',[
'lucide-file-audio']='rbxassetid://10723355148',['lucide-file-audio-2']=
'rbxassetid://10723355026',['lucide-file-axis-3d']='rbxassetid://10723355272',[
'lucide-file-badge']='rbxassetid://10723355622',['lucide-file-badge-2']=
'rbxassetid://10723355451',['lucide-file-bar-chart']='rbxassetid://10723355887',
['lucide-file-bar-chart-2']='rbxassetid://10723355746',['lucide-file-box']=
'rbxassetid://10723355989',['lucide-file-check']='rbxassetid://10723356210',[
'lucide-file-check-2']='rbxassetid://10723356100',['lucide-file-clock']=
'rbxassetid://10723356329',['lucide-file-code']='rbxassetid://10723356507',[
'lucide-file-cog']='rbxassetid://10723356830',['lucide-file-cog-2']=
'rbxassetid://10723356676',['lucide-file-diff']='rbxassetid://10723357039',[
'lucide-file-digit']='rbxassetid://10723357151',['lucide-file-down']=
'rbxassetid://10723357322',['lucide-file-edit']='rbxassetid://10723357495',[
'lucide-file-heart']='rbxassetid://10723357637',['lucide-file-image']=
'rbxassetid://10723357790',['lucide-file-input']='rbxassetid://10723357933',[
'lucide-file-json']='rbxassetid://10723364435',['lucide-file-json-2']=
'rbxassetid://10723364361',['lucide-file-key']='rbxassetid://10723364605',[
'lucide-file-key-2']='rbxassetid://10723364515',['lucide-file-line-chart']=
'rbxassetid://10723364725',['lucide-file-lock']='rbxassetid://10723364957',[
'lucide-file-lock-2']='rbxassetid://10723364861',['lucide-file-minus']=
'rbxassetid://10723365254',['lucide-file-minus-2']='rbxassetid://10723365086',[
'lucide-file-output']='rbxassetid://10723365457',['lucide-file-pie-chart']=
'rbxassetid://10723365598',['lucide-file-plus']='rbxassetid://10723365877',[
'lucide-file-plus-2']='rbxassetid://10723365766',['lucide-file-question']=
'rbxassetid://10723365987',['lucide-file-scan']='rbxassetid://10723366167',[
'lucide-file-search']='rbxassetid://10723366550',['lucide-file-search-2']=
'rbxassetid://10723366340',['lucide-file-signature']='rbxassetid://10723366741',
['lucide-file-spreadsheet']='rbxassetid://10723366962',['lucide-file-symlink']=
'rbxassetid://10723367098',['lucide-file-terminal']='rbxassetid://10723367244',[
'lucide-file-text']='rbxassetid://10723367380',['lucide-file-type']=
'rbxassetid://10723367606',['lucide-file-type-2']='rbxassetid://10723367509',[
'lucide-file-up']='rbxassetid://10723367734',['lucide-file-video']=
'rbxassetid://10723373884',['lucide-file-video-2']='rbxassetid://10723367834',[
'lucide-file-volume']='rbxassetid://10723374172',['lucide-file-volume-2']=
'rbxassetid://10723374030',['lucide-file-warning']='rbxassetid://10723374276',[
'lucide-file-x']='rbxassetid://10723374544',['lucide-file-x-2']=
'rbxassetid://10723374378',['lucide-files']='rbxassetid://10723374759',[
'lucide-film']='rbxassetid://10723374981',['lucide-filter']=
'rbxassetid://10723375128',['lucide-fingerprint']='rbxassetid://10723375250',[
'lucide-flag']='rbxassetid://10723375890',['lucide-flag-off']=
'rbxassetid://10723375443',['lucide-flag-triangle-left']=
'rbxassetid://10723375608',['lucide-flag-triangle-right']=
'rbxassetid://10723375727',['lucide-flame']='rbxassetid://10723376114',[
'lucide-flashlight']='rbxassetid://10723376471',['lucide-flashlight-off']=
'rbxassetid://10723376365',['lucide-flask-conical']='rbxassetid://10734883986',[
'lucide-flask-round']='rbxassetid://10723376614',['lucide-flip-horizontal']=
'rbxassetid://10723376884',['lucide-flip-horizontal-2']=
'rbxassetid://10723376745',['lucide-flip-vertical']='rbxassetid://10723377138',[
'lucide-flip-vertical-2']='rbxassetid://10723377026',['lucide-flower']=
'rbxassetid://10747830374',['lucide-flower-2']='rbxassetid://10723377305',[
'lucide-focus']='rbxassetid://10723377537',['lucide-folder']=
'rbxassetid://10723387563',['lucide-folder-archive']='rbxassetid://10723384478',
['lucide-folder-check']='rbxassetid://10723384605',['lucide-folder-clock']=
'rbxassetid://10723384731',['lucide-folder-closed']='rbxassetid://10723384893',[
'lucide-folder-cog']='rbxassetid://10723385213',['lucide-folder-cog-2']=
'rbxassetid://10723385036',['lucide-folder-down']='rbxassetid://10723385338',[
'lucide-folder-edit']='rbxassetid://10723385445',['lucide-folder-heart']=
'rbxassetid://10723385545',['lucide-folder-input']='rbxassetid://10723385721',[
'lucide-folder-key']='rbxassetid://10723385848',['lucide-folder-lock']=
'rbxassetid://10723386005',['lucide-folder-minus']='rbxassetid://10723386127',[
'lucide-folder-open']='rbxassetid://10723386277',['lucide-folder-output']=
'rbxassetid://10723386386',['lucide-folder-plus']='rbxassetid://10723386531',[
'lucide-folder-search']='rbxassetid://10723386787',['lucide-folder-search-2']=
'rbxassetid://10723386674',['lucide-folder-symlink']='rbxassetid://10723386930',
['lucide-folder-tree']='rbxassetid://10723387085',['lucide-folder-up']=
'rbxassetid://10723387265',['lucide-folder-x']='rbxassetid://10723387448',[
'lucide-folders']='rbxassetid://10723387721',['lucide-form-input']=
'rbxassetid://10723387841',['lucide-forward']='rbxassetid://10723388016',[
'lucide-frame']='rbxassetid://10723394389',['lucide-framer']=
'rbxassetid://10723394565',['lucide-frown']='rbxassetid://10723394681',[
'lucide-fuel']='rbxassetid://10723394846',['lucide-function-square']=
'rbxassetid://10723395041',['lucide-gamepad']='rbxassetid://10723395457',[
'lucide-gamepad-2']='rbxassetid://10723395215',['lucide-gauge']=
'rbxassetid://10723395708',['lucide-gavel']='rbxassetid://10723395896',[
'lucide-gem']='rbxassetid://10723396000',['lucide-ghost']=
'rbxassetid://10723396107',['lucide-gift']='rbxassetid://10723396402',[
'lucide-gift-card']='rbxassetid://10723396225',['lucide-git-branch']=
'rbxassetid://10723396676',['lucide-git-branch-plus']='rbxassetid://10723396542'
,['lucide-git-commit']='rbxassetid://10723396812',['lucide-git-compare']=
'rbxassetid://10723396954',['lucide-git-fork']='rbxassetid://10723397049',[
'lucide-git-merge']='rbxassetid://10723397165',['lucide-git-pull-request']=
'rbxassetid://10723397431',['lucide-git-pull-request-closed']=
'rbxassetid://10723397268',['lucide-git-pull-request-draft']=
'rbxassetid://10734884302',['lucide-glass']='rbxassetid://10723397788',[
'lucide-glass-2']='rbxassetid://10723397529',['lucide-glass-water']=
'rbxassetid://10723397678',['lucide-glasses']='rbxassetid://10723397895',[
'lucide-globe']='rbxassetid://10723404337',['lucide-globe-2']=
'rbxassetid://10723398002',['lucide-grab']='rbxassetid://10723404472',[
'lucide-graduation-cap']='rbxassetid://10723404691',['lucide-grape']=
'rbxassetid://10723404822',['lucide-grid']='rbxassetid://10723404936',[
'lucide-grip-horizontal']='rbxassetid://10723405089',['lucide-grip-vertical']=
'rbxassetid://10723405236',['lucide-hammer']='rbxassetid://10723405360',[
'lucide-hand']='rbxassetid://10723405649',['lucide-hand-metal']=
'rbxassetid://10723405508',['lucide-hard-drive']='rbxassetid://10723405749',[
'lucide-hard-hat']='rbxassetid://10723405859',['lucide-hash']=
'rbxassetid://10723405975',['lucide-haze']='rbxassetid://10723406078',[
'lucide-headphones']='rbxassetid://10723406165',['lucide-heart']=
'rbxassetid://10723406885',['lucide-heart-crack']='rbxassetid://10723406299',[
'lucide-heart-handshake']='rbxassetid://10723406480',['lucide-heart-off']=
'rbxassetid://10723406662',['lucide-heart-pulse']='rbxassetid://10723406795',[
'lucide-help-circle']='rbxassetid://10723406988',['lucide-hexagon']=
'rbxassetid://10723407092',['lucide-highlighter']='rbxassetid://10723407192',[
'lucide-history']='rbxassetid://10723407335',['lucide-home']=
'rbxassetid://10723407389',['lucide-hourglass']='rbxassetid://10723407498',[
'lucide-ice-cream']='rbxassetid://10723414308',['lucide-image']=
'rbxassetid://10723415040',['lucide-image-minus']='rbxassetid://10723414487',[
'lucide-image-off']='rbxassetid://10723414677',['lucide-image-plus']=
'rbxassetid://10723414827',['lucide-import']='rbxassetid://10723415205',[
'lucide-inbox']='rbxassetid://10723415335',['lucide-indent']=
'rbxassetid://10723415494',['lucide-indian-rupee']='rbxassetid://10723415642',[
'lucide-infinity']='rbxassetid://10723415766',['lucide-info']=
'rbxassetid://10723415903',['lucide-inspect']='rbxassetid://10723416057',[
'lucide-italic']='rbxassetid://10723416195',['lucide-japanese-yen']=
'rbxassetid://10723416363',['lucide-joystick']='rbxassetid://10723416527',[
'lucide-key']='rbxassetid://10723416652',['lucide-keyboard']=
'rbxassetid://10723416765',['lucide-lamp']='rbxassetid://10723417513',[
'lucide-lamp-ceiling']='rbxassetid://10723416922',['lucide-lamp-desk']=
'rbxassetid://10723417016',['lucide-lamp-floor']='rbxassetid://10723417131',[
'lucide-lamp-wall-down']='rbxassetid://10723417240',['lucide-lamp-wall-up']=
'rbxassetid://10723417356',['lucide-landmark']='rbxassetid://10723417608',[
'lucide-languages']='rbxassetid://10723417703',['lucide-laptop']=
'rbxassetid://10723423881',['lucide-laptop-2']='rbxassetid://10723417797',[
'lucide-lasso']='rbxassetid://10723424235',['lucide-lasso-select']=
'rbxassetid://10723424058',['lucide-laugh']='rbxassetid://10723424372',[
'lucide-layers']='rbxassetid://10723424505',['lucide-layout']=
'rbxassetid://10723425376',['lucide-layout-dashboard']=
'rbxassetid://10723424646',['lucide-layout-grid']='rbxassetid://10723424838',[
'lucide-layout-list']='rbxassetid://10723424963',['lucide-layout-template']=
'rbxassetid://10723425187',['lucide-leaf']='rbxassetid://10723425539',[
'lucide-library']='rbxassetid://10723425615',['lucide-life-buoy']=
'rbxassetid://10723425685',['lucide-lightbulb']='rbxassetid://10723425852',[
'lucide-lightbulb-off']='rbxassetid://10723425762',['lucide-line-chart']=
'rbxassetid://10723426393',['lucide-link']='rbxassetid://10723426722',[
'lucide-link-2']='rbxassetid://10723426595',['lucide-link-2-off']=
'rbxassetid://10723426513',['lucide-list']='rbxassetid://10723433811',[
'lucide-list-checks']='rbxassetid://10734884548',['lucide-list-end']=
'rbxassetid://10723426886',['lucide-list-minus']='rbxassetid://10723426986',[
'lucide-list-music']='rbxassetid://10723427081',['lucide-list-ordered']=
'rbxassetid://10723427199',['lucide-list-plus']='rbxassetid://10723427334',[
'lucide-list-start']='rbxassetid://10723427494',['lucide-list-video']=
'rbxassetid://10723427619',['lucide-list-todo']='rbxassetid://17376008003',[
'lucide-list-x']='rbxassetid://10723433655',['lucide-loader']=
'rbxassetid://10723434070',['lucide-loader-2']='rbxassetid://10723433935',[
'lucide-locate']='rbxassetid://10723434557',['lucide-locate-fixed']=
'rbxassetid://10723434236',['lucide-locate-off']='rbxassetid://10723434379',[
'lucide-lock']='rbxassetid://10723434711',['lucide-log-in']=
'rbxassetid://10723434830',['lucide-log-out']='rbxassetid://10723434906',[
'lucide-luggage']='rbxassetid://10723434993',['lucide-magnet']=
'rbxassetid://10723435069',['lucide-mail']='rbxassetid://10734885430',[
'lucide-mail-check']='rbxassetid://10723435182',['lucide-mail-minus']=
'rbxassetid://10723435261',['lucide-mail-open']='rbxassetid://10723435342',[
'lucide-mail-plus']='rbxassetid://10723435443',['lucide-mail-question']=
'rbxassetid://10723435515',['lucide-mail-search']='rbxassetid://10734884739',[
'lucide-mail-warning']='rbxassetid://10734885015',['lucide-mail-x']=
'rbxassetid://10734885247',['lucide-mails']='rbxassetid://10734885614',[
'lucide-map']='rbxassetid://10734886202',['lucide-map-pin']=
'rbxassetid://10734886004',['lucide-map-pin-off']='rbxassetid://10734885803',[
'lucide-maximize']='rbxassetid://10734886735',['lucide-maximize-2']=
'rbxassetid://10734886496',['lucide-medal']='rbxassetid://10734887072',[
'lucide-megaphone']='rbxassetid://10734887454',['lucide-megaphone-off']=
'rbxassetid://10734887311',['lucide-meh']='rbxassetid://10734887603',[
'lucide-menu']='rbxassetid://10734887784',['lucide-message-circle']=
'rbxassetid://10734888000',['lucide-message-square']='rbxassetid://10734888228',
['lucide-mic']='rbxassetid://10734888864',['lucide-mic-2']=
'rbxassetid://10734888430',['lucide-mic-off']='rbxassetid://10734888646',[
'lucide-microscope']='rbxassetid://10734889106',['lucide-microwave']=
'rbxassetid://10734895076',['lucide-milestone']='rbxassetid://10734895310',[
'lucide-minimize']='rbxassetid://10734895698',['lucide-minimize-2']=
'rbxassetid://10734895530',['lucide-minus']='rbxassetid://10734896206',[
'lucide-minus-circle']='rbxassetid://10734895856',['lucide-minus-square']=
'rbxassetid://10734896029',['lucide-monitor']='rbxassetid://10734896881',[
'lucide-monitor-off']='rbxassetid://10734896360',['lucide-monitor-speaker']=
'rbxassetid://10734896512',['lucide-moon']='rbxassetid://10734897102',[
'lucide-more-horizontal']='rbxassetid://10734897250',['lucide-more-vertical']=
'rbxassetid://10734897387',['lucide-mountain']='rbxassetid://10734897956',[
'lucide-mountain-snow']='rbxassetid://10734897665',['lucide-mouse']=
'rbxassetid://10734898592',['lucide-mouse-pointer']='rbxassetid://10734898476',[
'lucide-mouse-pointer-2']='rbxassetid://10734898194',[
'lucide-mouse-pointer-click']='rbxassetid://10734898355',['lucide-move']=
'rbxassetid://10734900011',['lucide-move-3d']='rbxassetid://10734898756',[
'lucide-move-diagonal']='rbxassetid://10734899164',['lucide-move-diagonal-2']=
'rbxassetid://10734898934',['lucide-move-horizontal']='rbxassetid://10734899414'
,['lucide-move-vertical']='rbxassetid://10734899821',['lucide-music']=
'rbxassetid://10734905958',['lucide-music-2']='rbxassetid://10734900215',[
'lucide-music-3']='rbxassetid://10734905665',['lucide-music-4']=
'rbxassetid://10734905823',['lucide-navigation']='rbxassetid://10734906744',[
'lucide-navigation-2']='rbxassetid://10734906332',['lucide-navigation-2-off']=
'rbxassetid://10734906144',['lucide-navigation-off']='rbxassetid://10734906580',
['lucide-network']='rbxassetid://10734906975',['lucide-newspaper']=
'rbxassetid://10734907168',['lucide-octagon']='rbxassetid://10734907361',[
'lucide-option']='rbxassetid://10734907649',['lucide-outdent']=
'rbxassetid://10734907933',['lucide-package']='rbxassetid://10734909540',[
'lucide-package-2']='rbxassetid://10734908151',['lucide-package-check']=
'rbxassetid://10734908384',['lucide-package-minus']='rbxassetid://10734908626',[
'lucide-package-open']='rbxassetid://10734908793',['lucide-package-plus']=
'rbxassetid://10734909016',['lucide-package-search']='rbxassetid://10734909196',
['lucide-package-x']='rbxassetid://10734909375',['lucide-paint-bucket']=
'rbxassetid://10734909847',['lucide-paintbrush']='rbxassetid://10734910187',[
'lucide-paintbrush-2']='rbxassetid://10734910030',['lucide-palette']=
'rbxassetid://10734910430',['lucide-palmtree']='rbxassetid://10734910680',[
'lucide-paperclip']='rbxassetid://10734910927',['lucide-party-popper']=
'rbxassetid://10734918735',['lucide-pause']='rbxassetid://10734919336',[
'lucide-pause-circle']='rbxassetid://10735024209',['lucide-pause-octagon']=
'rbxassetid://10734919143',['lucide-pen-tool']='rbxassetid://10734919503',[
'lucide-pencil']='rbxassetid://10734919691',['lucide-percent']=
'rbxassetid://10734919919',['lucide-person-standing']='rbxassetid://10734920149'
,['lucide-phone']='rbxassetid://10734921524',['lucide-phone-call']=
'rbxassetid://10734920305',['lucide-phone-forwarded']='rbxassetid://10734920508'
,['lucide-phone-incoming']='rbxassetid://10734920694',['lucide-phone-missed']=
'rbxassetid://10734920845',['lucide-phone-off']='rbxassetid://10734921077',[
'lucide-phone-outgoing']='rbxassetid://10734921288',['lucide-pie-chart']=
'rbxassetid://10734921727',['lucide-piggy-bank']='rbxassetid://10734921935',[
'lucide-pin']='rbxassetid://10734922324',['lucide-pin-off']=
'rbxassetid://10734922180',['lucide-pipette']='rbxassetid://10734922497',[
'lucide-pizza']='rbxassetid://10734922774',['lucide-plane']=
'rbxassetid://10734922971',['lucide-plane-landing']='rbxassetid://17376029914',[
'lucide-play']='rbxassetid://10734923549',['lucide-play-circle']=
'rbxassetid://10734923214',['lucide-plus']='rbxassetid://10734924532',[
'lucide-plus-circle']='rbxassetid://10734923868',['lucide-plus-square']=
'rbxassetid://10734924219',['lucide-podcast']='rbxassetid://10734929553',[
'lucide-pointer']='rbxassetid://10734929723',['lucide-pound-sterling']=
'rbxassetid://10734929981',['lucide-power']='rbxassetid://10734930466',[
'lucide-power-off']='rbxassetid://10734930257',['lucide-printer']=
'rbxassetid://10734930632',['lucide-puzzle']='rbxassetid://10734930886',[
'lucide-quote']='rbxassetid://10734931234',['lucide-radio']=
'rbxassetid://10734931596',['lucide-radio-receiver']='rbxassetid://10734931402',
['lucide-rectangle-horizontal']='rbxassetid://10734931777',[
'lucide-rectangle-vertical']='rbxassetid://10734932081',['lucide-recycle']=
'rbxassetid://10734932295',['lucide-redo']='rbxassetid://10734932822',[
'lucide-redo-2']='rbxassetid://10734932586',['lucide-refresh-ccw']=
'rbxassetid://10734933056',['lucide-refresh-cw']='rbxassetid://10734933222',[
'lucide-refrigerator']='rbxassetid://10734933465',['lucide-regex']=
'rbxassetid://10734933655',['lucide-repeat']='rbxassetid://10734933966',[
'lucide-repeat-1']='rbxassetid://10734933826',['lucide-reply']=
'rbxassetid://10734934252',['lucide-reply-all']='rbxassetid://10734934132',[
'lucide-rewind']='rbxassetid://10734934347',['lucide-rocket']=
'rbxassetid://10734934585',['lucide-rocking-chair']='rbxassetid://10734939942',[
'lucide-rotate-3d']='rbxassetid://10734940107',['lucide-rotate-ccw']=
'rbxassetid://10734940376',['lucide-rotate-cw']='rbxassetid://10734940654',[
'lucide-rss']='rbxassetid://10734940825',['lucide-ruler']=
'rbxassetid://10734941018',['lucide-russian-ruble']='rbxassetid://10734941199',[
'lucide-sailboat']='rbxassetid://10734941354',['lucide-save']=
'rbxassetid://10734941499',['lucide-scale']='rbxassetid://10734941912',[
'lucide-scale-3d']='rbxassetid://10734941739',['lucide-scaling']=
'rbxassetid://10734942072',['lucide-scan']='rbxassetid://10734942565',[
'lucide-scan-face']='rbxassetid://10734942198',['lucide-scan-line']=
'rbxassetid://10734942351',['lucide-scissors']='rbxassetid://10734942778',[
'lucide-screen-share']='rbxassetid://10734943193',['lucide-screen-share-off']=
'rbxassetid://10734942967',['lucide-scroll']='rbxassetid://10734943448',[
'lucide-search']='rbxassetid://10734943674',['lucide-send']=
'rbxassetid://10734943902',['lucide-separator-horizontal']=
'rbxassetid://10734944115',['lucide-separator-vertical']=
'rbxassetid://10734944326',['lucide-server']='rbxassetid://10734949856',[
'lucide-server-cog']='rbxassetid://10734944444',['lucide-server-crash']=
'rbxassetid://10734944554',['lucide-server-off']='rbxassetid://10734944668',[
'lucide-settings']='rbxassetid://10734950309',['lucide-settings-2']=
'rbxassetid://10734950020',['lucide-share']='rbxassetid://10734950813',[
'lucide-share-2']='rbxassetid://10734950553',['lucide-sheet']=
'rbxassetid://10734951038',['lucide-shield']='rbxassetid://10734951847',[
'lucide-shield-alert']='rbxassetid://10734951173',['lucide-shield-check']=
'rbxassetid://10734951367',['lucide-shield-close']='rbxassetid://10734951535',[
'lucide-shield-off']='rbxassetid://10734951684',['lucide-shirt']=
'rbxassetid://10734952036',['lucide-shopping-bag']='rbxassetid://10734952273',[
'lucide-shopping-cart']='rbxassetid://10734952479',['lucide-shovel']=
'rbxassetid://10734952773',['lucide-shower-head']='rbxassetid://10734952942',[
'lucide-shrink']='rbxassetid://10734953073',['lucide-shrub']=
'rbxassetid://10734953241',['lucide-shuffle']='rbxassetid://10734953451',[
'lucide-sidebar']='rbxassetid://10734954301',['lucide-sidebar-close']=
'rbxassetid://10734953715',['lucide-sidebar-open']='rbxassetid://10734954000',[
'lucide-sigma']='rbxassetid://10734954538',['lucide-signal']=
'rbxassetid://10734961133',['lucide-signal-high']='rbxassetid://10734954807',[
'lucide-signal-low']='rbxassetid://10734955080',['lucide-signal-medium']=
'rbxassetid://10734955336',['lucide-signal-zero']='rbxassetid://10734960878',[
'lucide-siren']='rbxassetid://10734961284',['lucide-skip-back']=
'rbxassetid://10734961526',['lucide-skip-forward']='rbxassetid://10734961809',[
'lucide-skull']='rbxassetid://10734962068',['lucide-slack']=
'rbxassetid://10734962339',['lucide-slash']='rbxassetid://10734962600',[
'lucide-slice']='rbxassetid://10734963024',['lucide-sliders']=
'rbxassetid://10734963400',['lucide-sliders-horizontal']=
'rbxassetid://10734963191',['lucide-smartphone']='rbxassetid://10734963940',[
'lucide-smartphone-charging']='rbxassetid://10734963671',['lucide-smile']=
'rbxassetid://10734964441',['lucide-smile-plus']='rbxassetid://10734964188',[
'lucide-snowflake']='rbxassetid://10734964600',['lucide-sofa']=
'rbxassetid://10734964852',['lucide-sort-asc']='rbxassetid://10734965115',[
'lucide-sort-desc']='rbxassetid://10734965287',['lucide-speaker']=
'rbxassetid://10734965419',['lucide-sprout']='rbxassetid://10734965572',[
'lucide-square']='rbxassetid://10734965702',['lucide-star']=
'rbxassetid://10734966248',['lucide-star-half']='rbxassetid://10734965897',[
'lucide-star-off']='rbxassetid://10734966097',['lucide-stethoscope']=
'rbxassetid://10734966384',['lucide-sticker']='rbxassetid://10734972234',[
'lucide-sticky-note']='rbxassetid://10734972463',['lucide-stop-circle']=
'rbxassetid://10734972621',['lucide-stretch-horizontal']=
'rbxassetid://10734972862',['lucide-stretch-vertical']=
'rbxassetid://10734973130',['lucide-strikethrough']='rbxassetid://10734973290',[
'lucide-subscript']='rbxassetid://10734973457',['lucide-sun']=
'rbxassetid://10734974297',['lucide-sun-dim']='rbxassetid://10734973645',[
'lucide-sun-medium']='rbxassetid://10734973778',['lucide-sun-moon']=
'rbxassetid://10734973999',['lucide-sun-snow']='rbxassetid://10734974130',[
'lucide-sunrise']='rbxassetid://10734974522',['lucide-sunset']=
'rbxassetid://10734974689',['lucide-superscript']='rbxassetid://10734974850',[
'lucide-swiss-franc']='rbxassetid://10734975024',['lucide-switch-camera']=
'rbxassetid://10734975214',['lucide-sword']='rbxassetid://10734975486',[
'lucide-swords']='rbxassetid://10734975692',['lucide-syringe']=
'rbxassetid://10734975932',['lucide-table']='rbxassetid://10734976230',[
'lucide-table-2']='rbxassetid://10734976097',['lucide-tablet']=
'rbxassetid://10734976394',['lucide-tag']='rbxassetid://10734976528',[
'lucide-tags']='rbxassetid://10734976739',['lucide-target']=
'rbxassetid://10734977012',['lucide-tent']='rbxassetid://10734981750',[
'lucide-terminal']='rbxassetid://10734982144',['lucide-terminal-square']=
'rbxassetid://10734981995',['lucide-text-cursor']='rbxassetid://10734982395',[
'lucide-text-cursor-input']='rbxassetid://10734982297',['lucide-thermometer']=
'rbxassetid://10734983134',['lucide-thermometer-snowflake']=
'rbxassetid://10734982571',['lucide-thermometer-sun']='rbxassetid://10734982771'
,['lucide-thumbs-down']='rbxassetid://10734983359',['lucide-thumbs-up']=
'rbxassetid://10734983629',['lucide-ticket']='rbxassetid://10734983868',[
'lucide-timer']='rbxassetid://10734984606',['lucide-timer-off']=
'rbxassetid://10734984138',['lucide-timer-reset']='rbxassetid://10734984355',[
'lucide-toggle-left']='rbxassetid://10734984834',['lucide-toggle-right']=
'rbxassetid://10734985040',['lucide-tornado']='rbxassetid://10734985247',[
'lucide-toy-brick']='rbxassetid://10747361919',['lucide-train']=
'rbxassetid://10747362105',['lucide-trash']='rbxassetid://10747362393',[
'lucide-trash-2']='rbxassetid://10747362241',['lucide-tree-deciduous']=
'rbxassetid://10747362534',['lucide-tree-pine']='rbxassetid://10747362748',[
'lucide-trees']='rbxassetid://10747363016',['lucide-trending-down']=
'rbxassetid://10747363205',['lucide-trending-up']='rbxassetid://10747363465',[
'lucide-triangle']='rbxassetid://10747363621',['lucide-trophy']=
'rbxassetid://10747363809',['lucide-truck']='rbxassetid://10747364031',[
'lucide-tv']='rbxassetid://10747364593',['lucide-tv-2']=
'rbxassetid://10747364302',['lucide-type']='rbxassetid://10747364761',[
'lucide-umbrella']='rbxassetid://10747364971',['lucide-underline']=
'rbxassetid://10747365191',['lucide-undo']='rbxassetid://10747365484',[
'lucide-undo-2']='rbxassetid://10747365359',['lucide-unlink']=
'rbxassetid://10747365771',['lucide-unlink-2']='rbxassetid://10747397871',[
'lucide-unlock']='rbxassetid://10747366027',['lucide-upload']=
'rbxassetid://10747366434',['lucide-upload-cloud']='rbxassetid://10747366266',[
'lucide-usb']='rbxassetid://10747366606',['lucide-user']=
'rbxassetid://10747373176',['lucide-user-check']='rbxassetid://10747371901',[
'lucide-user-cog']='rbxassetid://10747372167',['lucide-user-minus']=
'rbxassetid://10747372346',['lucide-user-plus']='rbxassetid://10747372702',[
'lucide-user-x']='rbxassetid://10747372992',['lucide-users']=
'rbxassetid://10747373426',['lucide-utensils']='rbxassetid://10747373821',[
'lucide-utensils-crossed']='rbxassetid://10747373629',['lucide-venetian-mask']=
'rbxassetid://10747374003',['lucide-verified']='rbxassetid://10747374131',[
'lucide-vibrate']='rbxassetid://10747374489',['lucide-vibrate-off']=
'rbxassetid://10747374269',['lucide-video']='rbxassetid://10747374938',[
'lucide-video-off']='rbxassetid://10747374721',['lucide-view']=
'rbxassetid://10747375132',['lucide-voicemail']='rbxassetid://10747375281',[
'lucide-volume']='rbxassetid://10747376008',['lucide-volume-1']=
'rbxassetid://10747375450',['lucide-volume-2']='rbxassetid://10747375679',[
'lucide-volume-x']='rbxassetid://10747375880',['lucide-wheat']=
'rbxassetid://80877624162595',['lucide-wallet']='rbxassetid://10747376205',[
'lucide-wand']='rbxassetid://10747376565',['lucide-wand-2']=
'rbxassetid://10747376349',['lucide-watch']='rbxassetid://10747376722',[
'lucide-waves']='rbxassetid://10747376931',['lucide-webcam']=
'rbxassetid://10747381992',['lucide-wifi']='rbxassetid://10747382504',[
'lucide-wifi-off']='rbxassetid://10747382268',['lucide-wind']=
'rbxassetid://10747382750',['lucide-wrap-text']='rbxassetid://10747383065',[
'lucide-wrench']='rbxassetid://10747383470',['lucide-x']=
'rbxassetid://10747384394',['lucide-x-circle']='rbxassetid://10747383819',[
'lucide-x-octagon']='rbxassetid://10747384037',['lucide-x-square']=
'rbxassetid://10747384217',['lucide-zoom-in']='rbxassetid://10747384552',[
'lucide-zoom-out']='rbxassetid://10747384679',['lucide-cat']=
'rbxassetid://16935650691',['lucide-message-circle-question']=
'rbxassetid://16970049192',['lucide-webhook']='rbxassetid://17320556264',[
'lucide-dumbbell']='rbxassetid://18273453053'}do local aj=
[[https://raw.githubusercontent.com/hungquan99/Interface/refs/heads/main/lucideicons.lua]]
local ak,al=pcall(function()return loadstring(game:HttpGet(aj))()end)if ak and
typeof(al)=='table'then for am,an in next,al do ai[am]=an end end end function n
.GetIcon(aj,ak)if ak~=nil and ai['lucide-'..ak]then return ai['lucide-'..ak]end
return nil end function n.Tooltip(aj)return ac.Tooltip()end local aj={}aj.
__index=aj aj.__namecall=function(ak,al,...)return aj[al](...)end local ak={
AutoIdx=0}do local al={Button=true,Paragraph=true,Divider=true,Alert=true,
Progress=true,Log=true,Stats=true,ButtonRow=true,Image=true,Header=true,Spacer=
true,Steps=true,Table=true,StatusBadge=true}local function IsConfig(am)return
type(am)=='table'and not o.IsTagged(am)end local function StepDecimals(am)am=
tonumber(am)if not am or am<=0 or am>=1 then return 0 end local an=string.
format('%.6f',am):gsub('0+$','')local ao=an:find('.',1,true)return ao and math.
max(#an-ao,0)or 0 end local function Chain(am,an)if type(am)~='function'then
return an end if type(an)~='function'then return am end return function(...)am(
...)return an(...)end end local function CommonAliases(am)if am.Description==nil
and am.Desc~=nil then am.Description=am.Desc end if am.Icon==nil and am.Image~=
nil then am.Icon=am.Image end end local am={}function am.Dropdown(an)if an.
Values==nil and type(an.Options)=='table'then an.Values=an.Options end if an.
Multi==nil and an.MaxSelection~=nil then an.Multi=tonumber(an.MaxSelection)~=1
end if an.Search==nil and an.ShowSearch~=nil then an.Search=an.ShowSearch end if
not an.Multi and type(an.Default)=='table'and not o.IsTagged(an.Default)then
local ao=an.Default[1]an.Default=(type(ao)~='number')and ao or nil end end
function am.Slider(an)if an.Rounding==nil then an.Rounding=StepDecimals(an.Step)
end if an.Default==nil then an.Default=an.Min end end function am.Input(an)if an
.LiveCallback~=nil then an.Callback=Chain(an.LiveCallback,an.Callback)end end
function am.Colorpicker(an)if an.LiveCallback~=nil then an.Callback=Chain(an.
LiveCallback,an.Callback)end if an.Default==nil then an.Default=Color3.fromRGB(
255,255,255)end end function am.Keybind(an)if typeof(an.Default)=='EnumItem'then
an.Default=an.Default.Name elseif an.Default==nil then an.Default='None'end if
an.Mode=='Press'then an.Mode='Toggle'end end function ak.Normalize(an,ao,ap)if
al[an]then local aq=IsConfig(ao)and ao or ap if IsConfig(aq)then CommonAliases(
aq)if(an=='Paragraph'or an=='Alert')and aq.Content==nil then aq.Content=aq.
Description end end return aq,nil,false end local aq=false if IsConfig(ao)and ap
==nil then ap=ao ao=ap.Idx or ap.Flag if ao==nil then ak.AutoIdx=ak.AutoIdx+1 ao
='__HungUI_'..an..'_'..ak.AutoIdx aq=true end end if IsConfig(ap)then
CommonAliases(ap)if am[an]then am[an](ap)end if an=='Dropdown'and ao==
'InterfaceTheme'and type(ap.Default)=='string'then ap.Default=m.Resolve(ap.
Default)or n.Theme end end return ao,ap,aq end function ak.Decorate(an,ao,ap)if
type(ao)~='table'then return ao end if ao.GetValue==nil then ao.GetValue=
function()return ao.Value end end if an=='Dropdown'and ao.SetOptions==nil and ao
.SetValues then ao.SetOptions=function(aq,ar)return ao:SetValues(ar)end end if
an=='Dropdown'and ao.Type=='Dropdown'and n.Options.InterfaceTheme==ao then local
aq=ao.SetValue ao.SetValue=function(ar,as,...)if type(as)=='string'then as=m.
Resolve(as)or as end return aq(ar,as,...)end end if an=='Button'and IsConfig(ap)
and ap.Variant=='Destructive'then local aq=ao.TitleLabel if typeof(aq)==
'Instance'and aq:IsA'TextLabel'then C.Registry[aq]=nil aq.TextColor3=Color3.
fromRGB(241,76,76)end end return ao end end n.SeaHubCompat=ak for al,am in
pairs(ae)do local an=am.__type aj['Add'..an]=function(ao,ap,aq)am.Container=ao.
Container am.Type=ao.Type am.ScrollFrame=ao.ScrollFrame am.Library=n local ar ap
,aq,ar=ak.Normalize(an,ap,aq)local as=am:New(ap,aq)if ar then n.Options[ap]=nil
end return ak.Decorate(an,as,aq or ap)end end aj.AddSelect=function(al,...)
return al:AddDropdown(...)end aj.AddColorPicker=function(al,...)return al:
AddColorpicker(...)end aj.AddLabel=function(al,am)if type(am)=='table'and not o.
IsTagged(am)then return al:AddParagraph{Title=am.Title or am.Text or'',Content=
am.Content or am.Desc or''}end return al:AddParagraph{Title=am or'',Content=''}
end do local al,am,an=aj.AddHeader,aj.AddSpacer,aj.AddRadio aj.AddHeader=
function(ao,ap)if type(ap)~='table'or o.IsTagged(ap)then ap={Title=ap}end return
al(ao,ap)end aj.AddSpacer=function(ao,ap)if type(ap)~='table'then ap={Height=ap}
end return am(ao,ap)end aj.AddSegmented=function(ao,ap,aq)if type(aq)=='table'
then aq.Style='Segmented'elseif type(ap)=='table'and not o.IsTagged(ap)then ap.
Style='Segmented'end return an(ao,ap,aq)end end n.Elements=aj if g:IsStudio()
then makefolder=function(...)return...end makefile=function(...)return...end
isfile=function(...)return...end isfolder=function(...)return...end readfile=
function(...)return...end writefile=function(...)return...end listfiles=function
(...)return{...}end end local al={}do al.Folder='FluentSettings'al.Ignore={}al.
Parser={Toggle={Save=function(am,an)return{type='Toggle',idx=am,value=an.Value}
end,Load=function(am,an)if al.Options[am]then al.Options[am]:SetValue(an.value)
end end},Slider={Save=function(am,an)return{type='Slider',idx=am,value=tostring(
an.Value)}end,Load=function(am,an)if al.Options[am]then al.Options[am]:SetValue(
an.value)end end},Dropdown={Save=function(am,an)return{type='Dropdown',idx=am,
value=an.Value,mutli=an.Multi}end,Load=function(am,an)if al.Options[am]then al.
Options[am]:SetValue(an.value)end end},Colorpicker={Save=function(am,an)return{
type='Colorpicker',idx=am,value=an.Value:ToHex(),transparency=an.Transparency}
end,Load=function(am,an)if al.Options[am]then al.Options[am]:SetValueRGB(Color3.
fromHex(an.value),an.transparency)end end},Keybind={Save=function(am,an)return{
type='Keybind',idx=am,mode=an.Mode,key=an.Value}end,Load=function(am,an)if al.
Options[am]then al.Options[am]:SetValue(an.key,an.mode)end end},Input={Save=
function(am,an)return{type='Input',idx=am,text=an.Value}end,Load=function(am,an)
if al.Options[am]and type(an.text)=='string'then al.Options[am]:SetValue(an.text
)end end},Priority={Save=function(am,an)local ao={}for ap,aq in pairs(an.Value
or{})do ao[tostring(ap)]=aq end return{type='Priority',idx=am,value=ao}end,Load=
function(am,an)if al.Options[am]and type(an.value)=='table'then al.Options[am]:
SetValue(an.value)end end}}function al.SetIgnoreIndexes(am,an)for ao,ap in next,
an do am.Ignore[ap]=true end end function al.SetFolder(am,an)am.Folder=an am:
BuildFolderTree()end function al.Save(am,an)if(not an)then return false,
'no config file is selected'end local ao,ap=am.Folder..'/'..an..'.json',{objects
={}}for aq,ar in next,al.Options do if am.Parser[ar.Type]and not am.Ignore[aq]
then table.insert(ap.objects,am.Parser[ar.Type].Save(aq,ar))end end local aq,ar=
pcall(f.JSONEncode,f,ap)if not aq then return false,'failed to encode data'end
writefile(ao,ar)return true end if not g:IsStudio()then function al.Load(am,an)
if(not an)then return false,'no config file is selected'end local ao=am.Folder..
'/'..an..'.json'if not isfile(ao)then return false,'Create Config Save File'end
local ap,aq=pcall(f.JSONDecode,f,readfile(ao))if not ap then return false,
'decode error'end for ar,as in next,aq.objects do if am.Parser[as.type]and not
am.Ignore[as.idx]then task.spawn(function()am.Parser[as.type].Load(as.idx,as)end
)end end n.SettingLoaded=true return true,aq end end function al.Delete(am,an)if
not an or an==''then return false,'no config file is selected'end local ao=am.
Folder..'/'..an..'.json'if not isfile(ao)then return false,
'config file not found'end if type(delfile)~='function'then return false,
'this executor has no delfile function'end local ap,aq=pcall(delfile,ao)if not
ap then return false,tostring(aq)end if isfile(ao)then return false,
'the file is still there after delfile'end local ar=am.Folder..'/autoload.txt'if
isfile(ar)and readfile(ar)==an then writefile(ar,'')if am.AutoloadButton then am
.AutoloadButton:SetDesc'Current autoload config: none'end end return true end
function al.IgnoreThemeSettings(am)am:SetIgnoreIndexes{'InterfaceTheme',
'AcrylicToggle','TransparentToggle','MenuKeybind'}end function al.
BuildFolderTree(am)local an={am.Folder,am.Folder..'/'}for ao=1,#an do local ap=
an[ao]if not isfolder(ap)then makefolder(ap)end end end function al.
RefreshConfigList(am)local an,ao=listfiles(am.Folder..'/'),{}for ap=1,#an do
local aq=an[ap]if aq:sub(-5)=='.json'then local ar=aq:find('.json',1,true)local
as,at=ar,aq:sub(ar,ar)while at~='/'and at~='\\'and at~=''do ar=ar-1 at=aq:sub(ar
,ar)end if at=='/'or at=='\\'then local au=aq:sub(ar+1,as-1)if au~='options'then
table.insert(ao,au)end end end end return ao end function al.SetLibrary(am,an)am
.Library=an am.Options=an.Options end if not g:IsStudio()then function al.
LoadAutoloadConfig(am)if isfile(am.Folder..'/autoload.txt')then local an=
readfile(am.Folder..'/autoload.txt')local ao,ap=am:Load(an)if not ao then return
am.Library:Notify{Title='Interface',Content='Config loader',SubContent=
'Failed to load autoload config: '..ap,Duration=7}end am.Library:Notify{Title=
'Interface',Content='Config loader',SubContent=string.format(
'Auto loaded config %q',an),Duration=7}end end end function al.
BuildConfigSection(am,an)assert(am.Library,'Must set SaveManager.Library')local
ao=an:AddSection('Configuration','settings')ao:AddInput('SaveManager_ConfigName'
,{Title='Config name'})ao:AddDropdown('SaveManager_ConfigList',{Title=
'Config list',Values=am:RefreshConfigList(),AllowNull=true})local ap=an:
AddSection('Manage','folder-cog')ap:AddButton{Title='Create config',Callback=
function()local aq=al.Options.SaveManager_ConfigName.Value if aq:gsub(' ','')==
''then return am.Library:Notify{Title='Interface',Content='Config loader',
SubContent='Invalid config name (empty)',Duration=7}end local ar,as=am:Save(aq)
if not ar then return am.Library:Notify{Title='Interface',Content=
'Config loader',SubContent='Failed to save config: '..as,Duration=7}end am.
Library:Notify{Title='Interface',Content='Config loader',SubContent=string.
format('Created config %q',aq),Duration=7}al.Options.SaveManager_ConfigList:
SetValues(am:RefreshConfigList())al.Options.SaveManager_ConfigList:SetValue(nil)
end}ap:AddButton{Title='Load config',Callback=function()local aq=al.Options.
SaveManager_ConfigList.Value local ar,as=am:Load(aq)if not ar then return am.
Library:Notify{Title='Interface',Content='Config loader',SubContent=
'Failed to load config: '..as,Duration=7}end am.Library:Notify{Title='Interface'
,Content='Config loader',SubContent=string.format('Loaded config %q',aq),
Duration=7}end}ap:AddButton{Title='Save config',Callback=function()local aq=al.
Options.SaveManager_ConfigList.Value local ar,as=am:Save(aq)if not ar then
return am.Library:Notify{Title='Interface',Content='Config loader',SubContent=
'Failed to overwrite config: '..as,Duration=7}end am.Library:Notify{Title=
'Interface',Content='Config loader',SubContent=string.format(
'Overwrote config %q',aq),Duration=7}end}ap:AddButton{Title='Delete config',
Callback=function()local aq=al.Options.SaveManager_ConfigList.Value local 
function deleteNow()local ar,as=am:Delete(aq)if not ar then return am.Library:
Notify{Title='Interface',Content='Config loader',SubContent=
'Failed to delete config: '..tostring(as),Duration=7}end al.Options.
SaveManager_ConfigList:SetValues(am:RefreshConfigList())al.Options.
SaveManager_ConfigList:SetValue(nil)am.Library:Notify{Title='Interface',Content=
'Config loader',SubContent=string.format('Deleted config %q',aq),Duration=7}end
if not aq or aq==''then return deleteNow()end local ar=am.Library.Window if ar
and type(ar.Dialog)=='function'then ar:Dialog{Title='Delete config?',Content=
string.format('%q will be removed from disk. This cannot be undone.',aq),Buttons
={{Title='Delete',Callback=deleteNow},{Title='Cancel'}}}else deleteNow()end end}
ap:AddButton{Title='Refresh list',Callback=function()al.Options.
SaveManager_ConfigList:SetValues(am:RefreshConfigList())al.Options.
SaveManager_ConfigList:SetValue(nil)end}local aq,ar=nil,an:AddSection('Autoload'
,'timer')aq=ar:AddButton{Title='Set as autoload',Description=
'Current autoload config: none',Callback=function()local as=al.Options.
SaveManager_ConfigList.Value writefile(am.Folder..'/autoload.txt',as)aq:SetDesc(
'Current autoload config: '..as)am.Library:Notify{Title='Interface',Content=
'Config loader',SubContent=string.format('Set %q to auto load',as),Duration=7}
end}if isfile(am.Folder..'/autoload.txt')then local as=readfile(am.Folder..
'/autoload.txt')aq:SetDesc('Current autoload config: '..as)end am.AutoloadButton
=aq al:SetIgnoreIndexes{'SaveManager_ConfigList','SaveManager_ConfigName'}end if
not g:IsStudio()then al:BuildFolderTree()end end local am={}do am.Folder=
'FluentSettings'am.Settings={Acrylic=true,Transparency=true,MenuKeybind='M'}
function am.SetTheme(an,ao)am.Settings.Theme=m.Resolve(ao)or ao end function am.
SetFolder(an,ao)an.Folder=ao an:BuildFolderTree()end function am.SetLibrary(an,
ao)an.Library=ao end function am.BuildFolderTree(an)local ao,ap={},an.Folder:
split'/'for aq=1,#ap do ao[#ao+1]=table.concat(ap,'/',1,aq)end table.insert(ao,
an.Folder)table.insert(ao,an.Folder..'/')for aq=1,#ao do local ar=ao[aq]if not
isfolder(ar)then makefolder(ar)end end end function am.SaveSettings(an)
writefile(an.Folder..'/options.json',f:JSONEncode(am.Settings))end function am.
LoadSettings(an)local ao=an.Folder..'/options.json'if isfile(ao)then local ap=
readfile(ao)if not g:IsStudio()then pcall(f.JSONDecode,f,ap)end if success then
for aq,ar in next,decoded do am.Settings[aq]=ar end end end end function am.
BuildInterfaceSection(an,ao)assert(an.Library,
'Must set InterfaceManager.Library')local ap,aq=an.Library,am.Settings am:
LoadSettings()local ar=ao:AddSection('Interface','monitor')local as=ar:
AddDropdown('InterfaceTheme',{Title='Theme',Description=
'Changes the interface theme.',Values=ap.Themes,Default=an.Library.Theme,
Callback=function(as)ap:SetTheme(as)aq.Theme=as am:SaveSettings()end})as:
SetValue(m.Resolve(aq.Theme)or ap.Theme)if ap.UseAcrylic and not i then ar:
AddToggle('AcrylicToggle',{Title='Acrylic',Description=
'The blurred background requires graphic quality 8+',Default=aq.Acrylic,Callback
=function(at)ap:ToggleAcrylic(at)aq.Acrylic=at am:SaveSettings()end})elseif i
then aq.Acrylic=false end ar:AddSlider('WindowTransparency',{Title=
'Window Transparency',Description='Adjusts the window transparency.',Default=1,
Min=0,Max=3,Rounding=1,Callback=function(at)ap:SetWindowTransparency(at)end})
local at=ar:AddKeybind('MenuKeybind',{Title='Minimize Bind',Default=ap.
MinimizeKey.Name or aq.MenuKeybind})at:OnChanged(function()aq.MenuKeybind=at.
Value am:SaveSettings()end)ap.MinimizeKeybind=at end end function n.CreateWindow
(an,ao)assert(ao.Title,'Window - Missing Title')if n.Window then print
'You cannot create more than one window.'return end if ao.Compact~=nil then H.
Apply(ao.Compact)end if ao.SectionCards~=nil then n.SectionCards=ao.SectionCards
and true or false end n.MinimizeKey=ao.MinimizeKey or Enum.KeyCode.LeftControl n
.UseAcrylic=ao.Acrylic or false n.Acrylic=ao.Acrylic or false n.Theme=m.Resolve(
ao.Theme)or m.Default if ao.Acrylic then M.init()end local ap=ao.Icon if not j
then if n:GetIcon(ap)then ap=n:GetIcon(ap)end if ap==''or ap==nil then ap=nil
end end local aq=ac.Window{Parent=E,Size=ao.Size,Title=ao.Title,Icon=ap,SubTitle
=ao.SubTitle,TabWidth=ao.TabWidth,Search=ao.Search,UserInfoTitle=ao.
UserInfoTitle,UserInfo=ao.UserInfo,UserInfoTop=ao.UserInfoTop,UserInfoSubtitle=
ao.UserInfoSubtitle,UserInfoSubtitleColor=ao.UserInfoSubtitleColor,
DropdownsOutsideWindow=ao.DropdownsOutsideWindow,SidebarCollapsible=ao.
SidebarCollapsible,Sidebar=ao.Sidebar,StatusBar=ao.StatusBar,Account=ao.Account,
ActivityLogo=ao.ActivityLogo}n.Window=aq table.insert(n.Windows,aq)am:SetTheme(n
.Theme)n:SetTheme(n.Theme)function aq.SetSectionCards(ar,as)return n:
SetSectionCards(as)end function aq.GetSectionCards(ar)return n.SectionCards end
function aq.Notify(ar,as)if type(as)~='table'or o.IsTagged(as)then as={Title=as}
end return n:Notify(as)end function aq.Confirm(ar,as)as=as or{}local at=as.
Actions if type(at)~='table'or#at==0 then at={{Id='yes',Label=o.t
'fluent.common.yes'},{Id='no',Label=o.t'fluent.common.no'}}end local au={}for av
,aw in ipairs(at)do local ax=aw.Label or aw.Title or aw.Id or'OK'table.insert(au
,{Title=ax,Callback=function()local ay={Id=aw.Id,Label=ax,Reason='api'}if type(
aw.Callback)=='function'then n:SafeCallback(aw.Callback,ay)end if type(as.
OnClose)=='function'then n:SafeCallback(as.OnClose,ay)end end})end return aq:
Dialog{Title=as.Title or'',Content=as.Content or'',Buttons=au}end function aq.
SetTheme(ar,as)return n:SetTheme(as)end function aq.GetThemes(ar)return table.
clone(n.Themes)end function aq.IsVisible(ar)return not aq.Minimized end function
aq.SetVisible(ar,as)if(as and true or false)~=aq:IsVisible()then aq:Minimize()
end end function aq.ToggleVisible(ar)aq:Minimize()end return aq end function n.
SetSectionCards(an,ao)n.SectionCards=ao and true or false local ap={}for aq,ar
in ipairs(n.SectionObjects)do if ar.Root and ar.Root.Parent then table.insert(ap
,ar)if ar.CardPref==nil then local as,at=pcall(ar.ApplyCard,ar)if not as then
warn('[Fluent] SetSectionCards:',at)end end else C.RowHosts[ar.Container]=nil C.
ToggleHosts[ar.Container]=nil end end n.SectionObjects=ap return n.SectionCards
end function n.CreateMinimizer(an,ao)ao=ao or{}if an.Minimizer and an.Minimizer.
Parent then return an.Minimizer end local ap=game:GetService'CoreGui'local aq=ap
:FindFirstChild'SkullHubMinimizeUI'if aq then aq:Destroy()end local ar=Instance.
new'ScreenGui'ar.Name='SkullHubMinimizeUI'ar.ResetOnSpawn=false ar.
ZIndexBehavior=Enum.ZIndexBehavior.Sibling ar.DisplayOrder=2147483647 ar.Parent=
ap l(ar)local as='rbxassetid://95183678717613'if type(ao.Icon)=='string'and ao.
Icon~=''then pcall(function()local at=n:GetIcon(ao.Icon)if at then as=at elseif
string.match(ao.Icon,'^rbxassetid://%d+$')then as=ao.Icon end end)end local at=
Instance.new'ImageButton'at.Name='MinimizeButton'at.Parent=ar at.Size=ao.Size or
(i and UDim2.new(0,60,0,60)or UDim2.new(0,50,0,50))at.Position=ao.Position or
UDim2.new(1,-70,1,-85)at.BackgroundTransparency=(typeof(ao.Transparency)==
'number')and math.clamp(ao.Transparency,0,1)or 0.3 at.BorderSizePixel=0 at.
ClipsDescendants=true at.Image=as at.ScaleType=Enum.ScaleType.Fit at.Active=true
at.ZIndex=1000 at.Visible=(ao.Visible~=false)Instance.new('UICorner',at).
CornerRadius=UDim.new(1,0)local au=Instance.new'UIStroke'au.ApplyStrokeMode=Enum
.ApplyStrokeMode.Border au.Transparency=0.5 au.Parent=at C.AddThemeObject(at,{
BackgroundColor3='Dialog'})C.AddThemeObject(au,{Color='DialogBorder'})local av,
aw,ax=TweenInfo.new(0.1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),at.Size,
{dragging=false,isDragging=false,dragStart=Vector2.zero,startPos=Vector2.zero,
threshold=10}C.AddSignal(at.MouseButton1Click,function()if ax.isDragging then
return end b:Create(at,av,{BackgroundTransparency=math.min(at.
BackgroundTransparency+0.2,1),Size=aw-UDim2.fromOffset(5,5),Rotation=5}):Play()
task.wait(0.1)b:Create(at,av,{BackgroundTransparency=(typeof(ao.Transparency)==
'number')and math.clamp(ao.Transparency,0,1)or 0.3,Size=aw,Rotation=0}):Play()if
n.Window then n.Window:Minimize()end end)C.AddSignal(at.MouseEnter,function()b:
Create(at,av,{Size=aw+UDim2.fromOffset(5,5)}):Play()end)C.AddSignal(at.
MouseLeave,function()b:Create(at,av,{Size=aw}):Play()end)local function 
LocalButtonPosition()return at.AbsolutePosition-ar.AbsolutePosition end local ay
=B.GroupMotor.new{X=0,Y=0}ay:onStep(function(az)at.Position=UDim2.fromOffset(az.
X,az.Y)end)C.AddSignal(at.InputBegan,function(az)if az.UserInputType==Enum.
UserInputType.MouseButton1 or az.UserInputType==Enum.UserInputType.Touch then ax
.isDragging=false ax.dragging=true ax.dragStart=Vector2.new(az.Position.X,az.
Position.Y)ax.startPos=LocalButtonPosition()ay:setGoal{X=B.Instant.new(ax.
startPos.X),Y=B.Instant.new(ax.startPos.Y)}local aA aA=az.Changed:Connect(
function()if az.UserInputState==Enum.UserInputState.End then ax.dragging=false
aA:Disconnect()end end)end end)C.AddSignal(h.InputChanged,function(az)if not ax.
dragging then return end if az.UserInputType==Enum.UserInputType.MouseMovement
or az.UserInputType==Enum.UserInputType.Touch then local aA=Vector2.new(az.
Position.X,az.Position.Y)-ax.dragStart if aA.Magnitude>ax.threshold then ax.
isDragging=true end local aB,aC,aD=ax.startPos+aA,GetScreenSize(),at.
AbsoluteSize ay:setGoal{X=B.Spring.new(math.clamp(aB.X,0,math.max(0,aC.X-aD.X)),
{frequency=22}),Y=B.Spring.new(math.clamp(aB.Y,0,math.max(0,aC.Y-aD.Y)),{
frequency=22})}end end)OnScreenSizeChanged(function()local az,aA=GetScreenSize()
,at.AbsoluteSize if aA.X<1 or aA.Y<1 then return end local aB=
LocalButtonPosition()local aC,aD=math.clamp(aB.X,0,math.max(0,az.X-aA.X)),math.
clamp(aB.Y,0,math.max(0,az.Y-aA.Y))if math.abs(aC-aB.X)<1 and math.abs(aD-aB.Y)<
1 then return end at.Position=UDim2.fromOffset(aC,aD)end)an.Minimizer=ar an.
MinimizerButton=at an.MinimizerButtonStroke=au return ar end function n.SetTheme
(an,ao)ao=m.Resolve(ao)if n.Window and ao then n.Theme=ao C.UpdateTheme()if ao==
'Glass'then n:SetWindowTransparency(0.9)end end end function n.SetLocale(an,ao)
return o.Set(ao)end function n.GetLocale(an)return o.Get()end function n.
GetSupportedLocales(an)return o.GetSupported()end function n.OnLocaleChanged(an,
ao)return o.OnChanged(ao)end function n.Destroy(an)if n.Window then n.Unloaded=
true if n.UseAcrylic then n.Window.AcrylicPaint.Model:Destroy()if M.Disable then
M.Disable()end end C.Disconnect()n.GUI:Destroy()end if n.NotificationGUI then
pcall(function()n.NotificationGUI:Destroy()end)n.NotificationGUI=nil end if n.
Minimizer then pcall(function()if n.MinimizerButton then C.Registry[n.
MinimizerButton]=nil end if n.MinimizerButtonStroke then C.Registry[n.
MinimizerButtonStroke]=nil end n.Minimizer:Destroy()end)n.Minimizer=nil n.
MinimizerButton=nil n.MinimizerButtonStroke=nil end end function n.ToggleAcrylic
(an,ao)if n.Window then if n.UseAcrylic then n.Acrylic=ao if n.Window.
AcrylicPaint and n.Window.AcrylicPaint.SetEnabled then n.Window.AcrylicPaint.
SetEnabled(ao)elseif n.Window.AcrylicPaint and n.Window.AcrylicPaint.Model then
n.Window.AcrylicPaint.Model.Transparency=ao and 0.95 or 1 end if ao then if M.
Enable then M.Enable()end elseif M.Disable then M.Disable()end end end end
function n.ToggleTransparency(an,ao)if n.Window then n.Window.AcrylicPaint.Frame
.Background.BackgroundTransparency=ao and 0.35 or 0 end end function n.
SetWindowTransparency(an,ao)if n.Window and n.UseAcrylic then ao=math.clamp(ao,0
,3)if n.Theme=='Glass'then local ap=0.8+(ao*0.05)if ao>1 then ap=0.85+((ao-1)*
0.04)end if ao>2 then ap=0.93+((ao-2)*0.04)end n.Window.AcrylicPaint.
SetTransparency(ap)local aq=0.7+(ao*0.08)if ao>1 then aq=0.78+((ao-1)*0.07)end
if ao>2 then aq=0.85+((ao-2)*0.1)end n.Window.AcrylicPaint.Frame.Background.
BackgroundTransparency=math.min(aq,0.99)n.NotificationTransparency=ao for ar,as
in pairs(n.ActiveNotifications or{})do if as and as.ApplyTransparency then as:
ApplyTransparency()end end else n.Window.AcrylicPaint.SetTransparency(K)n.Window
.AcrylicPaint.Frame.Background.BackgroundTransparency=ao*0.3 end end end
function n.RefreshAcrylic(an)if n.UseAcrylic and M.Refresh then M.Refresh()end
end function n.Notify(an,ao)local ap=n.Window if ap and ap.OnNotify then pcall(
ap.OnNotify,ao)end return ag:New(ao)end function n.SetStatus(an,ao,ap,aq)if n.
Window and n.Window.SetStatus then return n.Window:SetStatus(ao,ap,aq)end end
function n.SetStatusState(an,ao)if n.Window and n.Window.SetStatusState then
return n.Window:SetStatusState(ao)end end function n.AddStatusItem(an,ao)if n.
Window and n.Window.AddStatusItem then return n.Window:AddStatusItem(ao)end end
task.wait(0.01)return n,al,am,i
