-- SlimeOS Desktop Installer
-- Installs the complete SlimeOS system on the computer's own drive.
-- No floppy disk is needed: SlimeOS boots directly from the computer.

local SYSTEM_LOADER = [====[
local a,b,c=string.byte,string.char,math.floor;local d=table.concat;local e={}do local f="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"for g=1,64 do e[a(f,g)]=g-1 end end;local function h(i)i=i:gsub("[^%w%+/]","")local j,k,l={},{},0;for g=1,#i,4 do local f,m,n,o=a(i,g,g+3)local p=e[f]*262144+e[m]*4096+(n and e[n]*64 or 0)+(o and e[o]or 0)l=l+1;if o then k[l]=b(c(p/65536),c(p/256)%256,p%256)elseif n then k[l]=b(c(p/65536),c(p/256)%256)else k[l]=b(c(p/65536))end;if l==1024 then j[#j+1]=d(k,"",1,l)l=0 end end;if l>0 then j[#j+1]=d(k,"",1,l)end;return d(j)end;local q={}for g=0,32 do q[g]=2^g end;local r={3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}local s={0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}local t={1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577}local u={0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13}local v={16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15}local w={}for g=0,255 do w[g]=b(g)end;local function x(y,l,z)z=z or 0;local A,B,C={},{},{}for D=0,15 do A[D]=0 end;for E=0,l-1 do local F=y[z+E]A[F]=A[F]+1 end;C[1]=0;for D=1,14 do C[D+1]=C[D]+A[D]end;for E=0,l-1 do local F=y[z+E]if F~=0 then B[C[F]]=E;C[F]=C[F]+1 end end;return{count=A,symbol=B}end;local G,H;local function I()if not G then local F={}for g=0,143 do F[g]=8 end;for g=144,255 do F[g]=9 end;for g=256,279 do F[g]=7 end;for g=280,287 do F[g]=8 end;G=x(F,288)local o={}for g=0,29 do o[g]=5 end;H=x(o,30)end;return G,H end;local function J(K)local L,M,N=1,0,0;local k,l={},0;local j,O,P={},"",0;local Q=8192;local function R()local S=d(k,"",1,l)j[#j+1]=S;O=O..S;P=P+l;l=0 end;local function T(U)local V=M;while N<U do local m=a(K,L)if not m then error("unexpected end of compressed data",0)end;L=L+1;V=V+m*q[N]N=N+8 end;M=c(V/q[U])N=N-U;return V%q[U]end;local function W(X)local A,B=X.count,X.symbol;local Y,Z,_=0,0,0;for D=1,15 do Y=Y+T(1)local n=A[D]if Y-n<Z then return B[_+Y-Z]end;_=_+n;Z=(Z+n)*2;Y=Y*2 end;error("invalid Huffman code",0)end;local function a0(a1,a2)while true do local E=W(a1)if E<256 then l=l+1;k[l]=w[E]if l==Q then R()end elseif E==256 then return else E=E-256;if not r[E]then error("invalid length symbol",0)end;local D=r[E]+T(s[E])local a3=W(a2)+1;if not t[a3]then error("invalid distance symbol",0)end;local a4=t[a3]+T(u[a3])if a4>P+l then error("distance too far back",0)end;for a5=1,D do l=l+1;local a6=l-a4;if a6>0 then k[l]=k[a6]else k[l]=w[a(O,P+a6)]end;if l==Q then R()end end end end end;local function a7()local a8,a9,aa=T(5)+257,T(5)+1,T(4)+4;local y={}for g=0,18 do y[g]=0 end;for g=1,aa do y[v[g]]=T(3)end;local ab=x(y,19)local ac=0;while ac<a8+a9 do local E=W(ab)if E<16 then y[ac]=E;ac=ac+1 else local ad,ae=0,0;if E==16 then ad=y[ac-1]ae=3+T(2)elseif E==17 then ae=3+T(3)else ae=11+T(7)end;for a5=1,ae do y[ac]=ad;ac=ac+1 end end end;return x(y,a8,0),x(y,a9,a8)end;local af;repeat af=T(1)local ag=T(2)if ag==0 then M,N=0,0;local D=a(K,L)+a(K,L+1)*256;L=L+4;for g=0,D-1 do l=l+1;k[l]=w[a(K,L+g)]if l==Q then R()end end;L=L+D elseif ag==1 then a0(I())elseif ag==2 then a0(a7())else error("invalid block type",0)end until af==1;if l>0 then j[#j+1]=d(k,"",1,l)end;return d(j)end;local function ah(S)local f,m=1,0;for g=1,#S do f=(f+a(S,g))%65521;m=(m+f)%65521 end;return m*65536+f end;local ai=_ENV or getfenv()local function aj(ak,al,am)local an,ao;if type(loadstring)=="function"and type(setfenv)=="function"then an,ao=loadstring(ak,"@"..al)if an then setfenv(an,am or ai)end else an,ao=load(ak,"@"..al,"t",am or ai)end;return an,ao end
local bootUI = {}
do
local logo = {
"LLLLLLLLLLLLLLLLLLLL",
"LWWWWLLLLLLLLLLLLLLL",
"LWGGGGGGGGGGGGGGGGGL",
"LGGGGGGGGGGGGGGGGGGL",
"LGGGKKKKGGGGKKKKGGGL",
"LGGGKKKKGGGGKKKKGGGL",
"LGGGKKKKGGGGKKKKGGGL",
"LGGGGGGGGGGGGGGGGGGL",
"LGGGGGGGGGGGGGGGGGGL",
"LGGGGGGGGGGKKKGGGGGL",
"LGGGGGGGGGGKKKGGGGGL",
"LGGGGGGGGGGGGGGGGGGL",
"LGGGGGGGGGGGGGGGGGGL",
"LGGGGGGGGGGGGGGGGGGL",
"LLLLLLLLLLLLLLLLLLLL",
}
local palette = {
["L"] = colors.lime,
["G"] = colors.green,
["K"] = colors.black,
["W"] = colors.white,
}
local exts = {
{ "S", colors.blue },
{ "G", colors.lightBlue },
{ "W", colors.cyan },
{ "V", colors.green },
{ "F", colors.orange },
{ "D", colors.purple },
{ "A", colors.red },
{ "N", colors.yellow },
}
local function readSoundLevel()
local lv = 5
if fs.exists("/.slimeos/prefs.tbl") and not fs.isDir("/.slimeos/prefs.tbl") then
local f = fs.open("/.slimeos/prefs.tbl", "r")
if f then
local s = f.readAll() or ""
f.close()
local n = tonumber(s:match("soundLevel%s*=%s*(%d+)"))
if n then lv = n end
end
end
return lv
end
function bootUI.chime()
local lv = readSoundLevel()
if lv <= 0 then return end
local vol = math.max(0.4, math.min(1.5, (lv / 7) * 1.4))
for _, name in ipairs(peripheral.getNames()) do
local ok, ptype = pcall(peripheral.getType, name)
if ok and ptype == "speaker" then
pcall(peripheral.call, name, "playNote", "bass", vol, 0)
pcall(peripheral.call, name, "playNote", "harp", vol, 12)
pcall(peripheral.call, name, "playNote", "pling", vol, 16)
pcall(peripheral.call, name, "playNote", "pling", vol, 19)
pcall(peripheral.call, name, "playNote", "chime", vol * 0.85, 24)
end
end
end
local function drawLogo(ox, oy)
for cy = 0, 4 do
for cx = 0, 9 do
local p, cnt = {}, {}
for py = 0, 2 do
for px = 0, 1 do
local ch = logo[cy * 3 + py + 1]:sub(cx * 2 + px + 1, cx * 2 + px + 1)
local col = palette[ch] or colors.lime
p[#p + 1] = col
cnt[col] = (cnt[col] or 0) + 1
end
end
local first, second
for i = 1, 6 do
local v = p[i]
if not first or cnt[v] > cnt[first] then
if v ~= first then second = first; first = v end
elseif v ~= first and (not second or cnt[v] > cnt[second]) then
second = v
end
end
for i = 1, 6 do
if p[i] ~= first and p[i] ~= second then p[i] = first end
end
local br, fg, z = p[6], p[6], 0
for i = 1, 5 do
if p[i] ~= br then fg = p[i]; z = z + q[i - 1] end
end
term.setCursorPos(ox + cx, oy + cy)
term.setTextColor(fg)
term.setBackgroundColor(br)
term.write(b(128 + z))
end
end
end
local function fillRect(x, y, w, h, bg, fg, ch)
term.setBackgroundColor(bg)
if fg then term.setTextColor(fg) end
local line = string.rep(ch or " ", w)
for row = 0, h - 1 do
term.setCursorPos(x, y + row)
term.write(line)
end
end
local drawnBg = false
local termW, termH = 51, 19
local cardX, cardY, cardW, cardH = 1, 1, 36, 12
function bootUI.draw(progress, status, extCount)
if not drawnBg then
termW, termH = term.getSize()
if term.setCursorBlink then term.setCursorBlink(false) end
cardW = math.min(termW - 2, 46)
cardH = math.min(termH - 2, 16)
cardX = math.max(1, c((termW - cardW) / 2) + 1)
cardY = math.max(1, c((termH - cardH) / 2) + 1)
drawnBg = true
fillRect(1, 1, termW, termH, colors.lightGray, colors.gray, " ")
fillRect(cardX + 1, cardY + 1, cardW, cardH, colors.gray)
fillRect(cardX, cardY, cardW, cardH, colors.white)
fillRect(cardX, cardY, cardW, 1, colors.blue, colors.white, " ")
local hdr = "SlimeOS 2.0"
if cardW >= #hdr + 4 then
term.setCursorPos(cardX + c((cardW - #hdr) / 2), cardY)
term.setTextColor(colors.white)
term.setBackgroundColor(colors.blue)
term.write(hdr)
end
if cardH >= 13 then
drawLogo(cardX + c((cardW - 10) / 2), cardY + 2)
end
local title = "Welcome to SlimeOS"
local ty = cardY + (cardH >= 13 and 8 or 3)
term.setCursorPos(cardX + math.max(1, c((cardW - #title) / 2)), ty)
term.setTextColor(colors.black)
term.setBackgroundColor(colors.white)
term.write(title)
if cardH >= 15 then
local sub = "Release 2.0"
term.setCursorPos(cardX + math.max(1, c((cardW - #sub) / 2)), ty + 1)
term.setTextColor(colors.gray)
term.write(sub)
end
end
local barW = math.max(10, cardW - 6)
local barX = cardX + c((cardW - barW) / 2)
local barY = cardY + cardH - 4
local pct = math.max(0, math.min(1, progress or 0))
local filled = c(barW * pct + 0.5)
term.setCursorPos(barX, barY)
if filled > 0 then
term.setBackgroundColor(colors.blue)
term.setTextColor(colors.lightBlue)
term.write(string.rep(" ", filled))
end
if filled < barW then
term.setBackgroundColor(colors.lightGray)
term.setTextColor(colors.gray)
term.write(string.rep(" ", barW - filled))
end
local st = tostring(status or "Starting Up..."):sub(1, cardW - 4)
term.setCursorPos(cardX + 1, barY + 1)
term.setBackgroundColor(colors.white)
term.setTextColor(colors.gray)
local leftPad = c(((cardW - 2) - #st) / 2)
term.write(string.rep(" ", leftPad) .. st .. string.rep(" ", math.max(0, (cardW - 2) - leftPad - #st)))
if extCount and extCount > 0 then
local shown = math.min(#exts, extCount)
local ey = (termH >= cardY + cardH + 2) and (termH - 1) or (cardY + cardH - 1)
for i = 1, shown do
local ex = cardX + 2 + (i - 1) * 3
if ex + 1 < cardX + cardW - 1 then
term.setCursorPos(ex, ey)
term.setBackgroundColor(exts[i][2])
term.setTextColor(colors.white)
term.write(" " .. exts[i][1])
end
end
end
end
end
local function ap()os.queueEvent("slimeos_boot")os.pullEvent("slimeos_boot")end
if fs.exists("/.slimeos/update/previous") and not fs.exists("/.slimeos/update/journal") then
pcall(fs.delete, "/.slimeos/update/previous")
end
local function isFloppyDir(dir)
dir = fs.combine("", dir or "")
if dir == "" then return false end
for _, name in ipairs(peripheral.getNames()) do
local ok, ptype = pcall(peripheral.getType, name)
if ok and ptype == "drive" then
local okMount, mount = pcall(disk.getMountPath, name)
if okMount and type(mount) == "string" and mount ~= "" then
mount = fs.combine("", mount)
if dir == mount or dir:sub(1, #mount + 1) == mount .. "/" then return true end
end
end
end
return false
end
local aq = shell.getRunningProgram() or "SlimeOS.lua"
local ar = fs.getDir(aq)
if isFloppyDir(ar) then
printError("SlimeOS Desktop can only start from the computer's drive, not from a floppy disk.")
printError("Install it on this computer with SlimeOS_Desktop_Installer.lua.")
return
end
bootUI.chime()
bootUI.draw(0.05, "Starting Up...", 0)
local as = loadfile
bootUI.draw(0.15, "Loading System...", 1)
local at=fs.combine(ar,"System Folder/System")local au,av=as(at,"t",_ENV or getfenv())if not au then error("Cannot load SlimeOS System pack: "..tostring(av),0)end;local aw,ax=pcall(au)au=nil;if type(collectgarbage)=="function"then collectgarbage("collect")end;if not aw or type(ax)~="table"then error("SlimeOS System pack is damaged: "..tostring(ax),0)end
bootUI.draw(0.25, "Loading Finder...", 2)
local ay=fs.combine(ar,"System Folder/Finder")local az,aA=as(ay,"t",_ENV or getfenv())if not az then error("Cannot load SlimeOS Finder: "..tostring(aA),0)end;local aB,aC=pcall(az)az=nil;if not aB or type(aC)~="table"then error("SlimeOS Finder is damaged: "..tostring(aC),0)end;for a5,aD in ipairs(aC)do ax[#ax+1]=aD end;aC=nil;local aE,aF={},0;for a5,aD in ipairs(ax)do if type(aD)~="table"or type(aD[1])~="string"or type(aD[2])~="number"or type(aD[3])~="number"or type(aD[4])~="string"or aE[aD[1]]then error("Invalid entry in SlimeOS System pack",0)end;aE[aD[1]]=aD;if aD[1]:match("^%.slimeos/lib/")then aF=aF+1 end end;if aF==0 then error("SlimeOS System pack has no libraries",0)end
local totalLibs=aF
local function aG(aD)if not aD or type(aD[4])~="string"then return nil,"Missing packed system component"end;local aH=aD[4]aD[4]=nil;local ak=J(h(aH))aH=nil;if#ak~=aD[2]or ah(ak)~=aD[3]then return nil,"Checksum mismatch: "..aD[1]end;return ak end
local aI=ai.loadfile or as;local aJ
aJ=function(aK,aL,am)
local aM=tostring(aK):gsub("^/+","")
local aN=aM:find("%.slimeos/lib/")
local aO=aN and aM:sub(aN)or nil
local aD=aO and aE[aO]
if aD and aD[4]then
local ak,aP=aG(aD)
if not ak then return nil,aP end
local an,ao=aj(ak,aK,am or ai)
ak=nil
if not an then return nil,ao end
aE[aO]=nil
aF=aF-1
local doneLibs=totalLibs-aF
local libLabel=aO:match("([^/]+)%.lua$")or"module"
bootUI.draw(0.25+0.70*(doneLibs/totalLibs),"Loading "..libLabel.."...",2+c(doneLibs/3))
if doneLibs%4==0 or aF<=0 then ap()end
if aF<=0 then
bootUI.draw(1,"Welcome to SlimeOS",8)
if type(sleep)=="function"then sleep(0.15)end
ai.loadfile=aI;ax=nil;aE=nil;aJ=nil
if type(collectgarbage)=="function"then collectgarbage("collect")end
end
return an
end
return as(aK,aL,am)
end
local aQ=aE["SlimeOS.lua"]local aR,aS=aG(aQ)if not aR then error(aS,0)end;local aT,aU=aj(aR,aq,ai)aR=nil;aE["SlimeOS.lua"]=nil;if not aT then error(aU,0)end;ai.loadfile=aJ;local aV,aW=xpcall(aT,debug.traceback)ai.loadfile=aI;if not aV then error(aW,0)end
]====]

local SYSTEM_PACK = [====[
-- SlimeOS System Release 2.0 build 81
return {
{".slimeos/lib/apps/calculator.lua", 5867, 3339725745, [==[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]==]},
{".slimeos/lib/apps/clipboard.lua", 941, 2956802678, [==[fVLBbpwwEP0Vy3sx2sEpG6mVWDmX5FCpH5BD24MBs3YxNhgD21b99xrwNihqIoE8+M3Me/MGbUuuEYcCSqhAQM0opXq9rEdTemUNupBE1aimpbaD+KJMRXCpVVdY7iqceCkMcsKPziBhqvNWLFnLvaStMqSic3qC+1OyIWqPyPQesg9J6O0E9+I5NLcz+d2Ek+1IwCuvBcOPLzfXrU2trXVk5ZDJ3Sk5ZvDzFSJTFZGZSZBMQeB+ZtnH5fzMPoETg/rFCy0QQzXXgwBrnhyf2c0B8gOaqF4zQf/pOgdbjPVIo/+b0IJhTT6rykuSQJNLoS7Sr25qajvGsBdXj9fircIybwfvlLkQTRcQWRdyDW9FiDCOKjroWQbZuQ6oC9HBosrGFgOz+TAWxIFbiIbA8s1sHEtZF3zIkAhTooD2Dy16DZl1ru7BbEgRNtOst02+KCI9dDBAabV1Ay00L5vbxyyVF0nP+uPaZnsXpk2Zj5vnV5LBfkdtWm4biuONbyWatEhPMbXJC+Vb3hEPI/CvmqrhSTnETYVrqyvhcDCssiX+/o7WjW/au/7itaoP082fiU2rq1FPlBbEJJTi8Oz8eXPIwxSlw3gsgtfTO8KifX+W4Bx/rMtf]==]},
{".slimeos/lib/apps/clock.lua", 4393, 3547871485, [==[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]==]},
{".slimeos/lib/apps/notepad.lua", 5525, 1761233744, [==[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]==]},
{".slimeos/lib/apps/scrapbook.lua", 3191, 4132973835, [==[pVZtb9o6FP4rVtCk5MZkBLStamumlr5t3dbpblf7ULhSIA7xCHbqmAZadb/9HttJCO3etNsPlJjnPM/xeU0mZlGGIjzFMxxjSoIgyMxRQjjLDqrvKz5TTHA0dz2WoDhIxGxVuE4xk1E+FWLheCqlHEmqVpIjyuPKMCXOp9HfRx+Pr64ux3zMrzhFs4zlOeNzlFOJ8mhO8ZgvaK7QlKqSAktBiwLEikBbXB9O0PVwgpBh1vACDv2PUaHoBHFamjOUSLEcc1T/jUBjKiIZA3Yk8g1wjFYKPk9oNjEW8MPriQWrlBVovmIx1YKnMVNoSfkKlUIuCqSEAEe+pJRmz//Jn5+Iku8juLjIssCxt2QkQUKiaSBpFH+Ophl1I0/I+/ThUfi+up49WeCMTINSMkUrPGY6sgtk4mhij2hWwMUIM/GsQguG5hGwicUC5zbejdLS5VhUYjm5f0jAvxvEuMuDwBlzx9ufLyM1S13Hvf53zCd/efowFoglnZtDIix3ft3J/XBCbqwvlk4Sx9F0BdChm4bn2SffEFiQIsVBmbKMdtRQIMOL5Dew3OGVB5pMu1+fqP1iNXVD8F1V34UfetWNJakJJFHGJfBW+qHfUY3Lkki4IXKCwCJ2tJSOHWrryeakCnDeqt4VuWfxmnTYsIcigIU6yz0skoT0MKRuWRCGi+iWkq84pVlOkggUH5okrIIojt3bKg0lgUilwTJaw/1WATB7Suc+YLygUrkMl1iJQknoDTDyDASAIAefhr/EPWw0jJMtnZhmpjPZtbGamFBYdkmX4pYCu5U0n9srUdfKhLjDPH27AyNIek1cWipz4a5BxRgbBUtmKfx1N/SedZgfGrMdv9tePyrUjetVkbdY7ZVzrpvRAXcMM+TzOeSzYxshDmbQZop+YTwWpXu/gP+kNYmwYiqjMHe2J2uyhzdkgEsyeIlTEvbxkvEvZNDT/y/gR0kLdqejZTOICwUCZIUFP5FRSWpn3Tt8VCXzGI/I0X7JYpW6Hj7aTymbp6pu7xMC1zraT1iWQa5DDGgMNYlnIhOyCKZZNFvUD9Aliu6Cwx+CM61yLqMNGCi6VsbAgRn5m/AXAD/5PehLv3NiyIe/S37c7RuD1780sFG6JduUo1T3VlP+dR0L6XxOKWpyiWBS02WuNmY36MmOCrGkSOtjW5OwXmaL7YoInErtlCzdW3wMRWqfz8ioO6iqXXeBLlcoiLpFe7hz2j3zPD3pzkmIz1Az2y7I6fW5bywm0HMXVnebEP8cX/wk1XVjganhqJupjiLuY2c86P2sWtrm/tlh5/QRQ+ifaY7wVxyNz6NuiF2nC2tB0tw99p6kbNfWxuEN4UK12raZPt/Mq8OWHGqiygY4FMypatbzZ43wtG3bUV0K1fO8pf20+HuG2yx4B79Bf8zzyvLAG8L/oekPDI1+xfgjGsgITJyRrt/2yHmLL1tD5y4ooc3ugrTb1yVwSUhok28h70hnYzbB2yGBfqzHtJnC22xth7zZoejtIRnUUBjy0CP1D0Py0n9nrgKYPfi6RYW2ki0Q/Bi1/Xj/o9qAIOjisKJ7bRNOvlcbAOS1qN6m3LMvPLXwe+vckIS92s3wRTUJguIx3Xvvidmr2qwf/sSsWrFa+xFBf9AQvKodbbC21ZHN7Cfz0thO7QfPJqI1dWxPf6iK4ZJu2ni9fdGakAXdQOHQRH03aTVA6sraTdguYJXXv37PiaeEsG9528L6Gtr3rGqLbxd9daDkyjw/eK3D+X8=]==]},
{".slimeos/lib/apps/settings.lua", 6350, 1648405450, [==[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]==]},
{".slimeos/lib/apps/slimepaint.lua", 25440, 684815139, [==[xTxpc9s4st/1K/DkTRU5phVLvp3jbXw7h+34yOX1pECJsjSmjpCSJSU789tfHwAIkJSdzG7Vq4piEOhuNK5Gd6OBeNCUsZCBCAPRDEQrEJF4IWq1WqU97jdH3UFfNGuDYdS/iLu96Ex2+yPPr3TbkNseNMepV02xYIgF1UBoJK/tiyQajZO+6A9Gol1LR3IU1brpURQPRdRv+WLUifoaBjKQZlibiOdiZVUMEkh3IF3fIriKrMk4SkZeNWMDarO+RD+KWqmQIpbJbZSItJlEQN+TIxFHMh0B1Wl9y69V/QrXWcE6Y2r9LbQYqlZfHfjqyVGn1pNTr94IiJMlUfdVeRfK6yr9B6QbKj0EDkcj7L0fleYgHiRpLYxl8w76lb9uEzkzH3H3tjM6tHMmne4oCjRqErVMySCR/dvIfM6iOB5MLEq9DO0WW22KmjPZd2vciccZoRA/NOZwnAzjrKwnb6P+SJrvYbeftSRMBpN+UPlTtXw0OIqmMPbJoAcJ7IA/A/hV2jCM3RZmLAeiviZaA4UAZLDjxO9YrLsd4dJR0u3fwsxKYAS86pMpDDKA+BWq4hrwbgCqM62ouq47U8yAfGs472gIht1pFKfMDIDLXqQ/muPkAL9xHIPKMJYzqBM+2jJOI844iaYjYrvSxY74aKWPOA1EEuigg26MdPrd2GS9G4z7o1zeXje9O27pzFY3Gc2yCkcD6o4qLLJmN64Ct7e72M/csGweVcJ8vpoyrUTeatoj4Hy/P0pmOiON4ojXscoY91sD1RMwyXQS1+cYe6h6HsnWrKpzrvqjbsxNHkKfD03L9ODHgejlOXX4U3B9GpUfMJxYCXMFoytgwYYRtf9i/201UHPDmsACuNNouotstLP9kzwaLgkbLUzGaYewMrSd84s8Gi8sGzFKZBolbn37RUToRxsr7vYjri3DentcwqVakDZuorvFwr0WN3ncMIfW7saxQs3QFh5FG9zLOF+bJ/w8GkmVfHUKN8P75+N44bh5F+WG/eC4MOxK+NiY6RBkZW4IL87O85gsxZwp04Uqc0N4tvsmj8gy1kbElZTvm8tPl3lEmuOIpxcErqjqq53dvf2Dw6Pj12/evjs5PXt/fnF59eHjp89fluuNldW19Y3NrVrwP/+7tLj9VFT1DoKYjTBqrYcyWtlqrKyH69HGltyA3+rK1nq4BmUbq1sb9ca6XAtla3WrsbHWjlpr7XarEa5LwFtthBsh/G2tbG5GANtYC9fb8AP4dmtNSvgBUgNoQn6jubWxDun1xma0FsLH1ibUK+VGY6vRkFI2ZDNaXl5uLC/XVxurmw2AayzXm8vLa63l5dU6NEWuQvmyboBRGb55iV+5qxmhMhqwZPcS3Nqr1axQy5cBLHYgcuf5YlGsWNLc0Ew92PM6I70Nj0lw0R5zT5IcynCHGV/f32RFUy6aQInAkmu9X2RDh1XhT6ki47K6p95M1/u9UO/CDOv97tQ70UWYC3Vj6fUEAWYqlav2e1m1r7wdXe1uIPYAe6cWDpJWlMRRCspOvwUZE+xSD/8uiYYflIF0FEiHQHSVSDLIVJ31QOxC+YZv5a1hrYRTwt1+xt3XAP8dBgJ3R+IatLm7mt48YftgNU5nBboQ4RENSsyGnXqYU6KnHQfiNZQXiWBth+KlOMZ2HkHiNVdnDZJp0mukjQOma+Rxs78Ayx1GgwwcHBIyNc9g0MjSvshabb6ofMLhL+ujXCUVq4Nc3rHuhbuaVml034osS/wwHIg/n0Ha1nic6vNLLBoRnEc616/VI7g5VlWZEq17sNv3DEVW7Hx74HXRdUbmBgWFq8GUMf7GQ0Ko2Vwv8F+QInXs+amnK/Ar0P2wN2iAlwI1UjGSYRzBDt4b3EceF4Gy6qvmGA0J0lptGyXjqIyJtyig7gPxzq+8A7B3OI905XrN3YuXOAa4LO/F8xdi4R2lJ1n2hLNh6pTVceK9A2lG1cCcojHKquXxeWfPOuShdPLl6J5ldN8r0u9zQ/geaRkr6BxKUeIQRDseDBLPe09mkniK8oKhLgDq/gEoXGOXAHMRAOiioCJcXph/BfnnAVSU5XPzrwJxyTw+NJc/ICjIiE+B+ByIL1m7GK4FBks61U2UYep9hko+gvD7CGbnZxqKOrZ4Sdt6LTDVUhz/JYPyBVA+AconQPlSghIlqKyDBbQI2Gr64ezBJp5l/L3PBpOEJdf+CZNfeEzDJJJ3Imtl1CD76TesAdHgGyZQa8bQXC3+j/U+Q6LwW8T2KkMb4J8TY0X46TOsGX6L2NoHOliuYQvQeDluuT1tdTMMoNwwEwnWP8B9tncY+tazBYA3bWCg+MUGpm/kn2vFDmJlm8V9YcjrihdrJ3GRSWXGIbPyjCrt7iHMnJqbE56b0DTeC0rRGQ4ATQrgmRqQMymgShXll7bd9XMbQEp4SQM4n+gqkxvmexNnr4cLSm7QAgyEh8tObtKXgkwAksxH0+3LNdADPGB+SZzzwg0KhZtQeOGs/VEncYksb8KIAITJ4pp8/yf6WNmQgNCnRqDoaU6xPiTioYxpzuhzppcrmdtTWCN9XH+ABqlZyWBxV+GKA5TnKIbLhwNs9bK+txFVmmT5EnXAb7BKHx3deQus7bmSHj1pLO2L3jPGJT+A2XPUOKBDDM12ecs7A/WByuRNYg6xP6D30ZmyAJj1mwD/6qKYdn/qd5DlvwEs9DGYzrq8B6h9Vp6WK7pi5alhOSh7tNHhSOnhlbjVyvha9m4qEp0K8N+i8bVJNI88gKEqn3CVpvCbnmtql9FwTwHOJ0DiB/7DNPQAkHuphgz4k99uriFniZSGF7p7qF/ypdiGZ8gm8q60DK5NS1cAfY7subQXH6S9+BDtRYv2N5dtYgoIlJO2SueyDYxmtJ/jiGfEFx8kvvgY8UVNHH/fvCp4y2JwlVTBvwyVlBoVMskWikydvURuoc5BskGOlH0lU2v6oEko0+10HILbF9BH/vZ4OIwSz1BAITPYbnf7LU+OaX/A7dhHAaqyq/9bzfI12oRM2P64FwKxIVdwD7N+FbpvJRCcBqFYX2dZJpXZuaZlmZxxxoraL6yZCsSfkivUAw/pEkzwqV5TKzg4IB5hrjdwAGzBBH2xiFSXkOo9pqecLggX6jUCX50raL57Wttn56DR9WHMTsBwhsyqbwsIVoxR1yYFuUTXttT6Eg3bL1Hrcwo2VH1F9ZZy/MpwzBp6jmPMzHP8mHUwn2Ok9nMcn0dzOd7x5K5fkbu2NwS+2B2yfYtzqvr7k3QRjzVMBnz/gzNofe7SvlN15DUanVl9MYnQ3W3wY9K8V7tGPNiGKdfsAMVavz38B/QNLvJikcQiS21gP3hmtaHwYdwqQpPqgalhlZsGVSvOa9e/P6ndaPZxxQMt2+PRBo/PoBeC+uZVAQh7p6zf9rJ+K2BoZxIuMfA/yH3R7YsunEUlqQfrvjvsgAM3roHYOkHmPd+3pMUBIBwC1SF8xTnwy9kwQnrc7QcsEQ+p91tJ9z5yVCt5BKDHhlILfP21jkz3JB6faBpHTOPYQQR7Xr5xEaFyOkA4AwmRYb8m7BFw5ck3PvHBU4j1DyDyl5kYFSKZ76s3agaR8CLJ+QYXAdGCJAxP9anbqrdqlqO2gBVr9o73mAE9RC4WyqaTQpOO97K2vFNbCNIH0JwfTL4ByLcIXaoilc2Q02yG0Cpju9s+oFHTRC0GgLAXEJ/CgF+/P4JzQynaiNGH+VI1+yKtO5ckdrvJ4SMfuxuoFcgQT18kQmOUQ0G3nMlSh0R/sSOJxvWtg8MAan3muD+IB8PhTLDMaiHhJIKTrGbUqonzqNuHYwziUKTonMFxATEEH/dgkXa6qQA3OdCLatVcN8sznkwwiHvdxDTmzJ5wChLMWHluhh5womk3HcEeLs+yvn9f2ve7sk+lzSY6LZHNVpSOun1JI9wexODPNMNBkOdO1Wg4XNpV9+RdBPy6dV+U1Z0J48syf0KzM+7f8cmhnngkCC8HF9h3Odm47KuJoXLQk2j5yEhQtY9bdFhqySqbpC2iroq+ZsDLyj8UHc7tRHmc5QfWuPnklLIhg5yb1WXuS3nFvk/e7pqDfhMOXeUHlsPc8OsF1QFqw3RBwRNT/Vff2fAk2N8SHQhRbZKAwwkXC8yawMVkooT9FxLIxuhj2RgBQWRbzRKatLhKq5nP0TqLlbsVd5UF+RWUrctsB6eacAvHMVAqKk973DoQ2PjN5/n/5OecILIlDvBPgRB6VWAxZkJGN1Urq3RpnBycKZGE6NCeVtW20b7w8sQIDermamIJui8PLTZwKbWsblTGP+m68ksNS1/BWoL2fMGTmTSCJJfC/2qT/1cCg6fmgMnSGfZyeQv7EDuMf/yplgH6bXAJeEgUtx8monQRr7bkY4bSlwkYN52/tFfGUL1esGpQsxTWBJrrmgM0VssRbiptsFnaxmbBeowAUO5ii7y2vBbmUGM9NO9UzgB8q6fbYOO0OcgATGSlwQAnOamg8KAbNDsxyhlig3m/UUphoVrlH6VKjM+lPUIhERudCSI57CpjrAp4c1CA0wWAy8QjjEgbI3XI2wn0dWqCTvV6Q+VyumwGHvfBdQKnrDC3n54cvILtqBf1U1hDadXRZWUrah1koRs/00uWHyT1uI99V4DGtoOJc1hkKtywjtMF80hXAhIT39andehJCDNGG8PavWGXuXtJ1pTrBadh2lq+VedB5nDFhnIPVuqlhyZ1PCvJRbOUH7hxt1T0YQcbOPjXNnA4hidQhs5/VcSegrD6mzI2bHjhihYt4ap4UaLp4ZHyCPwMbJZAn+i4lR+gYKjWhWC2j9i4CVfYmwdMsTbtlSmPFJK2CrKrjKm1zNIyI0NKqDrcU+vDDMFzZcuztQr6FyjyvrNIrGUQrmeKeGalEKeW0YLOC1slCjcgcG2zzLxBSFiDQ1B6QOHl3SLcUOcMWBegWQsdGwXZlnFtMOdyvAV1S/QK1RTsHhpNlj0abmmCoZxPJhRlWrc1Y5xCGiI7PlCTgbDGEFocRqY3wi0eCciEU+8wDMywBSWnyxnXTeZaEVmvAa9nAOFjx5xhS/EQpaxfvnlGzQyjbJaHtqYZtilCSi0x2Clh748muJv24Y/A5Sho6UBwJubyhOVsVFowD1UjO0+8ShU0lshUlxGzVT0LdO55BINE2QmnVP77cZdyv+FfOOmFYJf9VnekuSQ3DRSTm8iQ4jxyxKi8JcxY0l+7EJZJukKTEioXdgbFQrevWMDqLoaoS+oKD+LuUBwNku53BGzD11TjU9EHRQJLZhlHFKMqdg6XXh4cMm8ctZoDAK3HKoWRLuf/FTj6SSBTTbLVyho2AGUlK2qNh7poD+TryCmLDPUzkNzgCbwYDYZUhJJctZ5iZlXbLzFY8HDcbRGBDpQoIG2ehLcEir5WAsGRolBZ6kJMHTGShgc3w05BonW9SRdCR1HWonhgEUnz0JIxuagPwPDL4jjmBAyU7Gk/s3mpaJG/tXUF4vFtC4MbzX9luxcsSkHcVM2hkLOFUAfBPsWfeRheoQRDMSS2dLPFN5y9hHj2At4NV8oZYfSH0j5MZDSu9/0kGeCqysTNna/0NmQf2SIOlI+4wBqKCNMAlZFvgpIZDIZbn1usZccvtPHzz7YRxd9jbeQ9lazEVmk7WYwRI002bT7CljiY8AR2YXmBcVM7haayxGOn2/eSjshKXxVKldijYg5fsRZO2SZU9D9DS0mKcjsd6lp6GvK2CmyqyinCdgyUGyDF2m0x4skJLcHN2Q4DzseeVKyTIJbzJYwraf4o38pcxTj4ZOLy5rakEMfFxy4JHbuQyQBEoDlkCl0neLA80Up5LodBJjd2Q3DDGYIye1TakpnVEiVi8XqB4a8QocbMAZBmzmmX+WhjJN+9ZrMsO7B7JM/sh2pxrqq9ENVcJ4s2wFwjBqBS9ZtUs4pJx+pU2Lq23sDLge6xIrWf8JF9zTnIkJivp6vrCitzfrGZlk3TgVLcsjxkP+9X/lbCKx91KNUAeg6VA9IzTVZx3EkXoB5je5ydr14W+GZtfIvId+l69ysmGs+F90vOnbiQDCoLWDn14Y/xURaYJe3kV5i1jsx+iUVSi1p/j8cozrYT5yjK5twc1xU5L2X0v9CPiFJn15KAeKXS3UYpcg+wbys+yoTkb1WiLqM4EdLLtZU1qD1DpXl6xh88Q1GTHJr5iayiyqoqb8OqGlXdk+IQRZO5wPVrl7x+5oKX2vUpdKRSvTw9fXsB4oour8CWhk7/pgTHUIoHE2MwnCQF28BNlOr1jbigvQ/CAyIpvP2LXUH7Z/oMekzAuEOrfYR8Ks7oiggE7S8sLIgdvPgBaa8+nELTo6gD/USA0ynoEXi5Q3iNKYhaIZaWlsRburlRwRsXYmcwhVy4RCFU2EI4mGIZ3I8Qp+C/Aqr/9HUZX4aoVD9QBt4ZqP1WExd4aQHSZ+IMbiHwZohQr8QljOk2tKGLt2VGdNq4f3K5f67aJvtNXGAIi7/d07en5xfi1cmeuDg6Pb/cvbq8wPy3UXu0REREOkHH6bY4OBT/Fud4s4QLtsHgQdAvAs00AbGFaJoJcSJQjxWnglQqCEcj9REiLdnYq5D9AHOUzdp2d5Sy0gtDBcNTF7u7cOHtFjvLGBI9O3Qv5Hj0QKxuGndN3wXoMEB9wwBQqK1Qc4hXZSBu40Eo43dRf8zuLus7EIN2O6XgpuXMoBlWwiE5H+AKIMxJpdz9qNyhiwT1XGsuV8hVRJdJsquEZCAFlWlZDLMKL+LmhT2OeCOZF1RQkjSCCu5GYS+o4HIK4ZoctPaj3fIV8PgCJhUc2QV1LOj7eC8r7X5HoZZdEqPlhQQHQWXQ32NPvFmIsF+G33JXBcJv25NuawRaKxZudyKcFLCsIY1hb9gi+MeXAKoCb/JAE0uK66q459wbJED0oHkNBrH6b0k4VmoeUQ1TkuteddFAlaZO7CDs7SA3oMPhWkk4qJlRb3nmK0BHepj6TnxQaJ2WheTsi68zfIiaGVE0XOgc3oYYRxRScNzPSylSnBindLWa7qpjYBJvpSEwDZU5evOYHI5xvsBcF8XSnp87pAxRJapenT3dO/14QtGmnSiKt/ES7ACk0b8FCBWUNmDqVO0B3nMGOC5eTnVGGaDD+0dusxJnOEMvuGprjrJDYTJ3/KGcRMLq3CGGXgsnNM6lM8PU/SaaFSqW93xwTSG3d9EsrYFQ6Cuvp1WdXVldb+UW1nhYxLG5yfLpynCRQJQ25ZDtYDHH/Cz6D3NecRC61ElwajJ+pS1C01502oADZyfvvsns3lzF4dDPXUpxZa45+g5RJG5qDT2cWRp6eGsdv4TfnfOa8JUN2L4OZzf6YC98dc1RkehY4479fr0A+PokD+6k6K1A8KleAQKc+nTRD2XPNqlpQLVxkzn4qY4/RWnzMCLMbq2hqm4PItGvTHSmT4GsS49CFZGOiIsIeyicBmSSLED+Im5xYPz2sCOB6z8rIYNAiSovPVLY8cJvdhxkCAs13KPhNCdv91nipS3iC5qXdO7gydQKiEHLFqMoMXz1pbVnKMdLmoVU1t1lZ4Eq+1g5YVDJlRQMoQZUSRC7LVrG7bE4m3crJdxXUgP2tn1eH3zxylJ6XYUacyxF+eULYenQlrY9V6fWgeZku1o2wBNL9yfRYCwKgLUDIHhDdZ2ialVAxFmIEWergQm2/1tnHGN1wFWdv5fbey64YgwLr2nSntA+fZYMttX8DfF/T9tDZEuI36r66IvndkXNSa4rfJ17uKC0vnR0ST15V8vupRP1y324SUvhT9YQPBfurVB2E6hLpHR+hlutjun1NUNmVi5A82i94T3GBa57SWz5xDB9zntDQTGtCCL6Ju+LdFIw98kGjaZGAfHWdQdZapNxjbiga6WgoQHNmFEq1vWnm+qcXgcfoNZ88CpVJm77WtKy0gF9vOfoOu94dOgJAriAUevqeTw6oGcx3pW69byLmrpc1jPXPXaK8HQPP/MCErozZ0kFCzCGWvcBVBsgLd+ebgrsokZy1wZyBQc8wYGhR9hlK/r1Cb6ubcWF8jMd1m41RIFMqIvCw6uP+oZBA6OwzfMepN0DiG0GGGC694IHtLN8D/dkgj5ur8k9bOYCr4MDPlnOSkO7dIdLq+aGeI8GRUOXOFud7HFUzL1VOmQOFh/0KAPG+/uFbHXJvpCPk5AY75F81yM4hDEYzgLuCb1P9nAInWB1NSFP7BssJO1J92ZZgEk4U47uu2C8Wlk0f//K3pVQHvuTXIg3XFkLTwIbyXxM6yY5y5LTRpabJZu8QNVml5dtC1YGpcxWqBkKT4CVRLGSwU7dz5n7iSlHlFBsT+YOPco5Qw/zz614+qIoVE+MhifsDfULjnq9RMMDutVDFwtg51qku5yuzGoO4tw4UpdkRxW2sDmlsTVl8+4Ihqc0HPjHuWrm5M+7MwilMwaa5ZGz/NJLfB5qMdZ2hHc66O6FDtfQE7rQLRecphNi+22dwksf/lwSdIHuJ2noni5cm8NG3P9KI86LY1v99681gq4F/g0ajudxnkk6R41pvyUvIvhrt5+0nj4BH+e2ejIo09gCx7jMlDfDPVu0SOoRrUDVOVXyf4FqRxVQEWpPWe96XsawgWHNBOFePga3ynCL4K91QEkcu6BbDLo3Hs414C3o+ooCj2KHMGkPDuAGAebcyxSbQBsSOpq1wmKDuI+p2Dt/5viBYD89fE9aU3fwiqeelha0wJjEmU4+ppqxucABYLYkOrNFhlKxzHxpbPIRIqGxCIdB8Y0S/f4BxyDSCs8st6BGOreRVhykPYYmh4ERve+Vj+hc/T0LUGHUMrfggbnV3hqFjZguluvesyHmevjUMjesBKYzazqSzomc4/N5jFg+pgAJPodAx3KW9xPV8FKp4hWY7bwg6ZXDr1is4YBpixUGGnRB/+G14VBaxZgZdMW/OH0j0HH2Ype88fl+LzjhMqv1Qlmt8EpBeOU/ECzDJbgro+p8ic4vxckVTkl9VdUY/Bhfe1iw/I9K74OpTyReyuQHm0n4fcyzk2uFCsmY6Ej2hy8iK5UjpPcMGvrEVyu3ZMvp42JWoZQBop9rshcrZbUK8QfkPmL6+mGS7IE0hUP+okzlzvL5PPyMvrITXIsP9VJVdvLt3sYuItBzUdrFYL/C9oN8QoCLH/fGK1WtKn+WS0YrsMbctR45cPOSEjjn8QEr3zwTkIO1nglQejbyqx6ku1Ma8rSu+K9zA6YN9d3gb62P6wObZvZInWqiFToAlUx2eXJYvKh31krmCV4Yz/UQvQSWPc7wlfXd+mqm8KLV1zJPGMBm1Br0vCVY2ataI3TysIIWvhSgXurA1Ixu9Ku41xMviw+d0CMZfOkWnwRRDbI8qNjgMxuDpk2xtdRYCpavZ2SUh3LeWMTwlOUn7n5MfuYR0D2uO/fPuaLpc+miVvWVL2UlD8APbwmoehYoC10KZUZg2WVHfmbBGbPNmm2ufcXNui+++yQj6gEEI09G9PhkWP7/mQwyUsahOxs+WCgAQoNoUp+Nmzd6eIoY4nyvu0BH91/ZuH/59XG3e/2/NBOAU2cW5AfTNt5zIZ0shQAaLcCZSqNB50ojmPp4h4sws9gHkt9r7iDwelIEFS0zDlY/O+tRPz+18zfPlwUfkDZqy+p8ucunxn/wqfEtHxp3zJnxrTkk7pSeClsvvSnpaw6K76xz4nAfP3YpUKBwImcpAHltuTgp1NkyntXlXpnDLH6KjlP8GN0cwI4BVE/S4V5+xY8ckGviEl33pJfr7+f4PS9o030fh7HrFuYKp68wv6HTOUcdvT5Cs5eUrv61HNxoxUJJYcoDF+kz8c3LOaPtrtJslDZo02kQLiM13dtZJF2mx5QG2OEMn0gV3FOQlo4T1PQG5do1l3XIC7HlvBmET91MSY+jRU3uUHSSWiQXFXrDeR2M1T/lar1mOqSw6ddmHlTeEKiguVEmR+kpPHaRHuKrdWxpHHDa6RNnLJzx/s+cCHOdAtzjUFlbva5VFiOHpt4zodlU8WIaa1H3ybzouhLMlwpz1RpjytAXe1RAP0cnPkRhK0+hXs+TwJjBh0jUVwo01go0wKJ6kMZGnkZjOU+DIussItqbVGLaqMiAPRbjZRLQUlVUPa6upFc2koHLA2l0NfxpSu7uK6zTfNtU4xsGj8cwlDo0vrJ9RAWVuREH9m042MtQjlXZvI1tO8hCDsGNkg7hHQHlPPxa06fqXx1De6lRGuxAbyrgcUaWB8/onMkWv7Zgt2CFXvQgwuxcCHQdOa6t6wNyxQox5vsW/HDCZ32/Wr0OMedCQeHun33DIPNeFG4cyBXfz79cYa4s5s4EbIG67J6FVsp6y0SKNpfd4wN85fIZPpCU6TEAMqX/Z/R//oxA3Y/PvQlOo44BiNVH4lPmoP7ShNGNeKH5cyZMee/N4abkYEEULkXwxkFP8eAz5tm9EJfudzUPrFsbVql6R9G+tWFP4JwcwmtRZXBpDk5fvCkADnKA7sUhC/Dbfxo2BEpgRya5yEE5LhErHKpsu0DB47TJ987lWD8Z9Pv1k8mToXj69cnSjX45yHXEWWKJv/Hpr7E9KoW1wlXnztCei9U5ldsV55BeFLOs6jN5vovd6QQ/C1vlFzrk6m5+xJUwEVdEnN5GxsT/AQ==]==]},
{".slimeos/lib/document.lua", 11567, 2337690180, [==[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]==]},
{".slimeos/lib/gfx.lua", 16448, 1121239055, [==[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]==]},
{".slimeos/lib/menudata.lua", 1823, 3693114202, [==[hVTBjtsgEP0V5HMUtVW1ag8+pMluFVXaRvXuquqhErYnCg0BBDheN8q/dww2kMar+GDxhvcGeDPAZUU5ofnpxOo8o0pxyGaclsDzjLgvm73mH2ZtfjdjFg4GmbSySC1lY7OZhVcEix6Qpx2QByZq0PP5PDvPTgZUbnUDOHSaistqP2qWDoQpyqswg+OGUyt1nJbCaskDw0OyoQJ4INVwZBWYkbTycNiLY5jONKqmFkZO0Rk8FHl2wZQppAVF65H3iBBXq2OmSlNVShmOU4TAxME1GEt1sOvHAEOyXWNr2YqQCzFZ9YHzGTl9ZbYsLcwDIleYT9eFkQpCou9uLABqM0yMS0LNwnbu3XhgmcRQAa1fdzABWrdy4OJ8v/QFX3Ks/4ViiLyhMfQYq+HGe+jy7HcRFP1Wk1aoG8VZldRwFQNeugpS5AYdE1s5Sr6CJWuHvWI9bZJqbEljx26wKl8cHshWU7N7o9ENJI1uomcti/kdjXJ+wSSLPjDBVpqJULONBwPNT01sBP5AFevsgT/yffTXhUOn+c4YO63vDddp7z9et1oj6mDpsxv73L+Sah9BTzoUH49lEzb1Mwgrqbrk9iMIV78fe/pymq6oid2x8cALXqKAs9ga2PNoQVKIwgV8JbxyMXUIs5OtSxTurWzJEgOlpLqOlh4ZtNHSF0T+VX13bamn9n/sWHz1xtRlR9YODvvfunc2nCCVCXqARPbo4G1Z+iyibOXgbZlhf1NZ4eBt2R6nEtk3B/+TjfYZBRWjPDpY+IA38Q5N/HxpYsWBikbFa4UQ3/j4+B2U7fzlHa9GHyFP/j7jp8E2WhD6Dw==]==]},
{".slimeos/lib/store.lua", 3401, 581477487, [==[vVfbjts2EP0Vgk82wOoDEuhhs5fsZtdOUaToMyWN1vRKlEJS9nqL5ts7JCWaujhNESBvssQ5M3PmzHBcNTmvCE///qdyT1kqRfW+7GRuRCMJTzSYW6Uadc9lUYFa5essNacW8CFN6XCQ4leSk0YRNCcgixhCQdsoj7IqGKxFSTJidiBJiy6rVcbsWzSaGoLUnYIbgWbWqEhtcNYJPlHqEBSYTkliVAfOGo/JxpBSJ/AqtNFoGXnC1zV/sYissA7f9+b4XmjvZxY7L+5EBfjFE1SmRZLQRFeihkb/lvH8pWvpglvLyPl36cPwGM9sl54Dag7ASuYytBjPJE4ME2b0D8jxkDqRkmMoxTtCk8Q02ighn1e7wJwHFwxShG1akMg2VXQAFjNgQC7pNZf2q02UlAhPz1D7VDgCrjDSNR6lIsmrRsNq3YPsI7+BtBd0u2eVdeuEUqy/pdQHS5dqV/JKA6MP8sAr4WMgLTc72tfTgewjkAVjWyJScMNJ3WlDMiAGXo2VSnYyoH1OqdUOPdpiVYh2dKJ1T9kS5p+ovtYqFwpyVMIAqZsChqgWSj1IaAErkNxWPAfCSSEU5KZRp4ju2tbtGUwQvDWJu6D+DnSOhcIQy6YqQI0VUq/PPuRYvqZu6fd0PSlts2rXo9zbSXcVUIEB1sbNNW6Mdr0gma/42r9STAf1tqxKXXGQX6oyFE+kZjVTs47UjN0iypMrm8FTE10b1vX9pwZ99+4P7Bi+OKkP7szMXaC3W0eD53D53DEmpbPBzrXUj4lLU+x/j49eI78rOIim00TzAxAJUGg84YfK4jRBqx6vGWJaVl0FXBGOyqgKD94LZ5hJAUX+CIqQeVO3VkLYvzX2HrdDb1w8xV6DQqQfM3M9ePzXSBF9f1yEPbG3UHnX7Wz/X5o4eZc2t3Faf7lpsTSs3xa0Mre/tl4W7Y9R91yxD+lXtEW0q3AzXn1L95dgv4xy9z0icu46cMnZB0tf3kjsIENqoWtu8h2NIrhOY4ViHNckkukNu53ItGDlwN3Nxdx9uVrVGByQ9hQ+9+q1YY9DvJ1cfnfs48SnPLfGXRzdPd5CLuLpPW1//2TzITYJLYc0a8uwgpoLqQk3NoMSh+2le/wiKWhu0LMjRcJxgY+P6yS5j/h4YJ9QIy6+h6CRh6CR6dwelpyL5PxaIqZ3vLR3xg9J99OydAdyzlKdMlDGQzpsldFC6GaD3wjdluPJeGRPuHZ5sBcW9h9LxePCYApxPsXuEGK+OvPiC8+i/XOTjpbS3slmeu1EGnhk2z4yuxN1RlQ66aRGCnHfegO2sSCPrtRu1draxd5Yp6OtaBuXZGHLd8T0sbIt+xyY2cy8n31vJyx5G0gDQZvhwGd/YP5vYiYUiHK3VRnXLAA+kaHTL0FbDcWjnC4Vq//J/wU=]==]},
{".slimeos/lib/system.lua", 2159, 1185149454, [==[lVbbbuM2EP0VwUABaktzbWeNLRDTQGLnUqDbl2zRhyA1KJGyCNOkQNG3NZxv3yElWbLTPvQhljjXM2dmqCiTMhUxnFBCiAqHbKNTJ42OUsSxwFkss4hPRORyoSMr3MbqSERC81uvmGYXiiwo6gMPhyrqIlH0eMqMjRaSDvBwHHET1aotHf2zkLdg8rrYvtHUKGNL4sy9kg4ttnEb5YxtifK4zuLd8jdje4Nea6jpkTPH4NdsEiVmSqarl0IITgdkjEuz0fwPsRWKjnHKIBCk0is6wjumVMEKYekwvM88lgZRemD6dDpj0CS4zoViB1SjQcch9hkGZDQ+xa+aeBSkTQE4I9AHYjqBlGEcxRV0QxNiBePfGQBHzNNvKo49ewXmkdRRwaQtkYmBRNAXlPauC+15Y5C3tTaSFk0jOVfdFYTSG4FYF+7waBQX9hvjohFvrPpdlw6shX2BpJA2IK3qfi3eaJiB5u8WKMtFuvq7yYdiTUq2FSi+IuTarKJGclozekbsh9AdCoEkj99pT2/WSVWG5JNhFJ7T36rnL8N3Oog6+Ein281Ah1gddWChE/na/cOAnGvtVFOVWM9rQnZWOlG3F1exrutfCvdyKJ1Yh/hl43zkolzdL5t8Si5z6ORGYC9/XHZx4J3UreUuh5Re1BoliqUrnDB7Fe/JsoMXX1s66ZT4t9xB0bUGGUtTod2FyGRZa7T0SVJlyo6jFRwrszStpNjYQolTu9Y7elyzPf2KM8XK/C/tpILLJBy+yzX0UUuFy2LVPO8c7Q8H7cruiPKb0MwTp85UfW1a3m5LDDMzbm6yFK2Zy0mmjLGI/wobHOMB3hEAc9m5HSmFC/6Ixx9i0v8TpxBs5Uff7z+0FBCvUNz3CihrOqoGuT7S1qKqbI8PtIAXhWC6ZZELyxTJpOa4VwfuxcGX7iMGA3uofkkBd9mfxolaCBwAk907PThFV1gTIQr0o059R69YPtC76SAE7FRVRfYbp42DTHU1nb62JQFPo9taV7UZdHDrWBdOyF+2zXa1s3JPbz7dfQ7c1pJ9TUlbJu4l0vXwPf7hSx2O4hrPvsJTnz565cwWXbeLXsDEXVx6HaIKpoWqxmOG5/gBP9YcPeFnOiO7/gjPSN4f1YDDjfQ0ufni0zxP4KPZwHr0fKKHdxpU8+nwJr74DDNVVt9oTud9+Nz4Y+Pma0LzCR2Hw8OUjqqXCX3uD/8zzNc+euh/CVPaGXL/P0IzwE0LnN2I7sikeIn9PsKV9BM=]==]},
{".slimeos/lib/vfs.lua", 7827, 2130012789, [==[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]==]},
{".slimeos/lib/wm.lua", 6394, 85684605, [==[tVgLT9vIFv4rUaqV7HriJSa0UO5UAlpKS1voY0tbhKqJM0kMjh1shzxQ+9v3O/Nw7ATo3tW9UmnsM2fO+ea8x3EairghWJeFrMck67MBG7KIXXLf92O12J8kYRGlSePKidmIJa4mpzz0w0mWnY8uRNJrlC/n8UXUbyRp0UgbxVAmjUwWkyxpyKS3SwvPN9uafqnE5UUWJQM/HIrMaW/ttJI/NgOXhWmcZrkfR4NhsR9PpCV08ezKOJd37Q62vcStcq6JcQFCAVk5WaaFscKcbcJjL2+1DdsNH3kF3vpp1phipc0mrXajl8IgU2zbdOn3hnW2SbzimmFHm91YrpjNWNAG2wQPnUCxaWMGm4o6Yh16iCFlS1PwoMVpCHN+O42SXjrN+e1PlshZ8brH20wA/o18kYkBT6LYvH6UebSQRPhZHnDuD2RxmIaTXPYc13hk7huZ5+0LhXzJ3SWzfk4PszQpnIVrHLpYcygddo/tN6KkEY1FlOVOKdTF0bFvn3OzrRDdWPqZHKU3csnG9ly9ECW5zIrKQpst3KUq+1dFGcZpLs8U+/8dJLgWfpockErNOoZjYqckAi0pexhxH/KcA/bCJUwv2eIBTAv/Cu+cHzSQXg6d7EUDm17gpG71hItSjyHA8WtqyfNKrw6nBa9AIV36RGt+r0hd3Gn8YyvkN3LrnjIii2wiq8D7ghL7LjV7MLRRcchLQ+2WT0iKdYMelob8vdvu8pVIopEo5MlYJsvo0mWOHLF8Q/qYY6bgPcmiQZRQ+lViYbXgvHKOzHle8zT380JkxedoJLOS/gZnmg6jWGoz4Siafsx1iI5FeOVg63gSxy9vJNzlEsZjgOG8WZCsJtXl4/MAhNf67N1MiiuF5835ozceWI/LDHnJ3laM94aMB/HXEzmRWr7WO0mU5rdIz7d+4q5U1He8aoTdNYtorvf8HQV1450/I0su/JkHSw/9fpymmQPfTFuB+2dgLHFScs8193yFe1jlPi25p8QdGJUfSvKwSv5oImeEYhpiqTTzJ7MQq4UpLXxCZ7u/56XZbTjkzUaT9Qfc9B34r5CsW753Y5juJ1nrIzbxT3dFxmfH/a8AfdTqSVIJR0suPfsXtnSWko74X392do/40eOjx85mK3hsQ+4Lr9j1vQfLzlrv3cdH3oa/ZVjOqiwnxDJvndRZvmqWkZg5Aatwn3rKsaeW27B/u4f9g6c8+6Fkh2Ey5ws7Y1/ZN3fouK+cDX+jvaVqFNZWywYivbAV53tZnm6jHiJU90+m6ut3VWYRE82BTGQWhU1WREUssaB+aUWLabIZl853HbMdxH8JXHmkhSUdctuu13ZdNlfcKmY3WcAqx4RjiVtFYjvQ3FNebmdDXi6yUZSc4ZV+FKVDlCNNOSLKE5ZRw6fkBLV8/sVVOWXdNOvJLJZ5jtXKC6eygvkJVsKC+oU0DBdpgnmC0OgHRnUyCq8UQT2B8inM0jhWJP0I2rGcKwJ+aQ8mMr0FD1rmwMocMFN7jUyqwmlyKvJCU9TTT+um0l9ee/eBSWG1Xtfa1kqO/aiso5o4ttU2wRVOYlGkuna2yb4bq6HVg1VUQ6LcEhv8URWIHvmW3dBOWGLjQhNFm2MPt7OlCJjYZKLDxBZHvjHgwd8Uf0PL8YQLmt4+zWGV0YGqJLYZiqdcPCEd+wPLvW0ohyVlh991PrMouNj0HLHTqJzXWGt/wEVb0atj9KtMqJBepVkbH67uGtQ3DJa8xZoGGtofEF6sCVcV9m7por+rmv8y5nUP7DsVmzOxzcRTV/R5ZMmBJzotjNabntii36f6vkHbPEVum60VldVn9y4FQAIbK/0Ds+w0edN9lsmxIzq/ufCYLdDsoMEsN8EeDEbUAK1cbaCadJTT2r473LpvLN+3IvVtTZi7mjFpl5uB7DQje5KQKoHijibpNToyNuop+XMf6dnDkKknMs1ZJRkZuwNjb8FEl9ia518vmojb88ZF05DuCwLddus8mexVOLrmLmhDJeQmA4pU3yhRElT1h+lgOd9fo/s+6GZ3b9nC4PJOy6bTE9K4TWPZIxE+Fz1tSiiDQPwT4bN80nXA3sMAU4UjOc5enXEgFCJoyIFZpDJKWHqfytBZNY0D1ShcE8IBFaRLCo4zpsYTbENuu0TSoV6nEw4bcCoD6rFj2VRuld1G6RXlxX41iZpek9Wcs+oHk4A6wdbOoaRZQIFKSR2eC9OkakE6YGLIl1O+amILJvoIezvFi4HxRf9Zgd6CBg6MHyFUYg7Osmc1l4uhqxzVZsHyywTiyeBo1CdgESFHlvdylUSRNk/kD2YqN9XTL44fBLueJ4g0L0lzc8PTnEwtMrM2tQ/Dcvbu+qFAP/sS5RFNAdTZLe0teindMJCMmNpt27jktxpi/SuBuPRFTK1VXDERMzFSdevqF2++kkXjddJPmwpXz+9KhIP23KU5Lb8dpT3Jm0qCHaJw20AG7WnSCKVADECMidikqSBNJLfqHaVtZDwzcuzxftb6L/SFadKPspFFmTCRumswDFMdyIEl/g6KUAGOMFGOSwwmQKRSuwwitWo+c4n0fsQ0MpTGH/MS7K4VNV77aGGYr01tiRKHZszOcozc3GCPxFiXI29bPZtTeU/scI0Z7KmVlFdHdyVMXFNF8cpRpFjhGLZEVuMohneNIuh3OSVuQf9dM4x7D3TGHHx1LnUpqlUHKnKKr9LErn/TIs0RJlyVa2sXVaVJWr2aXqOaTuhkCszk/tKktgZ0NPxX2tdUA4jpuA+cwkC64ZAB3h1r5imHPJG1AiqzNwzVCU3t5Jj6Wg0IAIswxM1bhSK0U1wvA9sOEwogyTgQSSjjpZQapHKU0kk79n9kMiz47QzocFOBHQDrGjcPmtavvnIA6xbJNy6ma8E8RNTHUl0FHIHiNH84sM2nEquyFujlFyAjYcEtm6qbc84FBjjg0LuINntONEDUyTf7j3n1tmpNYI8k6ayulCj6BEFC9kzK7jmEoPqZSyPSSb5uc61SIZh5QRXBzNv5V/r1JQ30dRD1r3qlqdZdgRuXI/b/eXlZfmcjLPucX8l57iPQ0P3+5za04vOxCNWQtlSYh2Is/5XGutT7zHff+5z9YOLybw==]==]},
{".slimeos/lib/drivers.lua", 4308, 3839789746, [==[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]==]},
{".slimeos/lib/apps/devices.lua", 6787, 4257482476, [==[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]==]},
{"SlimeOS.lua", 58358, 722860822, [==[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]==]},
{".slimeos/lib/apps/installer.lua", 17589, 2195708306, [==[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]==]}
}
]====]

local FINDER_PACK = [====[
return {
{".slimeos/lib/finder.lua", 12337, 2228167114, [==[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]==]},
{".slimeos/lib/finderutil.lua", 3922, 2187265861, [==[jVYJbxo5FP4rs0YrzahmCoRKqzSONoRSaHNQICQpm43M4AEnc3WOJmnU/PZ9PuaitF0UKfa7/L3n5++NFzrUMyheYgeviG3bnhS4WeCkPAwMZroWd430KRKrF4KSNObBGoWx4e4n2dJsdq19L3xgsSm0tpdRlG5YYMQszeLACLhnsGD1VoVd4w2JYOGZbmKHEQuwi1GMxAlBmBprA8KKxcb4eQyO73SMjR0zusKdVvcvK5c4XpiwPB4X8ST0uwr0XaHvyN3+WqSD/okRRshSZ90T1Gwafyce91mYNLkTBs0lW/MAKb23Qw/htNaHoC4PVuY9buM0zgpc/i/SC3InD/uvGvc1v+AXfiH4iQSkU9Bs6wwi8vzdhSp8MXhghraN/gmQtb/2aepsTGTaTUsIVqGhzOO3cNQXGaiN9ywi89MVI0retZiXsIpZR5nVrfYKK1DmKoSEcBs/GMUvuRF3G9EhaXfg5hoglQsjVhVBi3//tBs3yNpVhWjRiF61b0gsdjpuI5IRdpnrbVSpYEKekd0ofjb0gd2w9S/fal2xlRaNUmvXtzXjrVDaVG/r5+bW8E9tc6Xalj/0XYFPyfMCTZ+SlPnohoimwQs0gKqxuNyPfLpmDzFPq0LlZFxEK5qyUnwWpswY05Ux4F5FfOzxaBnSeFs+dWIKivC+KtfYMvI8OD/pEzQIPYEHH43HJwQdRZHHHSpoBuHZu6sZQTP2mCI8PZ6MCTrJqJE4MY9A0j8/viCoHzqZzwLYzybTIVjHNNnkBSgY66v5YOnbhS7f2D59hCZ9sH2WUvtRtFPHwoVmL9c8CQ10bdEORcBHCAg9+mCL593jqU+jWkvVFLqhH+yA+gxa/2JyYoyCJAV2gswrbiiLPQ4KpN9J4TEVZAKV55Bo1V6STCTFxSESuSsYDhxFVWseNIpKU570eVzFjVx1GzXE25QOYe3AjWphI+7Af4bKZ4RWoYN2VO7p15VDi9FNJcrOfCiw6eLoBuaNmecgRX0hQosZsMGOg7/BrHKJK0wNV3CLXMANo9eam49wr5xEa5YOYsamEXUYdnO2PSqmR09MjyDzl1AukPUIkf2zydZsm1xwnZWPlaXrhZBA73W71elqYu4TsBSFV+cfUzicp08qnjJ5hwc1jLmNgvhOZifxDcQ9aXxCOHjZBtgnRce3cAWSOWj2LAXLynlTJ9PHx8aO0r43h3hkDUkaqnFqDgWY0QFp1a5Wt1VjeDgyNLEbo0PNxUMy1LNj1OxYQGLwJydDRbENZ2jbJjJgdsUsMkfNxnDXvX8wP+ITXeBT8lFcuL7vMwI1dEJ/yQNmIoRPoWS5+7nQeTxJzVMrpUuP2UkYp+Y5zuOaPg501DH+RPz8deAgX0F2Y0I+1brBPwiqCYwPPomtjjPRc3mKZzCZDQ4PO07M83ISX5BTohrXnBHiiF6E/ygOfaSXl8yDhNgf+R5IJk6zSH6CaZHkkvPpbS8MUym3QEFfROupt1HW5BTPoCTU+I1BRaCaEl6kSS0YSvojSB5xJp1nik3eSBYRTxvpl3VR7fI52TpEiS8Bi0ZQnCKuE0JcFi/6hytVckj9snrEVfWIS5yPPD2OLPUIJbmYV+rjYk6u3sI8qhvmHamCXpPCaa4xfyZLAfYUUjXn+BrPcGPyKv8SuyXPkuFnOIL3R+ZY+pJrLCpDPuOEf2Oi7tgPV9zlbEVa33W9rqvlrJNz8b19WyFZwgCS5vXSPwW2LCt6BlgqVzi3RLh6vj/GTYxa1EqJaQvTdo2tppAPnlu3tkyMtiQG2hYN1srDgCVNgUaWWcqSrXB+Ga20gYDgpoNJ7vMFbvlqc7xF/fxiKQ7Nd+qLo4AhoUwW4qJuyK1Rv2PaISeCREQJ0BbX0L1tWlATtOCG2nYnQUiLA2W4gypEhQABQffwHaeyq9DTpE5PYOtX5ic84cpu69hScVCzqkDQ2QnC0h8oEom4y98h0aXrYvoGaiI8ZLGhIMVaZtZ9IfRNDRntHoLk9yjkl+r/qoe+f1mNvBe2aqHFhxWLnyAopZOqSYa/4kf8hL/h9/gDZv8B]==]}
}
]====]

local IMAGEWRITER = [====[
--builtin:imagewriter
local a={}function a.text(b,c,d)if not b.newPage()then return false,"The printer is out of paper or ink."end;b.setPageTitle(c)local e,f=b.getPageSize()local g,h=1,1;for i in(d.."\n"):gmatch("([^\r\n]*)\r?\n")do local j={}if i==""then j[1]=""end;for k=1,#i,e do j[#j+1]=i:sub(k,k+e-1)end;for l,m in ipairs(j)do if g>f then b.endPage()if not b.newPage()then return false,"Out of paper or ink after "..h.." page(s)."end;h=h+1;b.setPageTitle(c.." ("..h..")")g=1 end;b.setCursorPos(1,g)b.write(m)g=g+1 end end;b.endPage()return true end;function a.image(b,c,n,o,p)if not b.newPage()then return false,"Printer needs paper and ink"end;local e,f=b.getPageSize()local u=string.char(127)b.setPageTitle(c)local sc=math.max(1,o/e,p/f)local dw=math.max(1,math.min(e,math.floor(o/sc)))local dh=math.max(1,math.min(f,math.floor(p/sc)))local ox=math.floor((e-dw)/2)local oy=math.floor((f-dh)/2)for gy=1,dh do local y0=math.floor((gy-1)*sc)+1;local y1=math.min(p,math.max(y0,math.floor(gy*sc)))local z={}for gx=1,dw do local x0=math.floor((gx-1)*sc)+1;local x1=math.min(o,math.max(x0,math.floor(gx*sc)))local hit=false;for py=y0,y1 do local row=n[py]if row then for px=x0,x1 do local v=row[px]if v and v~=colors.white then hit=true;break end end end;if hit then break end end;z[gx]=hit and u or" "end;b.setCursorPos(ox+1,oy+gy)b.write(table.concat(z))end;if not b.endPage()then return false,"Could not finish print page 1"end;return true,"Printed 1 page(s)"end;return a
]====]

local UPDATER = [====[
-- SlimeOS Desktop System Update
-- Desktop edition: the system is always stored on the computer's own drive.

local DEFAULT_SERVER = "https://raw.githubusercontent.com/nemudry1337/SlimeOS-Desktop/main/update/"
local UPDATE_ROOT = ".slimeos/update"
local NEW_DIR = UPDATE_ROOT .. "/new"
local PREV_DIR = UPDATE_ROOT .. "/previous"
local JOURNAL = UPDATE_ROOT .. "/journal"
local FILES = {
  { "Finder", "System Folder/Finder" },
  { "Imagewriter", "System Folder/Imagewriter" },
  { "Updater", "System Folder/System Update" },
  { "System", "System Folder/System" },
  { "Loader", "SlimeOS.lua" },
}
-- SlimeOS Desktop is installed only on the computer's internal drive.
local TARGET = ""

local function adler32(data)
  local a, b = 1, 0
  for i = 1, #data do
    a = (a + string.byte(data, i)) % 65521
    b = (b + a) % 65521
  end
  return b * 65536 + a
end

local function readFile(path)
  if not fs.exists(path) or fs.isDir(path) then return nil end
  local handle = fs.open(path, "rb")
  if not handle then return nil end
  local data = handle.readAll()
  handle.close()
  return data
end

local function writeFile(path, data)
  local dir = fs.getDir(path)
  if dir ~= "" and not fs.exists(dir) then fs.makeDir(dir) end
  local handle, err = fs.open(path, "wb")
  if not handle then error("Cannot write " .. path .. ": " .. tostring(err), 0) end
  handle.write(data)
  handle.close()
end

local function verifyFile(path, size, sum)
  local data = readFile(path)
  return data ~= nil and #data == size and adler32(data) == sum
end

local function say(text)
  print(text)
end

local function freeSpace(path)
  local value = fs.getFreeSpace(path)
  return type(value) == "number" and value or math.huge
end

local function ask(question)
  write(question .. " (y/n) ")
  while true do
    local _, char = os.pullEvent("char")
    char = char:lower()
    if char == "y" or char == "n" then
      print(char)
      return char == "y"
    end
  end
end

local function waitKey()
  print("")
  print("Press any key...")
  os.pullEvent("key")
end

local function installedVersion()
  local handle = fs.open(fs.combine(TARGET, "System Folder/System"), "r")
  if not handle then return 0, "unknown" end
  local firstLine = handle.readLine() or ""
  handle.close()
  local version, build = firstLine:match("^%-%- SlimeOS System (.-) build (%d+)$")
  if build then return tonumber(build), version end
  return 0, "earlier version"
end

local function restorePrevious()
  local journal = readFile(JOURNAL)
  if not journal then return true end
  local failed = {}
  for _, entry in ipairs(FILES) do
    local state = journal:match("\n" .. entry[1] .. " (%d)") or journal:match("^" .. entry[1] .. " (%d)")
    local target = fs.combine(TARGET, entry[2])
    local ok, err = pcall(function()
      if state == "1" then
        local backup = PREV_DIR .. "/" .. entry[1]
        if fs.exists(backup) then
          if fs.exists(target) then fs.delete(target) end
          fs.copy(backup, target)
          if fs.getSize(target) ~= fs.getSize(backup) then error("copy is incomplete", 0) end
        elseif not fs.exists(target) then
          error("file and its backup copy are missing", 0)
        end
      elseif state == "0" and fs.exists(target) then
        fs.delete(target)
      end
    end)
    if not ok then failed[#failed + 1] = entry[2] .. " (" .. tostring(err) .. ")" end
  end
  if #failed == 0 then fs.delete(JOURNAL) end
  return #failed == 0, failed
end

local function download(server, name)
  local response, err = http.get(server .. name .. "?t=" .. os.epoch("utc"), nil, true)
  if not response then error("Cannot download " .. name .. ": " .. tostring(err), 0) end
  local code = response.getResponseCode and response.getResponseCode() or 200
  local data = response.readAll()
  response.close()
  if code ~= 200 or not data then error("Cannot download " .. name .. " (HTTP " .. tostring(code) .. ")", 0) end
  return data
end

local function parseManifest(text)
  local manifest = { files = {} }
  for line in text:gmatch("[^\r\n]+") do
    local key, value = line:match("^(%S+)%s*(.*)$")
    if key == "slimeos-update" then
      manifest.format = tonumber(value)
    elseif key == "build" then
      manifest.build = tonumber(value)
    elseif key == "version" then
      manifest.version = value
    elseif key == "file" then
      local name, size, sum = value:match("^(%S+) (%d+) (%d+)$")
      if name then manifest.files[name] = { size = tonumber(size), sum = tonumber(sum) } end
    end
  end
  if manifest.format ~= 1 or not manifest.build or not manifest.version or manifest.version == "" then
    error("The update server sent an unreadable manifest.", 0)
  end
  for _, entry in ipairs(FILES) do
    local info = manifest.files[entry[1]]
    if not info or info.size < 1 or info.size > 200000 then
      error("The update manifest is incomplete (" .. entry[1] .. ").", 0)
    end
  end
  return manifest
end

local function main()
  say("SlimeOS Desktop System Update")
  say("-----------------------------")
  if fs.exists(JOURNAL) then
    say("A previous update did not finish.")
    if ask("Put the previous System files back?") then
      local ok, failed = restorePrevious()
      if ok then
        say("Previous files restored.")
      else
        say("Could not restore:")
        for _, item in ipairs(failed) do say(" " .. item) end
        say("Copies are in /" .. PREV_DIR)
      end
      waitKey()
      return
    else
      fs.delete(JOURNAL)
    end
  end

  local build, version = installedVersion()
  say("Installed: " .. version .. (build > 0 and (" (build " .. build .. ")") or ""))
  local server = DEFAULT_SERVER
  local savedServer = readFile(fs.combine(TARGET, "System Folder/Update Server"))
  if savedServer and savedServer:match("^https?://") and not savedServer:find("YOUR_USER", 1, true) then
    server = savedServer:match("^(%S+)")
  end
  if not server:match("/$") then server = server .. "/" end
  if not http then
    say("HTTP is turned off on this server or computer.")
    waitKey()
    return
  end
  say("Server: " .. server)
  local allowed, reason = http.checkURL(server .. "manifest")
  if not allowed then
    say("This address is not allowed: " .. tostring(reason))
    waitKey()
    return
  end
  say("Checking for updates...")
  local manifest = parseManifest(download(server, "manifest"))
  if manifest.build <= build then
    say("Your System software is up to date.")
    waitKey()
    return
  end

  local totalSize, plan, maxDelta = 0, {}, 0
  for _, entry in ipairs(FILES) do
    local info = manifest.files[entry[1]]
    local target = fs.combine(TARGET, entry[2])
    local hadSize = fs.exists(target) and not fs.isDir(target) and fs.getSize(target) or 0
    totalSize = totalSize + info.size
    local delta = info.size - hadSize
    if delta > maxDelta then maxDelta = delta end
    plan[#plan + 1] = { name = entry[1], target = target, info = info, had = fs.exists(target) }
  end
  say("")
  say("New: " .. manifest.version .. " (build " .. manifest.build .. "), " .. math.ceil(totalSize / 1024) .. " KB")
  if not ask("Download and install it?") then return end
  if freeSpace("") < totalSize * 2 + 8192 then
    error("Not enough free space on the computer's drive.", 0)
  end
  if freeSpace(TARGET) < maxDelta + 256 then
    error("Not enough free space on the computer's drive.", 0)
  end

  fs.delete(NEW_DIR)
  fs.makeDir(NEW_DIR)
  for index, item in ipairs(plan) do
    write("Downloading " .. item.name .. " (" .. index .. "/" .. #plan .. ")... ")
    local data = download(server, item.name)
    if #data ~= item.info.size or adler32(data) ~= item.info.sum then
      error(item.name .. " arrived damaged or the server is still updating. Try again later.", 0)
    end
    writeFile(NEW_DIR .. "/" .. item.name, data)
    if not verifyFile(NEW_DIR .. "/" .. item.name, item.info.size, item.info.sum) then
      error("Cannot save " .. item.name .. " on the computer's drive.", 0)
    end
    print("ok")
  end

  say("Installing...")
  fs.delete(PREV_DIR)
  fs.makeDir(PREV_DIR)
  local journalLines = {}
  for _, item in ipairs(plan) do
    journalLines[#journalLines + 1] = item.name .. " " .. (item.had and "1" or "0")
  end
  writeFile(JOURNAL, table.concat(journalLines, "\n") .. "\n")
  local ok, err = pcall(function()
    for _, item in ipairs(plan) do
      if item.had then
        local staging = PREV_DIR .. "/" .. item.name .. ".tmp"
        fs.copy(item.target, staging)
        if fs.getSize(staging) ~= fs.getSize(item.target) then error("Cannot back up " .. item.name, 0) end
        fs.move(staging, PREV_DIR .. "/" .. item.name)
      end
    end
    for _, item in ipairs(plan) do
      local dir = fs.getDir(item.target)
      if dir ~= "" and not fs.exists(dir) then fs.makeDir(dir) end
      if fs.exists(item.target) then fs.delete(item.target) end
      fs.copy(NEW_DIR .. "/" .. item.name, item.target)
      if not verifyFile(item.target, item.info.size, item.info.sum) then
        error("Verification failed: " .. item.name, 0)
      end
    end
  end)
  if not ok then
    say("Update failed: " .. tostring(err))
    local restored, failed = restorePrevious()
    if restored then
      say("The previous System software was put back.")
    else
      say("Could not put back everything:")
      for _, item in ipairs(failed) do say(" " .. item) end
      say("Copies of the old files are in /" .. PREV_DIR)
    end
    waitKey()
    return
  end

  -- Desktop edition never boots from a floppy disk: retire the old floppy boot loader.
  local bootPath = fs.combine(TARGET, "SlimeOS_Boot.lua")
  if fs.exists(bootPath) and not fs.isDir(bootPath) then pcall(fs.delete, bootPath) end
  local startupPath = fs.combine(TARGET, "startup.lua")
  local startupData = readFile(startupPath)
  if startupData and startupData:find("SlimeOS_Boot.lua", 1, true) then
    local migrated = startupData:gsub("SlimeOS_Boot%.lua", "SlimeOS.lua")
    migrated = migrated:gsub("SlimeOS floppy startup", "SlimeOS Desktop startup")
    pcall(writeFile, startupPath, migrated)
  end

  fs.delete(JOURNAL)
  for _, obsolete in ipairs({ ".slimeos/System.pack.lua", ".slimeos/Finder.pack.lua", ".slimeos/lib" }) do
    local path = fs.combine(TARGET, obsolete)
    if fs.exists(path) then pcall(fs.delete, path) end
  end
  local serverFile = fs.combine(TARGET, "System Folder/Update Server")
  if not fs.exists(serverFile) or (readFile(serverFile) or ""):find("YOUR_USER", 1, true) then
    pcall(writeFile, serverFile, server .. "\n")
  end
  fs.delete(NEW_DIR)
  say("")
  say("System updated to " .. manifest.version .. " (build " .. manifest.build .. ").")
  say("The computer will restart now.")
  waitKey()
  os.reboot()
end

local ok, err = pcall(main)
if not ok then
  print("")
  print(tostring(err))
  waitKey()
end
]====]

local STARTUP_STUB = [====[
-- SlimeOS Desktop startup
shell.run("/SlimeOS.lua")
]====]

local function readFile(path)
  if not fs.exists(path) or fs.isDir(path) then return nil end
  local h = fs.open(path, "rb")
  if not h then return nil end
  local data = h.readAll()
  h.close()
  return data
end

local function writeFile(path, data)
  local parent = fs.getDir(path)
  if parent ~= "" and not fs.exists(parent) then fs.makeDir(parent) end
  local h, err = fs.open(path, "wb")
  if not h then error("Cannot write " .. path .. ": " .. tostring(err), 0) end
  local ok, writeErr = pcall(h.write, data)
  local closeOK, closeErr = pcall(h.close)
  if not ok then error("Write failed: " .. tostring(writeErr), 0) end
  if not closeOK then error("Close failed: " .. tostring(closeErr), 0) end
  if not fs.exists(path) or fs.getSize(path) ~= #data then
    error("File verification failed: " .. path, 0)
  end
end

local function backupName(path)
  local candidate = path .. ".slimeos-backup"
  local n = 1
  while fs.exists(candidate) do
    candidate = path .. ".slimeos-backup-" .. n
    n = n + 1
  end
  return candidate
end

local function uniqueTemp(path)
  local candidate = path
  local n = 1
  while fs.exists(candidate) do
    candidate = path .. "-" .. n
    n = n + 1
  end
  return candidate
end

-- Rollback journal ----------------------------------------------------------
-- Everything the installer is about to replace, create or move is recorded in
-- `txn` BEFORE it is touched. If any step fails, rollbackInstall() undoes the
-- journal in reverse order. Backups are never deleted by the installer.
local rollbackFailed = false

local function newTransaction()
  return { entries = {}, temps = {}, dirs = {}, verify = {} }
end

local function stageTemp(txn, temp, data)
  txn.temps[#txn.temps + 1] = temp
  writeFile(temp, data)
end

local function makeDirTracked(txn, path)
  if fs.exists(path) then return end
  fs.makeDir(path)
  txn.dirs[#txn.dirs + 1] = path
end

local function backupTracked(txn, path, expected, stub)
  local entry = { path = path, existed = fs.exists(path) }
  txn.entries[#txn.entries + 1] = entry
  if not entry.existed then return nil end
  local current = readFile(path)
  if current ~= nil and (current == expected or current == stub) then
    entry.data = current
    if current ~= expected then fs.delete(path) end
    return nil
  end
  local backup = backupName(path)
  fs.move(path, backup)
  entry.backup = backup
  return backup
end

local function replaceTracked(txn, path, temp, data)
  local backup = backupTracked(txn, path, data)
  if fs.exists(path) then fs.delete(path) end
  fs.move(temp, path)
  txn.verify[#txn.verify + 1] = { path, data }
  return backup
end

-- Move an obsolete file out of the way (it is restored by a rollback).
local function retireTracked(txn, path)
  if not fs.exists(path) then return nil end
  if fs.isDir(path) then error("Cannot remove " .. path .. ": it is a folder.", 0) end
  local backup = backupName(path)
  fs.move(path, backup)
  txn.entries[#txn.entries + 1] = { path = path, existed = true, backup = backup }
  return backup
end

local function restoreEntry(entry)
  local path = entry.path
  if entry.backup then
    if not fs.exists(entry.backup) then error("backup copy is missing", 0) end
    if fs.exists(path) then fs.delete(path) end
    fs.move(entry.backup, path)
    if not fs.exists(path) then error("file was not restored", 0) end
  elseif entry.data then
    if readFile(path) ~= entry.data then writeFile(path, entry.data) end
  elseif not entry.existed then
    if fs.exists(path) then fs.delete(path) end
  elseif not fs.exists(path) then
    error("file is missing", 0)
  end
end

local function manualHint(entry)
  local p = "/" .. entry.path
  if entry.backup then
    return "delete " .. p .. " if it exists, then: move \"/" .. entry.backup .. "\" \"" .. p .. "\""
  elseif entry.data then
    return p .. " must be restored (run the installer again to rewrite it)"
  elseif not entry.existed then
    return "delete " .. p .. " (created by the installer)"
  end
  return p .. " is missing and must be restored from your own copy"
end

local function removeTemps(txn)
  local left = {}
  for _, temp in ipairs(txn.temps) do
    if fs.exists(temp) then
      pcall(fs.delete, temp)
      if fs.exists(temp) then left[#left + 1] = temp end
    end
  end
  txn.temps = {}
  return left
end

local function rollbackInstall(txn)
  local manual = {}
  for i = #txn.entries, 1, -1 do
    local entry = txn.entries[i]
    local ok, err = pcall(restoreEntry, entry)
    if not ok then manual[#manual + 1] = { entry = entry, err = tostring(err) } end
  end
  local leftovers = removeTemps(txn)
  for i = #txn.dirs, 1, -1 do
    local dir = txn.dirs[i]
    local okList, contents = pcall(fs.list, dir)
    if okList and type(contents) == "table" and #contents == 0 then pcall(fs.delete, dir) end
  end
  return manual, leftovers
end

local function removeInstallerAfterSuccess()
  local okPath, running = pcall(function() return shell.getRunningProgram() end)
  if not okPath or type(running) ~= "string" or running == "" then
    print("Installer could not determine its own path; it was left in place.")
    return false
  end
  local path = fs.combine("", running)
  local name = fs.getName(path):lower()
  if path == "" or name == "startup.lua" or name == "slimeos.lua" or name == "slimeos_boot.lua" then
    print("Installer safety check prevented self-removal.")
    return false
  end
  if not fs.exists(path) or fs.isDir(path) then
    print("Installer file was not found for cleanup.")
    return false
  end
  local okDelete, deleteErr = pcall(fs.delete, path)
  if okDelete and not fs.exists(path) then
    print("Installer removed: " .. path)
    return true
  end
  print("Could not remove installer: " .. tostring(deleteErr or "file still exists"))
  print("You may delete it manually; SlimeOS is installed.")
  return false
end

local function installInner(txn)
  if not fs or not shell then
    error("This installer must be run inside CC:Tweaked.", 0)
  end

  local systemPath = "SlimeOS.lua"
  local systemFolder = "System Folder"
  local packPath = fs.combine(systemFolder, "System")
  local tempSystem = uniqueTemp(".SlimeOS.new")
  local tempPack = uniqueTemp(fs.combine(systemFolder, ".System.new"))

  if fs.exists(systemFolder) and not fs.isDir(systemFolder) then
    error("Cannot create System Folder: a file with that name already exists.", 0)
  end

  local needed = #SYSTEM_LOADER + #SYSTEM_PACK + #FINDER_PACK + #IMAGEWRITER + #UPDATER + #STARTUP_STUB + 4096
  local free = fs.getFreeSpace("")
  if type(free) == "number" and free < needed then
    error("Not enough free space on the computer's drive. Need about " .. needed .. " bytes; free: " .. free .. ".", 0)
  end

  print("Installing SlimeOS Desktop to the computer's drive...")
  makeDirTracked(txn, systemFolder)

  -- Stage both boot files before replacing the old ones.
  stageTemp(txn, tempSystem, SYSTEM_LOADER)
  stageTemp(txn, tempPack, SYSTEM_PACK)
  local oldSystem = replaceTracked(txn, systemPath, tempSystem, SYSTEM_LOADER)
  local oldPack = replaceTracked(txn, packPath, tempPack, SYSTEM_PACK)

  if readFile(systemPath) ~= SYSTEM_LOADER then
    error("System loader verification failed.", 0)
  end
  if readFile(packPath) ~= SYSTEM_PACK then
    error("System package verification failed.", 0)
  end

  local finderPath = fs.combine(systemFolder, "Finder")
  local tempFinder = uniqueTemp(fs.combine(systemFolder, ".Finder.new"))
  stageTemp(txn, tempFinder, FINDER_PACK)
  local oldFinder = replaceTracked(txn, finderPath, tempFinder, FINDER_PACK)
  if readFile(finderPath) ~= FINDER_PACK then
    error("Finder verification failed.", 0)
  end

  -- System Update: the program behind the "System Update..." menu item.
  local updaterPath = fs.combine(systemFolder, "System Update")
  local tempUpdater = uniqueTemp(fs.combine(systemFolder, ".System Update.new"))
  stageTemp(txn, tempUpdater, UPDATER)
  local oldUpdater = replaceTracked(txn, updaterPath, tempUpdater, UPDATER)
  if readFile(updaterPath) ~= UPDATER then
    error("System Update verification failed.", 0)
  end

  for name, id in pairs({
    ["Note Pad File"] = "notepad",
    ["Clipboard File"] = "clipboard",
    ["Scrapbook File"] = "scrapbook",
  }) do
    local path = fs.combine(systemFolder, name)
    -- These files may hold user data: never touch one that already exists.
    if not fs.exists(path) then
      local temp = uniqueTemp(fs.combine(systemFolder, "." .. name .. ".new"))
      local content = "--builtin:" .. id .. "\n"
      txn.entries[#txn.entries + 1] = { path = path, existed = false }
      local written, writeErr = pcall(function()
        stageTemp(txn, temp, content)
        fs.move(temp, path)
      end)
      if not written then
        pcall(fs.delete, temp)
        error("Cannot install " .. name .. ": " .. tostring(writeErr), 0)
      end
      txn.verify[#txn.verify + 1] = { path, content }
    elseif fs.isDir(path) then
      print("Warning: " .. name .. " is a folder; it was left unchanged.")
    end
  end

  local driverPath = fs.combine(systemFolder, "Imagewriter")
  local oldDriver = backupTracked(txn, driverPath, IMAGEWRITER, "--builtin:imagewriter\n")
  writeFile(driverPath, IMAGEWRITER)
  txn.verify[#txn.verify + 1] = { driverPath, IMAGEWRITER }

  -- Desktop startup: run SlimeOS directly from the computer's own drive.
  local startupPath = "startup.lua"
  local tempStartup = uniqueTemp(".startup.lua.slimeos-new")
  stageTemp(txn, tempStartup, STARTUP_STUB)
  local oldStartup = replaceTracked(txn, startupPath, tempStartup, STARTUP_STUB)
  if readFile(startupPath) ~= STARTUP_STUB then
    error("Startup verification failed.", 0)
  end

  -- Retire the old floppy boot loader: Desktop never boots from a floppy disk.
  local bootPath = "SlimeOS_Boot.lua"
  local oldBoot = nil
  if fs.exists(bootPath) and not fs.isDir(bootPath) then
    oldBoot = retireTracked(txn, bootPath)
  end

  -- Final check of EVERY installed component.
  for _, check in ipairs(txn.verify) do
    if readFile(check[1]) ~= check[2] then
      error("Final verification failed: " .. check[1], 0)
    end
  end

  -- Cleanup of old layout runs only now that everything is verified.
  local okCleanup, cleanupErr = pcall(function()
    local legacyPack = ".slimeos/System.pack.lua"
    if fs.exists(legacyPack) and not fs.isDir(legacyPack) then
      local legacyData = readFile(legacyPack)
      if legacyData == SYSTEM_PACK then
        fs.delete(legacyPack)
      else
        local legacyBackup = backupName(legacyPack)
        fs.move(legacyPack, legacyBackup)
        print("Previous hidden System package kept as " .. legacyBackup)
      end
    end
    for _, obsolete in ipairs({ ".slimeos/Finder.pack.lua", ".slimeos/lib" }) do
      if fs.exists(obsolete) then pcall(fs.delete, obsolete) end
    end
  end)
  if not okCleanup then
    print("Note: old-layout cleanup was skipped: " .. tostring(cleanupErr))
  end

  print("")
  print("SlimeOS Desktop installed successfully.")
  print("System Folder/")
  print("  System, Finder, System Update, Imagewriter")
  print("  Note Pad File, Clipboard File, Scrapbook File")
  print("SlimeOS.lua   (system loader)")
  print("startup.lua   (starts SlimeOS from the computer's drive)")
  print("")
  print("The whole system is stored on the computer's drive.")
  print("No floppy disk is required.")
  if oldSystem then print("Previous disk loader saved as " .. oldSystem) end
  if oldFinder then print("Previous Finder saved as " .. oldFinder) end
  if oldUpdater then print("Previous System Update saved as " .. oldUpdater) end
  if oldPack then print("Previous System package saved as " .. oldPack) end
  if oldDriver then print("Previous Imagewriter saved as " .. oldDriver) end
  if oldStartup then print("Old startup backup: " .. oldStartup) end
  if oldBoot then print("Old floppy boot loader removed (backup: " .. oldBoot .. ")") end
  print("Existing user files were left untouched.")

  -- Self-delete is deliberately last: on any earlier failure, the installer remains.
  removeInstallerAfterSuccess()
end

local function install()
  local txn = newTransaction()
  local ok, err = pcall(installInner, txn)
  if ok then
    for _, temp in ipairs(removeTemps(txn)) do
      print("Note: temporary file could not be removed: /" .. temp)
    end
    return
  end

  if #txn.entries > 0 or #txn.temps > 0 or #txn.dirs > 0 then
    printError("Installation failed. Restoring previous files...")
    local manual, leftovers = rollbackInstall(txn)
    if #manual == 0 then
      print("Rollback complete: previous files were restored.")
    else
      rollbackFailed = true
      printError("ROLLBACK FAILED. Restore these files manually:")
      for _, item in ipairs(manual) do
        printError(" - " .. manualHint(item.entry) .. "  (" .. item.err .. ")")
      end
      print("Files named *.slimeos-backup* hold your previous versions. Do not delete them.")
    end
    for _, temp in ipairs(leftovers) do
      print("Note: temporary file could not be removed: /" .. temp)
    end
  end
  error(err, 0)
end

local ok, err = pcall(install)
if not ok then
  printError(tostring(err))
  if not rollbackFailed then
    print("No existing computer files were intentionally deleted.")
  end
end

-- Restart into SlimeOS after a successful install.
if ok then
  print("")
  for seconds = 5, 1, -1 do
    print("Restarting in " .. seconds .. "...")
    sleep(1)
  end
  os.reboot()
end
