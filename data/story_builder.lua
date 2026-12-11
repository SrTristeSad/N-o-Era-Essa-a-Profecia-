-- Pequena API de autoria. Cada bloco é narração (string) ou {speaker, fala}.
-- As condições e recompensas são dados, nunca código executado pelo roteiro.
return function(W)
 local H={}
 function H.C(label,to,options)
  local c=options or {}; c.label=label; c.to=to; return c
 end
 local function blocksFor(paragraphs)
  local blocks={}
  if type(paragraphs)=="string" then paragraphs={paragraphs} end
  for _,p in ipairs(paragraphs) do
   if type(p)=="string" then blocks[#blocks+1]={text=p}
   else
    assert(W.speakers[p[1]],"Interlocutor desconhecido: "..tostring(p[1]))
    blocks[#blocks+1]={speaker=p[1],text=p[2]}
   end
  end
  return blocks
 end
 function H.S(id,title,paragraphs,choices,puzzle)
  assert(not W.scenes[id],"Cena duplicada: "..id)
  W.scenes[id]={title=title,blocks=blocksFor(paragraphs),choices=choices,puzzle=puzzle}
 end
 function H.R(id,requires,paragraphs)
  local s=assert(W.scenes[id]); s.alternatives=s.alternatives or {}
  s.alternatives[#s.alternatives+1]={requires=requires,blocks=blocksFor(paragraphs)}
 end
 function H.A(id,c) table.insert(assert(W.scenes[id]).choices,c) end
 function H.V(id,requires,text)
  local s=assert(W.scenes[id]); s.variants=s.variants or {}
  s.variants[#s.variants+1]={requires=requires,text=text}
 end
 return H
end