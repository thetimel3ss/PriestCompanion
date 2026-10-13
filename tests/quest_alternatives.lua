table.getn = table.getn or function(t) return #t end
-- Run from the repository root: texlua tests/quest_alternatives.lua
local root='./'
local files={'Core/QuestHistory.lua','Data/Quests.lua','UI/SourceDetails.lua','UI/SourceTooltip.lua'}
for _,f in ipairs(files) do assert(loadfile(root..f)) end
local noop=function() end
CreateFrame=function() return {RegisterEvent=noop,SetScript=noop} end
PriestCompanion={Data={},API={},Environment={}}
dofile(root..'Data/Quests.lua')
dofile(root..'Core/QuestHistory.lua')
local history=PriestCompanion.QuestHistory
local completed={}
history.IsCompleted=function(id) return completed[id] == true end
local active=false
PriestCompanion.API.IsQuestInLog=function() return active end
for _,pair in ipairs({{7181,8272},{8272,7181},{7202,8271},{8271,7202}}) do
 completed={}
 assert(history.GetStatus(pair[1],'Quest')=='unknown')
 completed[pair[2]]=true
 local status, blocker=history.GetStatus(pair[1],'Quest')
 assert(status=='blocked' and blocker==pair[2])
 completed[pair[1]]=true
 assert(history.GetStatus(pair[1],'Quest')=='completed')
 active=true
 assert(history.GetStatus(pair[1],'Quest')=='in_progress')
 active=false
end
completed={[8271]=true}
assert(history.GetStatus(7181,'Quest')=='unknown','Opposite faction must not block')
assert(history.GetStatus(1200,'Quest')=='unknown','Unrelated quest must not block')
local f=assert(io.open(root..'UI/SourceDetails.lua'));local src=f:read('*a');f:close()
local start=assert(src:find('local function BuildQuestDetails',1,true))
local finish=assert(src:find('-- Drop Details',start,true))
local body=src:sub(start,finish-1)
local prefix=[[
local PC={Data={QuestChains={test={steps={10,11}}}}}
local CARD_PADDING,CONNECTOR_HEIGHT=10,15
local visibleQuestCards,visibleConnectors=0,0
local rows={}
local title
local sourceTitle={SetText=function(_,s) title=s end}
local scrollChild={SetHeight=function(self,h) self.height=h end}
local function GetSourceInstanceID() end
local function GetInstance() end
local function GetChainLayout(depth) return depth*10,400-depth*10 end
local function noop() end
local function widget() return setmetatable({},{__index=function() return noop end}) end
local function AcquireQuestCard() return widget() end
local function AcquireConnector() local w=widget();w.line=widget();w.label=widget();return w end
local function PopulateQuestCard(card,id,source,item,depth)
 table.insert(rows,{id=id,depth=depth})
 return 70
end
]]
local suffix=[[
BuildQuestAlternatives({{type='quest',questID=11,chainID='test'},{type='quest',questID=20},{type='quest',questID=20}},19108)
assert(#rows==3 and rows[1].id==11 and rows[2].id==10 and rows[3].id==20)
assert(rows[1].depth==0 and rows[2].depth==1 and rows[3].depth==0)
assert(visibleConnectors==1,'No connector between alternative quests')
assert(title=='Alternative Quest Sources')
assert(scrollChild.height==245,'Scroll must include all alternatives')
]]
assert(load(prefix..body..suffix))()
print('PASS: syntax, exclusions in both directions, unknown/completed/active states, faction isolation, alternative rendering, chain depths, deduplication and scroll height')
