local M={}
local weather={"Céu limpo","Chuva","Neblina","Vento forte"}
function M.ensure(s)
 s.world=s.world or {day=math.floor(s.minutes/1440)+1,weather="Céu limpo",threat=15,prosperity=65,news={},factions={crown=0,demons=0,guild=0},visits={}}
 return s.world
end
function M.advance(s,old,notify)
 local w=M.ensure(s)
 local day=math.floor(s.minutes/1440)+1
 for d=w.day+1,day do
  w.day=d; w.weather=weather[(d-1)%#weather+1]
  if not s.flags.war_resolved then
   w.threat=math.min(100,w.threat+5)
   w.prosperity=math.max(10,w.prosperity-2)
  else
   w.threat=math.max(0,w.threat-8)
   w.prosperity=math.min(90,w.prosperity+3)
  end
  if s.flags.tavern_owner then w.tavernProfit=(w.tavernProfit or 0)+math.max(1,math.floor(w.prosperity/10)) end
  local msg="Dia "..d..": "..w.weather..". "
  if s.flags.war_resolved then msg=msg.."As rotas estão sendo reconstruídas."
  elseif s.flags.war_started then msg=msg.."Os postos aguardam a resolução do conflito na estação."
  elseif w.threat>=65 then msg=msg.."Aumenta a chegada de refugiados a Valdória."
  elseif w.threat>=30 then msg=msg.."A coroa mobiliza tropas na fronteira."
  else msg=msg.."Mercadores chegam à cidade." end
  table.insert(w.news,1,msg); if #w.news>12 then table.remove(w.news) end
  notify(s,msg)
 end
end
function M.period(s)
 local h=math.floor(s.minutes/60)%24
 if h<6 or h>=22 then return "Madrugada" elseif h<12 then return "Manhã" elseif h<18 then return "Tarde" else return "Noite" end
end
function M.price(s,base)
 local w=M.ensure(s)
 return math.max(1,math.floor(base*(1+w.threat/150)+.5))
end
function M.context(s)
 local w=M.ensure(s)
 local p=M.period(s)
 local activity=p=="Manhã" and "Os comerciantes abrem as portas." or p=="Tarde" and "A praça está movimentada." or p=="Noite" and "As tavernas se enchem." or "As ruas estão silenciosas."
 return p.." · "..w.weather..". "..activity
end
return M