local U={}
local P=require("core.puzzles")
local M=require("core.magic")
local function rgb(r,g,b,a) love.graphics.setColor(r,g,b,a or 1) end
local function box(x,y,w,h,r,g,b,radius)
 rgb(r,g,b); love.graphics.rectangle("fill",x,y,w,h,radius or 5,radius or 5)
end
local function center(t,x,y,w,font,r,g,b)
 love.graphics.setFont(font); rgb(r or .20,g or .16,b or .12)
 love.graphics.printf(t,x,y,w,"center")
end
local function printAt(t,x,y,w,font)
 love.graphics.setFont(font); rgb(.23,.19,.15)
 love.graphics.printf(t,x,y,w)
 local _,lines=font:getWrap(t,w)
 return math.max(1,#lines)*font:getHeight()*font:getLineHeight()
end
function U.puzzle(p,d,x,y,w,fonts,action,register)
 y=y+printAt(d.help,x,y,w,fonts.small)+14
 if d.kind=="pipes" or d.kind=="slide" then
  local size=math.min(w,330)
  local cell=size/d.cols; local bx=x+(w-size)/2
  for i,v in ipairs(p.tiles) do
   local idx=i; local col=(i-1)%d.cols; local row=math.floor((i-1)/d.cols)
   local px,py=bx+col*cell,y+row*cell
   box(px+2,py+2,cell-4,cell-4,.89,.85,.77)
   if d.kind=="pipes" then
    local cx,cy=px+cell/2,py+cell/2
    rgb(.36,.42,.40); love.graphics.setLineWidth(math.max(5,cell*.11))
    for _,dir in ipairs({{1,0,-1},{2,1,0},{4,0,1},{8,-1,0}}) do
     if P.has(v,dir[1]) then love.graphics.line(cx,cy,cx+dir[2]*cell/2,cy+dir[3]*cell/2) end
    end
    rgb(.22,.48,.62); love.graphics.circle("fill",cx,cy,cell*.085)
    if i==d.source then rgb(.18,.52,.72); love.graphics.circle("fill",px+4,cy,7) end
    if i==d.sink then rgb(.78,.56,.17); love.graphics.circle("fill",px+cell-4,cy,7) end
   elseif v~=0 then
    box(px+5,py+5,cell-10,cell-10,.73,.59,.37)
    center(tostring(v),px,py+(cell-fonts.title:getHeight())/2,cell,fonts.title,1,1,1)
   end
   register(px,py,cell,cell,function() action("tile",idx) end)
  end
  y=y+cell*d.rows+10
  if d.kind=="pipes" then y=y+printAt("Azul: entrada  ·  Dourado: saída",x,y,w,fonts.tiny)+8 end
 elseif d.kind=="order" then
  for i,v in ipairs(p.tiles) do
   local idx=i; local chosen=p.selected==i
   box(x,y,w,44,chosen and .75 or .91,chosen and .81 or .87,chosen and .88 or .79)
   center(i..".  "..v,x,y+12,w,fonts.choice)
   register(x,y,w,44,function() action("tile",idx) end); y=y+50
  end
 elseif d.kind=="balance" then
  local l,r,u=P.totals(d,p)
  local half=(w-8)/2
  box(x,y,half,58,.82,.87,.92); box(x+half+8,y,half,58,.94,.84,.68)
  center("Esquerda",x,y+8,half,fonts.small); center(l.." / "..d.target,x,y+30,half,fonts.heading)
  center("Direita",x+half+8,y+8,half,fonts.small); center(r.." / "..d.target,x+half+8,y+30,half,fonts.heading)
  y=y+68
  for i,v in ipairs(p.tiles) do
   local idx=i; local label=({"Depósito","Esquerda","Direita"})[v+1]
   local col=(i-1)%2; local px=x+col*(half+8)
   local py=y+math.floor((i-1)/2)*62
   if v==1 then box(px,py,half,54,.82,.87,.92)
   elseif v==2 then box(px,py,half,54,.94,.84,.68)
   else box(px,py,half,54,.90,.87,.81) end
   center("Peso "..d.weights[i],px,py+5,half,fonts.heading)
   center(label,px,py+30,half,fonts.tiny)
   register(px,py,half,54,function() action("tile",idx) end)
  end
  y=y+math.ceil(#p.tiles/2)*62
  y=y+printAt("No depósito: "..u,x,y,w,fonts.small)+8
 end
 love.graphics.setLineWidth(1)
 y=y+printAt("Movimentos: "..p.moves.."  ·  Tentativas: "..p.attempts,x,y,w,fonts.tiny)+8
 if p.feedback then y=y+printAt(p.feedback,x,y,w,fonts.small)+10 end
 local half=(w-8)/2
 box(x,y,half,42,.83,.74,.59); box(x+half+8,y,half,42,.90,.87,.81)
 center("Testar mecanismo",x,y+12,half,fonts.tiny)
 center("Reiniciar",x+half+8,y+12,half,fonts.tiny)
 register(x,y,half,42,function() action("check") end)
 register(x+half+8,y,half,42,function() action("reset") end)
 return y+54
end
function U.magic(a,w,h,fonts)
 box(0,0,w,h,.12,.15,.22,0)
 local d=M.spells[a.id]
 center(d.name,0,20,w,fonts.title,.95,.91,.80)
 center("Toque no alvo quando o anel alcançar o círculo.",12,62,w-24,fonts.small,.87,.89,.94)
 local size=math.min(w-28,h-172,540); local x=(w-size)/2; local y=98
 box(x,y,size,size,.18,.22,.31,10)
 rgb(.25,.30,.40); love.graphics.setLineWidth(1)
 for i=1,2 do
  local p=i*size/3; love.graphics.line(x+p,y,x+p,y+size); love.graphics.line(x,y+p,x+size,y+p)
 end
 local n=M.current(a); local rad=a.radius*size
 if n then
  local nxt=a.notes[a.index+1]
  if nxt then
   rgb(.43,.49,.63,.65); love.graphics.circle("line",x+nxt.x*size,y+nxt.y*size,rad)
   center(tostring(a.index+1),x+nxt.x*size-rad,y+nxt.y*size-fonts.small:getHeight()/2,rad*2,fonts.small,.65,.69,.78)
  end
  local cx,cy=x+n.x*size,y+n.y*size
  local delta=n.at-a.time; local factor=1+math.max(0,math.min(.85,delta))/.85*1.05
  local ready=math.abs(delta)<=a.window
  rgb(ready and .43 or .32,ready and .80 or .53,ready and .58 or .84)
  love.graphics.circle("fill",cx,cy,rad)
  rgb(.95,.91,.79); love.graphics.setLineWidth(3); love.graphics.circle("line",cx,cy,rad)
  rgb(.88,.73,.39); love.graphics.setLineWidth(2); love.graphics.circle("line",cx,cy,rad*factor)
  center(tostring(a.index),cx-rad,cy-fonts.heading:getHeight()/2,rad*2,fonts.heading,1,1,1)
 end
 love.graphics.setLineWidth(1)
 center(a.done and ("Precisão: "..math.floor(M.result(a)*100+.5).."%") or (a.feedback=="" and "Prepare-se..." or a.feedback),0,y+size+9,w,fonts.heading,.94,.84,.57)
 center("Perfeitos "..a.perfect.."  ·  Bons "..a.good.."  ·  Erros "..a.miss,0,y+size+35,w,fonts.small,.87,.89,.94)
 return {x=x,y=y,size=size}
end
return U