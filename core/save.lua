local S={}
-- Length-prefixed format: no load(), eval or executable save files.
local function encode(v)
 local t=type(v)
 if t=="table" then local a={}; local n=0; for k,x in pairs(v) do n=n+1; a[#a+1]=encode(k); a[#a+1]=encode(x) end; return "t"..n..":"..table.concat(a) end
 if t=="boolean" then return v and "b1" or "b0" end
 assert(t=="number" or t=="string")
 local x=tostring(v); return (t=="number" and "n" or "s")..#x..":"..x
end
local function decode(s,p,depth)
 assert(depth<40); local tag=s:sub(p,p); p=p+1
 if tag=="b" then local b=s:sub(p,p); assert(b=="0" or b=="1"); return b=="1",p+1 end
 local q=s:find(":",p,true); assert(q and q-p<10)
 local n=tonumber(s:sub(p,q-1)); assert(n and n>=0 and n%1==0 and n<=#s); p=q+1
 if tag=="t" then local out={}; for j=1,n do local k,v; k,p=decode(s,p,depth+1); v,p=decode(s,p,depth+1); assert(type(k)=="string" or type(k)=="number"); out[k]=v end; return out,p end
 assert(tag=="n" or tag=="s"); assert(p+n-1<=#s); local v=s:sub(p,p+n-1); if tag=="n" then v=assert(tonumber(v)); assert(v==v and math.abs(v)<math.huge) end; return v,p+n
end
function S.pack(v) return encode(v) end
function S.unpack(raw)
 local ok,v,p=pcall(decode,raw,1,0)
 if ok and p==#raw+1 and type(v)=="table" and v.version==1 then return v end
end
-- A história 0.4 possui progressão diferente. O arquivo anterior permanece intacto.
S.filename="save-v04.dat"
function S.write(s) return love.filesystem.write(S.filename,S.pack(s)) end
function S.read()
 local raw=love.filesystem.read(S.filename)
 if raw then local state=S.unpack(raw); if state and state.storyRevision==4 then return state end end
end
function S.previousName()
 local raw=love.filesystem.read("save.dat")
 if not raw then return nil end
 local previous=S.unpack(raw)
 if previous and type(previous.name)=="string" and #previous.name<=96 then return previous.name end
end
return S