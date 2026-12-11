-- Alvos temporizados, sem dependência gráfica ou áudio externo.
local M={}
M.spells={
 bolt={name="Projétil arcano",cost=5,notes=4,interval=.88,power=15,kind="damage",description="Atravessa a guarda física."},
 barrier={name="Barreira",cost=4,notes=3,interval=.95,kind="guard",description="Reduz o próximo dano conforme a precisão."},
 flame={name="Chama de Elizabeth",cost=8,notes=6,interval=.72,power=25,level=2,kind="damage",description="Grande dano, sequência mais rápida."},
 frost={name="Selo de gelo",cost=7,notes=5,interval=.78,power=12,int=8,kind="freeze",description="Boa precisão impede a reação inimiga."},
 mend={name="Restauração",cost=6,notes=4,interval=.90,power=24,level=2,kind="heal",description="Recupera vida; o inimigo ainda pode reagir."}
}
M.order={"bolt","barrier","flame","frost","mend"}
local points={{.22,.22},{.5,.22},{.78,.22},{.22,.5},{.5,.5},{.78,.5},{.22,.78},{.5,.78},{.78,.78}}
function M.new(id,int,rng)
 local d=assert(M.spells[id]); rng=rng or math.random
 local a={id=id,time=0,index=1,notes={},score=0,perfect=0,good=0,miss=0,feedback="",window=math.min(.30,.20+math.max(0,int-6)*.012),radius=.105}
 local prev=0
 for i=1,d.notes do
  local j=rng(1,#points); if j==prev then j=j%#points+1 end; prev=j
  a.notes[i]={x=points[j][1],y=points[j][2],at=1.0+(i-1)*d.interval}
 end
 return a
end
function M.current(a) return a.notes[a.index] end
local function finish(a,score,label)
 a.score=a.score+score; a.feedback=label
 if score==1 then a.perfect=a.perfect+1 elseif score>0 then a.good=a.good+1 else a.miss=a.miss+1 end
 a.index=a.index+1
 if a.index>#a.notes then a.done=true end
end
function M.update(a,dt)
 if a.done then return end
 a.time=a.time+math.max(0,dt)
 while not a.done and a.time>M.current(a).at+a.window do finish(a,0,"Perdeu!") end
end
function M.tap(a,x,y)
 if a.done then return false end
 local n=M.current(a); local dx,dy=x-n.x,y-n.y
 if dx*dx+dy*dy>a.radius*a.radius then return false end
 local delta=math.abs(a.time-n.at)
 if delta<=a.window*.45 then finish(a,1,"Perfeito!")
 elseif delta<=a.window then finish(a,.7,"Bom!")
 elseif a.time>=n.at-.55 then finish(a,0,"Cedo demais!")
 else return false end
 return true
end
function M.result(a) return a.score/#a.notes end
return M