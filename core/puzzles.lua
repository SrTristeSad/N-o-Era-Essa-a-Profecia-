-- Motor de enigmas manipuláveis; não depende de LÖVE.
local P={}
local function copy(a) local b={}; for i,v in ipairs(a) do b[i]=v end; return b end
-- Bits N=1, E=2, S=4, O=8. Rotação no sentido horário.
local function has(mask,bit) return math.floor(mask/bit)%2==1 end
local function rotate(mask) return (mask*2)%16+(has(mask,8) and 1 or 0) end
P.defs={
 conduit={kind="pipes",title="Conduto da fonte",help="Gire os nove fragmentos. A água deve sair pelo círculo azul, atravessar todas as peças sem vazamentos e chegar ao círculo dourado.",initial={5,5,3,12,5,6,9,5,5},cols=3,rows=3,source=1,sink=9,sourceSide=8,sinkSide=2,win="source_6",flag="conduit_solved",xp=55},
 chronicle={kind="order",title="Cronologia do roubo",help="Toque em duas peças para trocar suas posições. Organize da mais antiga à mais recente. O tratado antecede a retirada; a escassez surge depois dela; a mobilização sucede a escassez.",initial={"Escassez","Mobilização","Tratado","Retirada"},solution={"Tratado","Retirada","Escassez","Mobilização"},win="chronicle_proof",flag="chronicle_solved",xp=35},
 cargo={kind="balance",title="A balança da passagem",help="Toque nos pesos para alternar entre depósito, esquerda e direita. Distribua todos os pesos: cada lado da balança precisa somar 8.",initial={0,0,0,0,0},weights={1,2,3,4,6},target=8,win="cargo_clear",flag="cargo_solved",xp=35},
 mosaic={kind="slide",title="Mosaico das estrelas",help="Deslize uma peça vizinha ao espaço vazio (ou toque nela). Reconstitua o mosaico de 1 a 8, com o vazio no canto inferior direito.",initial={1,2,3,4,0,6,7,5,8},solution={1,2,3,4,5,6,7,8,0},cols=3,rows=3,win="mosaic_open",flag="mosaic_solved",xp=45},
 seals={kind="order",title="A matriz dos quatro selos",help="Reordene as peças: a Lua fica imediatamente depois do Sol; a Chave vem antes do Sol; a Coroa fica por último.",initial={"Coroa","Lua","Chave","Sol"},solution={"Chave","Sol","Lua","Coroa"},win="seals_open",flag="seals_solved",xp=40},
 relief={kind="balance",title="O suprimento da aldeia",help="Distribua as caixas de suprimentos entre duas carroças. Cada uma suporta exatamente 10 unidades. Todas as caixas devem viajar.",initial={0,0,0,0,0,0},weights={1,2,3,4,4,6},target=10,win="relief_done",flag="relief_solved",xp=40}
}
function P.get(s,id)
 local d=assert(P.defs[id]); s.puzzles=s.puzzles or {}
 if not s.puzzles[id] then s.puzzles[id]={tiles=copy(d.initial),moves=0,attempts=0,selected=0} end
 return s.puzzles[id],d
end
local dirs={{-1,0,1,4},{0,1,2,8},{1,0,4,1},{0,-1,8,2}}
local function pipesSolved(d,a)
 local seen={}; local stack={d.source}; local n=0
 if not has(a[d.source],d.sourceSide) or not has(a[d.sink],d.sinkSide) then return false end
 while #stack>0 do
  local i=table.remove(stack)
  if not seen[i] then
   seen[i]=true; n=n+1
   local r=math.floor((i-1)/d.cols); local c=(i-1)%d.cols
   for _,v in ipairs(dirs) do
    if has(a[i],v[3]) then
     local nr,nc=r+v[1],c+v[2]
     if nr<0 or nr>=d.rows or nc<0 or nc>=d.cols then
      if not ((i==d.source and v[3]==d.sourceSide) or (i==d.sink and v[3]==d.sinkSide)) then return false end
     else
      local j=nr*d.cols+nc+1
      if not has(a[j],v[4]) then return false end
      if not seen[j] then stack[#stack+1]=j end
     end
    end
   end
  end
 end
 return seen[d.sink] and n==#a
end
function P.totals(d,p)
 local l,r,unused=0,0,0
 for i,v in ipairs(p.tiles) do if v==1 then l=l+d.weights[i] elseif v==2 then r=r+d.weights[i] else unused=unused+1 end end
 return l,r,unused
end
function P.solved(d,p)
 if d.kind=="pipes" then return pipesSolved(d,p.tiles) end
 if d.kind=="balance" then local l,r,u=P.totals(d,p); return l==d.target and r==d.target and u==0 end
 for i,v in ipairs(d.solution) do if p.tiles[i]~=v then return false end end
 return true
end
function P.act(s,id,action,index)
 local p,d=P.get(s,id)
 if action=="reset" then p.tiles=copy(d.initial); p.selected=0; p.feedback=nil; return true end
 if action=="check" then
  p.attempts=p.attempts+1
  if P.solved(d,p) then p.feedback="Resolvido!"; return true,true end
  p.feedback="O mecanismo ainda não se encaixa. Observe as pistas e tente novamente."; return true,false
 end
 if action~="tile" or type(index)~="number" or index%1~=0 or not p.tiles[index] then return false end
 if d.kind=="pipes" then p.tiles[index]=rotate(p.tiles[index])
 elseif d.kind=="balance" then p.tiles[index]=(p.tiles[index]+1)%3
 elseif d.kind=="order" then
  if p.selected==0 then p.selected=index; return true end
  if p.selected==index then p.selected=0; return true end
  p.tiles[p.selected],p.tiles[index]=p.tiles[index],p.tiles[p.selected]; p.selected=0
 elseif d.kind=="slide" then
  local empty; for i,v in ipairs(p.tiles) do if v==0 then empty=i end end
  local dist=math.abs(math.floor((index-1)/d.cols)-math.floor((empty-1)/d.cols))+math.abs((index-1)%d.cols-(empty-1)%d.cols)
  if dist~=1 then return false end
  p.tiles[empty],p.tiles[index]=p.tiles[index],p.tiles[empty]
 end
 p.moves=p.moves+1; p.feedback=nil; return true
end
P.has=has
return P