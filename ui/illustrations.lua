-- Ilustrações editoriais 2D. Coordenadas lógicas em 480 x 164.
-- Geometria original, cores chapadas; nenhum shader, textura ou imagem externa.
local V={}
local W,H=480,164
local pi=math.pi
local sin,cos=math.sin,math.cos
local lg=love.graphics
local unitScale=1
local P={
 ink={.22,.23,.24}, paper={.96,.92,.82}, stone={.73,.70,.63},
 stone2={.84,.81,.73}, shadow={.52,.52,.49}, wood={.55,.36,.25},
 wood2={.72,.51,.34}, cream={.94,.87,.70}, gold={.82,.60,.29},
 orange={.94,.58,.22}, yellow={1,.88,.53}, water={.28,.59,.65},
 water2={.62,.82,.81}, green={.40,.56,.43}, leaf={.63,.70,.48},
 purple={.53,.45,.66}, red={.65,.32,.32}, dark={.29,.32,.37}
}
local function color(c,a) lg.setColor(c[1],c[2],c[3],a or 1) end
local function rect(c,x,y,w,h)
 color(c); lg.rectangle("fill",x,y,w,h)
end
local function outline(c,x,y,w,h,width)
 color(c); lg.setLineWidth(width or 1); lg.rectangle("line",x,y,w,h)
end
local function poly(c,...)
 local vertices={...}
 color(c)
 -- LÖVE só garante o preenchimento de polígonos convexos.
 if love.math.isConvex(vertices) then lg.polygon("fill",vertices)
 else
  for _,triangle in ipairs(love.math.triangulate(vertices)) do lg.polygon("fill",triangle) end
 end
end
local function line(c,width,...)
 color(c); lg.setLineWidth(width); lg.line(...)
end
local function ellipse(c,x,y,rx,ry,stroke)
 color(c); lg.setLineWidth(stroke or 1); lg.ellipse(stroke and "line" or "fill",x,y,rx,ry,48)
end
local function circle(c,x,y,r,stroke)
 color(c); lg.setLineWidth(stroke or 1); lg.circle(stroke and "line" or "fill",x,y,r,32)
end
local function mod(v,m) return v%m end
local function night(s)
 local hour=(s.minutes or 480)/60%24
 return hour<6 or hour>=19
end
local function weather(s) return s.world and s.world.weather or "Céu limpo" end

-- Cera imóvel. Pavio escuro liga a chama à cera através de um vão visível.
-- O vão é de aproximadamente 2,5 pixels lógicos em cada resolução.
function V.candle(x,y,t,phase)
 local f=phase or 0
 local lean=sin(t*2.8+f)*1.5+sin(t*4.1+f)*.45
 local base=y-2.5/unitScale
 local tip=base-14+sin(t*3.6+f)*1.2
 rect(P.cream,x-5,y,10,23)
 poly(P.paper,x-5,y,x-2,y-1,x+2,y,x+5,y-1,x+5,y+5,x+2,y+4,x+1,y+9,x-1,y+8,x-1,y+3,x-5,y+4)
 line(P.ink,.85,x-5,y+1,x-5,y+23,x+5,y+23,x+5,y+1)
 line(P.ink,math.max(1,1/unitScale),x,y+.5,x+.3,base-1)
 -- Chama desenhada com contorno contínuo e base ancorada ao pavio.
 local cx=x+.3
 local pts={cx,base,cx-3.3,base-1.5,cx-4.1,base-5,cx-2.4,base-8.4,cx+lean,tip,cx+2.6+lean*.45,base-8,cx+4.0,base-4.7,cx+2.7,base-1.4}
 poly(P.orange,unpack(pts))
 poly(P.yellow,cx,base-1,cx-1.9,base-3,cx-1.6,base-5.5,cx+lean*.35,base-8.6,cx+1.9,base-4.8,cx+1.6,base-2.6)
end

local function stand(x,y,t,p)
 rect(P.wood,x-11,y+23,22,3)
 rect(P.wood,x-2,y+26,4,20)
 rect(P.wood,x-10,y+46,20,3)
 V.candle(x,y,t,p)
end
local function arch(x,y,w,h,inside)
 rect(P.stone,x,y+16,w,h-16)
 ellipse(P.stone,x+w/2,y+16,w/2,16)
 rect(inside,x+5,y+18,w-10,h-23)
 ellipse(inside,x+w/2,y+18,w/2-5,12)
 line(P.ink,.9,x,y+h,x,y+16)
 line(P.ink,.9,x+w,y+16,x+w,y+h)
end
local function flag(x,y,t,c,length)
 length=length or 34
 line(P.ink,1.6,x,y-3,x,y+length+6)
 local a=sin(t*1.7+x*.03)*2.5
 local b=sin(t*1.7+x*.03+1.3)*3.5
 poly(c,x+1,y,x+22,y+1+a,x+22+b,y+length,x+11,y+length-5,x+1,y+length)
 line(P.gold,.8,x+3,y+3,x+3,y+length-4)
end
local function runeRing(x,y,t,rx,ry,active)
 local tone=active and P.water or P.shadow
 ellipse(tone,x,y,rx,ry,1.5)
 ellipse(tone,x,y,rx-7,ry-3,1)
 for i=0,11 do
  local a=i*pi/6+t*.075
  local px,py=x+cos(a)*(rx-3),y+sin(a)*(ry-1)
  line(tone,1.15,px-1.8,py-1.2,px,py+1.6,px+1.8,py-1.2)
 end
 for i=0,2 do
  local a=i*2*pi/3-pi/2
  local b=a+2*pi/3
  line(tone,1,x+cos(a)*(rx-14),y+sin(a)*(ry-5),x+cos(b)*(rx-14),y+sin(b)*(ry-5))
 end
 if active then
  for i=1,5 do
   local a=i*2.4+t*.12
   local py=y-4-mod(t*9+i*12,46)
   color(P.water2,.72); lg.rectangle("fill",x+cos(a)*(rx*.66),py,1.5,2)
  end
 end
end
-- Objetos com componentes separados, não personagens improvisados em 3D.
local function sword(x,y,t)
 local lean=sin(t*1.8)*.035
 lg.push(); lg.translate(x,y); lg.rotate(lean)
 poly(P.stone2,0,-40,-5,-30,-4,13,4,13,5,-30)
 poly(P.paper,0,-40,0,13,4,13,5,-30)
 line(P.ink,.85,0,-40,-5,-30,-4,13,4,13,5,-30,0,-40)
 rect(P.gold,-13,12,26,4)
 rect(P.wood,-3,16,6,17)
 for i=0,3 do line(P.ink,.7,-3,18+i*4,3,20+i*4) end
 circle(P.gold,0,35,4)
 local a=t*1.2
 line(P.water,1,0,-27,0,-16)
 circle(P.water2,0,-12,1.7+sin(a)*.3)
 lg.pop()
end
local function portal(x,y,t,stable)
 -- Silhueta plana, pequena fresta de luz. Sem bloom nem reflexos volumétricos.
 local bw=stable and 52 or 26+sin(t*2)*5
 ellipse(P.shadow,x,y,64,7)
 poly(P.dark,x-bw,y,x-bw,y-50,x-bw*.85,y-71,x-bw*.45,y-84,x+bw*.45,y-84,x+bw*.85,y-71,x+bw,y-50,x+bw,y)
 poly(P.water,x-bw+4,y-4,x-bw+4,y-49,x-bw*.80,y-68,x-bw*.43,y-80,x+bw*.43,y-80,x+bw*.80,y-68,x+bw-4,y-49,x+bw-4,y-4)
 if stable then
  -- Uma janela de quarto reconhecível atrás do limiar.
  rect(P.stone2,x-30,y-60,60,43)
  rect(P.dark,x-14,y-53,28,24)
  rect(P.water2,x-11,y-50,22,18)
  line(P.shadow,1,x,y-50,x,y-32)
  rect(P.wood,x-25,y-21,35,6)
 else
  line(P.water2,1.2,x-bw*.7,y-35,x+bw*.5,y-36+sin(t*3)*3)
 end
 for i=1,5 do
  local py=y-7-mod(t*13+i*19,70)
  local px=x+(i%2==0 and -1 or 1)*(bw+3+sin(t*1.5+i)*2)
  color(P.water2,.75); lg.rectangle("fill",px,py,1.5,3)
 end
end
local function hall(t,s,id)
 rect(P.stone2,0,0,W,H)
 rect(P.shadow,0,0,W,9)
 rect(P.stone,0,100,W,64)
 for i=0,6 do
  local x=i*82-6
  rect(P.shadow,x,8,5,94)
  rect(P.paper,x+5,8,11,91)
  rect(P.stone,x+16,8,6,94)
  rect(P.shadow,x-3,94,30,7)
  rect(P.cream,x-2,9,28,5)
 end
 arch(193,9,94,92,P.dark)
 rect(P.water2,207,32,66,51)
 line(P.shadow,2,240,20,240,87)
 line(P.shadow,1.2,208,52,272,52)
 line(P.shadow,1,209,74,239,44,271,74)
 flag(104,18,t,P.red,42)
 flag(357,18,t,P.purple,42)
 line(P.shadow,1,0,103,W,103)
 for i=0,6 do line(P.shadow,.7,240+(i-3)*22,103,240+(i-3)*87,164) end
 for _,yy in ipairs({116,136,159}) do line(P.shadow,.6,0,yy,W,yy) end
 if id=="start" or id=="debt_6" or id=="after_5" then
  runeRing(240,133,t,103,23,true)
  if id=="debt_6" or id=="after_5" then portal(240,131,t,id=="after_5") end
  stand(106,86,t,1); stand(374,86,t,2)
  V.candle(154,123,t,3); V.candle(326,123,t,4)
 elseif id=="debt_4" then
  rect(P.wood,196,113,88,10); rect(P.wood,205,123,6,22); rect(P.wood,269,123,6,22)
  rect(P.dark,211,19,58,94); outline(P.gold,211,19,58,94,1.4)
  sword(240,67,t)
  line(P.water2,.8,215,23,215,109)
  V.candle(185,90,t,1); V.candle(295,90,t,2)
 elseif id=="mirror_2" or id=="mirror_3" then
  ellipse(P.wood,240,66,38,53); ellipse(P.water2,240,66,32,47)
  for i=1,3 do
   local a=t*.85+i*2*pi/3
   local px,py=240+cos(a)*19,66+sin(a)*28
   circle(P.water,px,py,7,1.3); circle(P.paper,px,py,1)
  end
  runeRing(240,138,t,65,13,true)
  stand(130,86,t,1); stand(350,86,t,2)
 else
  rect(P.wood,183,84,114,17); rect(P.wood,191,100,7,29); rect(P.wood,282,100,7,29)
  rect(P.paper,200,78,80,13)
  line(P.red,1,208,84,228,81,244,86,267,81)
  V.candle(190,61,t,1); V.candle(290,61,t,2)
 end
end
local function window(x,y,w,h,s)
 rect(P.ink,x-3,y-3,w+6,h+6)
 rect(night(s) and P.dark or P.water2,x,y,w,h)
 if night(s) then circle(P.cream,x+w*.75,y+h*.23,6) end
 line(P.wood,2,x+w/2,y,x+w/2,y+h)
 line(P.wood,2,x,y+h*.5,x+w,y+h*.5)
end
local function tavern(t,s,id)
 rect(P.wood2,0,0,W,H)
 rect(P.cream,0,0,W,99)
 for _,xx in ipairs({0,118,362,464}) do rect(P.wood,xx,0,16,112) end
 rect(P.wood,0,0,W,10)
 rect(P.wood,0,96,W,8)
 window(178,17,124,65,s)
 for i=1,2 do
  local xx=i==1 and 29 or 382
  rect(P.wood,xx,30,67,5)
  rect(P.wood,xx,67,67,5)
  for j=0,3 do
   local x=xx+5+j*15
   rect(j%2==0 and P.green or P.purple,x,18+(j%2)*5,9,12-(j%2)*5)
   rect(P.ink,x+3,14+(j%2)*5,3,5)
   rect(P.cream,x,24,9,3)
  end
  for j=0,2 do
   local x=xx+5+j*20
   rect(P.stone2,x,53,12,14); ellipse(P.stone2,x+12,59,4,4,1.5)
  end
 end
 for i=0,7 do line(P.wood,1,i*74-20,104,i*86-56,164) end
 rect(P.wood,119,105,242,13); rect(P.wood2,128,101,225,6)
 rect(P.wood,140,118,11,46); rect(P.wood,329,118,11,46)
 V.candle(240,78,t,0)
 for _,x in ipairs({167,299}) do
  rect(P.stone2,x,87,15,14); ellipse(P.ink,x+15,94,4,5,1.3)
  rect(P.cream,x,87,15,3)
 end
 if id=="ghost_2" or id=="ghost_4" then
  rect(P.wood,318,19,30,59)
  rect(P.water2,323,23,20,49)
  line(P.cream,1.4,327,29,327,51,338,51,338,66)
 end
end
local function archive(t,s,id)
 rect(P.cream,0,0,W,H); rect(P.wood2,0,114,W,50)
 for _,xx in ipairs({12,335}) do
  rect(P.wood,xx,7,133,110)
  for j=0,2 do
   local y=12+j*34
   for i=0,8 do
    local x=xx+5+i*14
    local hh=19+((i*7+j*5)%10)
    local cc=({P.red,P.green,P.purple,P.stone2,P.gold})[(i+j)%5+1]
    rect(cc,x,y+29-hh,10,hh); rect(P.ink,x+1,y+27,8,1)
    line(P.paper,.7,x+3,y+31-hh,x+3,y+25)
   end
   rect(P.wood2,xx,y+29,133,4)
  end
 end
 window(195,12,90,64,s)
 rect(P.wood,156,109,168,13); rect(P.wood,165,122,8,42); rect(P.wood,307,122,8,42)
 poly(P.paper,177,98,221,94,240,100,259,94,303,98,300,111,259,108,240,113,221,108,180,111)
 line(P.shadow,.9,240,100,240,113)
 for i=0,2 do line(P.shadow,.7,185,101+i*3,219,99+i*3); line(P.shadow,.7,260,99+i*3,295,101+i*3) end
 V.candle(313,85,t,1)
end

local function sky(t,s)
 local n=night(s)
 local c=n and {.31,.38,.48} or weather(s)=="Chuva" and {.65,.71,.72} or {.76,.84,.81}
 rect(c,0,0,W,H)
 if n then
  circle(P.cream,405,24,12); circle(c,410,19,10)
  for i=1,12 do circle(P.paper,(i*71)%468+6,8+(i*13)%39,.65) end
 else
  if weather(s)~="Chuva" then circle(P.cream,403,25,13) end
 end
 -- Nuvens de contorno simples, deslocamento lento e contínuo.
 for i=0,2 do
  local x=mod(t*(weather(s)=="Vento forte" and 5 or 1.5)+i*190,580)-60
  local y=13+i%2*16
  local cc=n and {.43,.48,.55} or {.90,.91,.85}
  ellipse(cc,x,y+6,31,6); ellipse(cc,x-9,y+2,13,8); ellipse(cc,x+9,y,15,10)
 end
end
local function mountains()
 poly(P.shadow,0,83,58,28,112,72,165,23,222,78,280,39,341,76,405,22,480,83,480,119,0,119)
 poly(P.stone2,37,49,58,28,79,50,60,45,51,55)
 poly(P.stone2,143,45,165,23,189,48,168,43,159,50)
 poly(P.stone2,383,47,405,22,429,48,405,42,396,53)
 poly(P.green,0,101,85,67,173,106,265,79,348,109,480,78,480,142,0,142)
end
local function tree(x,y,t,phase)
 local sway=sin(t*1.7+phase)*1.4
 rect(P.wood,x-2,y-19,4,19)
 poly(P.green,x+sway,y-59,x-13,y-35,x-7,y-35,x-18,y-15,x+17,y-15,x+8,y-35,x+13,y-35)
 line(P.ink,.7,x,y-13,x,y)
end
local function house(x,y,w,h,t,s)
 rect(P.cream,x,y-h,w,h)
 outline(P.wood,x,y-h,w,h,1)
 poly(P.red,x-4,y-h,x+w*.47,y-h-21,x+w+4,y-h)
 line(P.wood,1,x-4,y-h,x+w*.47,y-h-21,x+w+4,y-h)
 rect(P.wood,x+w*.41,y-19,12,19)
 for _,dx in ipairs({6,w-17}) do
  rect(P.ink,x+dx,y-h+9,11,13)
  rect(night(s) and P.gold or P.water2,x+dx+2,y-h+11,7,9)
  line(P.wood,.8,x+dx+5.5,y-h+11,x+dx+5.5,y-h+20)
 end
end
local function water(t,y,h)
 rect(P.water,0,y,W,h)
 for i=0,11 do
  local x=mod(i*47+t*(7+i%3),W+32)-16
  local yy=y+4+(i*11)%(math.max(1,h-8))
  local a=sin(t*2+i)*2
  line(P.water2,.9,x,yy,x+6,yy+a*.25,x+13,yy,x+19,yy)
 end
end
local function exteriorWeather(t,s,snow)
 local w=weather(s)
 if snow then
  for i=1,29 do
   local y=mod(i*41+t*(7+i%5),H)
   local x=mod(i*83+sin(t*.7+i)*7+t*4,W)
   color(P.paper,.83); lg.circle("fill",x,y,i%4==0 and 1.4 or .8,8)
  end
 elseif w=="Chuva" then
  for i=1,34 do
   local y=mod(i*43+t*(75+i%5*4),H+12)-6
   local x=mod(i*79+t*13,W)
   color(P.water2,.76); lg.setLineWidth(.8); lg.line(x,y,x-3,y+8)
  end
  for i=1,7 do
   local p=mod(t*1.7+i*.19,1)
   if p<.42 then color(P.water2,1-p*2); lg.setLineWidth(.7); lg.ellipse("line",mod(i*79,W),142+i%3*5,p*9+1,p*2+.5) end
  end
 elseif w=="Neblina" then
  for i=1,3 do
   color(P.paper,.17); lg.rectangle("fill",mod(t*4+i*143,640)-100,65+i*16,240,5)
  end
 elseif w=="Vento forte" then
  for i=1,8 do
   local x=mod(t*28+i*73,W+20)-10
   local y=90+mod(i*11+t*3,65)
   line(P.leaf,1.4,x,y,x+3,y+sin(t*4+i)*1.4)
  end
 end
end
local function demonHall(t,s,id)
 rect(P.dark,0,0,W,H)
 rect({.43,.40,.46},0,108,W,56)
 for _,xx in ipairs({20,101,359,440}) do
  rect(P.ink,xx,0,19,113)
  rect(P.purple,xx+3,8,4,98)
  rect(P.shadow,xx-4,104,27,9)
 end
 arch(194,9,92,102,{.26,.29,.37})
 for i=0,2 do
  local x=206+i*34
  rect(P.ink,x,34,15,47)
  rect(s.flags and s.flags.war_resolved and P.water or P.shadow,x+3,38,9,39)
 end
 flag(70,19,t,P.purple,45); flag(389,19,t,P.purple,45)
 rect(P.wood,150,109,180,12)
 rect(P.wood,161,121,8,34); rect(P.wood,311,121,8,34)
 poly(P.paper,167,102,207,96,241,102,283,96,313,102,309,112,167,112)
 line(P.red,.9,176,103,210,106,245,101,289,106)
 V.candle(166,86,t,1); V.candle(316,86,t,3)
 for _,xx in ipairs({133,347}) do
  local sway=sin(t*2.2+xx)*2
  rect(P.stone,xx-4,88,8,30)
  poly(P.ink,xx-10,85,xx+10,85,xx+5,90,xx-5,90)
  poly(P.purple,xx-5,83,xx-6,75,xx+sway,63,xx+5,75,xx+5,83)
  poly(P.cream,xx-2,81,xx+sway*.3,72,xx+2,81)
 end
end
local function town(t,s,id)
 sky(t,s)
 mountains()
 rect(P.green,0,99,W,65)
 -- Torres e telhados em silhuetas planas, sem perspectiva 3D.
 for i=0,6 do house(i*74-7,118,57+(i%2)*5,35+(i*7)%21,t,s) end
 rect(P.stone,0,119,W,22)
 for i=0,10 do line(P.shadow,.7,i*46,119,i*46-8,140) end
 water(t,141,23)
 rect(P.wood,77,127,34,21); line(P.ink,1,77,127,111,127)
 for i=0,3 do line(P.ink,.65,80+i*9,127,80+i*9,148) end
 exteriorWeather(t,s,false)
end
local function road(t,s,id)
 sky(t,s); mountains()
 local winter=id and id:match("^winter_")~=nil
 rect(winter and P.stone2 or P.green,0,102,W,62)
 poly(winter and P.paper or P.cream,0,164,140,110,204,107,235,164)
 for i=0,5 do tree(17+i*93,109+(i%2)*18,t,i*1.8) end
 if id=="forest" or id=="victory" or id and id:match("^sewer_") then
  water(t,133,31)
  rect(P.wood,186,110,104,10)
  rect(P.wood,190,120,6,27); rect(P.wood,280,120,6,27)
  for i=0,7 do line(P.ink,.7,190+i*13,110,190+i*13,119) end
  if id=="forest" and not (s.flags and s.flags.slime_cleared) then
   local bob=sin(t*2)*1.4
   ellipse(P.water,326,126,17+bob,10-bob*.5)
   circle(P.water2,326,124,4)
   circle(P.ink,321,123,1); circle(P.ink,331,123,1)
  end
 else
  rect(P.wood,274,125,46,16)
  rect(P.cream,278,113,35,14)
  line(P.wood,1,277,113,312,113)
  circle(P.ink,283,144,7,2); circle(P.ink,312,144,7,2)
  line(P.wood,2,320,137,336,130)
  flag(350,88,t,P.red,24)
 end
 exteriorWeather(t,s,winter)
end
local function village(t,s,id)
 sky(t,s); mountains(); rect(P.green,0,100,W,64)
 poly(P.cream,154,164,210,106,267,106,338,164)
 for i=0,4 do house(10+i*98,124+(i%2)*6,60,39+(i%3)*6,t,s) end
 rect(P.stone,210,119,56,25)
 ellipse(P.shadow,238,119,28,8); ellipse(P.water,238,119,23,5)
 line(P.water2,1.1,228,117,241+sin(t*2)*3,119,249,117)
 for i=0,2 do
  local xx=52+i*170
  rect(P.wood,xx,122,3,24)
  rect(P.ink,xx-3,117,9,10)
  if s.flags and s.flags.war_resolved then rect(P.gold,xx-1,119,5,6) end
 end
 exteriorWeather(t,s,false)
end
local function cave(t,s,id)
 rect(P.dark,0,0,W,H)
 poly(P.shadow,0,0,91,0,135,25,105,52,75,69,92,101,32,133,0,133)
 poly(P.shadow,480,0,392,0,352,30,371,64,401,87,385,112,480,140)
 poly(P.stone,0,123,70,117,138,128,228,114,339,126,480,118,480,164,0,164)
 for i=0,3 do
  local x=27+i*31
  poly(P.water,x,120,x-5,106-i%2*9,x+3,94-i%2*10,x+10,109,x+8,120)
  line(P.water2,.8,x+3,98-i%2*10,x+3,119)
 end
 if id=="vault" then
  rect(P.wood,162,95,156,15); rect(P.wood,172,110,8,35); rect(P.wood,300,110,8,35)
  for i=0,5 do
   local x=174+i*24
   poly(P.water,x,94,x+7,61+(i%3)*8,x+14,94)
   line(P.water2,1,x+7,65+(i%3)*8,x+7,93)
  end
  line(P.water2,1,182,94,229,103,245,92,294,97)
 elseif id=="source_1" or id and id:match("^source_") then
  water(t,132,32)
  rect(P.stone,163,12,154,120)
  outline(P.ink,163,12,154,120,1.5)
  rect(P.shadow,181,27,118,76)
  for _,x in ipairs({206,274}) do
   rect(P.ink,x-8,34,16,94)
   rect(P.water,x-5,37,10,91)
   for i=0,5 do
    local yy=37+mod(i*17+t*15,89)
    rect(P.water2,x-2,yy,4,3)
   end
  end
  if not (s.flags and s.flags.conduit_solved) then rect(P.wood,264,66,20,28); outline(P.ink,264,66,20,28,1) end
  circle(P.stone2,240,64,12); circle(P.ink,240,64,10,1)
  line(P.ink,1.3,240,64,240+sin(t*.8)*7,57)
 elseif id=="dragon" or id and id:match("^azura_") then
  for i=0,12 do ellipse(P.gold,160+i*14,132+(i%3)*5,10,3) end
  poly(P.purple,175,121,191,92,215,114,240,90,266,121)
  rect(P.wood,213,80,54,7); rect(P.cream,220,73,40,6)
  V.candle(273,57,t,1)
 elseif id and (id:match("^mine_") or id=="temple_5") then
  rect(P.wood,157,17,12,114); rect(P.wood,311,17,12,114); rect(P.wood,157,17,166,9)
  line(P.ink,2,194,164,225,85); line(P.ink,2,286,164,255,85)
  for i=0,5 do line(P.wood,3,194+i*5,160-i*12,286-i*5,160-i*12) end
  for i=0,4 do poly(P.water,350+i*13,122,350+i*13+4,83-i%3*10,350+i*13+9,122) end
 else
  arch(189,15,102,114,P.shadow)
  rect(P.stone2,208,49,64,79)
  for i=0,2 do
   circle(P.shadow,224+i*16,82,7)
   line(P.paper,1,224+i*16,77,224+i*16,87)
  end
  stand(152,77,t,1); stand(328,77,t,2)
 end
end
local function observatory(t,s,id)
 rect(P.dark,0,0,W,H)
 arch(152,-15,176,151,{.23,.31,.43})
 for i=0,23 do
  local x=166+(i*71)%149
  local y=12+(i*39)%105
  color(P.paper,.62+sin(t*1.5+i)*.28); lg.circle("fill",x,y,i%7==0 and 1.4 or .75,12)
 end
 line(P.water2,.8,185,42,219,24,251,54,292,37)
 for _,p in ipairs({{185,42},{219,24},{251,54},{292,37}}) do circle(P.paper,p[1],p[2],2) end
 rect(P.stone,0,136,W,28)
 rect(P.wood,155,118,170,8); rect(P.wood,168,126,8,38); rect(P.wood,304,126,8,38)
 ellipse(P.shadow,240,116,40,11)
 ellipse(P.water,240,112,33,9,1)
 local a=t*.18
 line(P.water2,1,240+cos(a)*30,112+sin(a)*7,240-cos(a)*30,112-sin(a)*7)
 V.candle(136,109,t,2); V.candle(344,109,t,4)
end
local function battlefield(t,s,id)
 sky(t,s); mountains()
 rect(P.shadow,0,108,W,56)
 rect(P.stone,194,57,92,83)
 for i=0,5 do rect(P.stone,194+i*17,50,10,9) end
 arch(220,78,40,62,P.dark)
 for i=0,2 do
  local x=35+i*46
  flag(x,70+i%2*5,t,P.red,40)
  rect(P.dark,x-4,118,8,17)
  circle(P.dark,x,114,4)
  line(P.ink,1,x+6,104,x+6,138)
  local xx=445-i*46
  flag(xx-20,70+i%2*5,t,P.purple,40)
  rect(P.dark,xx-4,118,8,17)
  circle(P.dark,xx,114,4)
  line(P.ink,1,xx+6,104,xx+6,138)
 end
 if not (s.flags and s.flags.war_resolved) then runeRing(240,74,t,34,12,true) end
 exteriorWeather(t,s,false)
end

local exact={
 start="hall",castle="hall",crown="hall",armory="hall",royal_trial="hall",royal_reform="hall",
 town="town",market="town",guild="town",rumors="town",witness="town",
 talk="tavern",tavern="tavern",tavern_talk="tavern",tavern_end="tavern",tavern_profit="tavern",
 archive="archive",ledger_room="archive",clue_room="archive",map_room="archive",deduction="archive",deduction_fail="archive",
 forest="road",victory="road",road="road",road_saved="road",
 border="village",demoncourt="demonHall",dragon="cave",dragon_test="village",
 ruins="cave",vault="cave",puzzle1="cave",puzzle2="cave",puzzle3="cave",puzzle_fail="cave",
 council="hall",war="battle",peace="hall",demon_end="battle",epilogue="town",
 strategy="village",strategy_report="battle",strategy_win="road",seraphina_talk="demonHall",
 mosaic_open="observatory",chronicle_proof="archive",seals_open="cave",cargo_clear="road",relief_done="village",
 after_3="tavern",after_5="hall",after_6="tavern",after_7="road"
}
local prefixes={
 {"debt_","hall"},{"arena_","battle"},{"ghost_","tavern"},{"cargo_","road"},{"sewer_","road"},
 {"winter_","road"},{"mine_","cave"},{"stars_","observatory"},{"smug_","archive"},{"relief_","village"},
 {"chronicle_","archive"},{"temple_","cave"},{"mirror_","hall"},{"source_","cave"},{"after_","village"},
 {"lilith_","tavern"},{"morgana_","hall"},{"azura_","cave"},{"eleonora_","hall"},{"seraphina_","demonHall"}
}
local painters={hall=hall,demonHall=demonHall,town=town,tavern=tavern,archive=archive,road=road,village=village,cave=cave,observatory=observatory,battle=battlefield}
function V.kind(id)
 if exact[id] then return exact[id] end
 for _,p in ipairs(prefixes) do if id:sub(1,#p[1])==p[1] then return p[2] end end
 return nil
end
function V.height(w)
 return math.max(0,math.min(164,w*H/W))
end
function V.draw(s,x,y,w,h,t)
 if w<=0 or h<=0 then return end
 local kind=V.kind(s.scene)
 if not kind then return end
 lg.push("all")
 -- Preserve o recorte da área rolável do livro e o estado do renderizador.
 lg.intersectScissor(x,y,w,h)
 lg.translate(x,y)
 local scale=math.min(w/W,h/H)
 lg.translate((w-W*scale)/2,(h-H*scale)/2)
 lg.scale(scale,scale)
 unitScale=scale
 rect(P.paper,0,0,W,H)
 painters[kind](t or 0,s,s.scene)
 outline(P.ink,.5,.5,W-1,H-1,1)
 unitScale=1
 lg.pop()
end
V.kinds=painters
return V
