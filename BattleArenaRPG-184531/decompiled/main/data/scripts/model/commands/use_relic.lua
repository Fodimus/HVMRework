local L0_140276, L8_140284 = require, "utils.common"
L0_140276 = L0_140276(L8_140284)
L8_140284 = require
local L8_140284, L2_140278 = L8_140284("model.commands.base"), "model.commands.base"
L2_140278 = require
local L2_140278, L3_140279 = L2_140278("model.defs"), "model.defs"
L3_140279 = require
local L3_140279, L4_140280 = L3_140279("model.hero"), "model.hero"
L4_140280 = require
local L4_140280, L5_140281 = L4_140280("model.titan"), "model.titan"
L5_140281 = require
L5_140281 = L5_140281("model.constants")
local L6_140282 = L0_140276.class, L8_140284
local L6_140282, L7_140283 = L6_140282(L8_140284), L8_140284
L7_140283 = {}
L7_140283.hero_id = {type = "id", table = "units"}
L7_140283.relic_id = {type = "int", optional = true}
L7_140283.relic_tag = {type = "string", optional = true}
L7_140283.slot_id = {type = "number"}
L6_140282.arguments_def = L7_140283

function L7_140283(A0_140285, A1_140286)
  local L3_140287 = L6_140282.baseclass._init, A0_140285, "use_relic"
  local L4_140288 = A0_140285, "use_relic", A1_140286
  L3_140287(L4_140288, "use_relic", A1_140286)
  local L5_140289 = "use_relic"
end

L6_140282._init = L7_140283

function L7_140283(A0_140290, A1_140291)
  local L2_140292
  L2_140292 = L2_140278.units
  L2_140292 = L2_140292.by_id
  L2_140292 = L2_140292[A0_140290.args.hero_id]
  if L2_140292.unit_type == L5_140281.unit_type.hero then
    A0_140290:execute_impl_hero_relic(A1_140291)
  elseif L2_140292.unit_type == L5_140281.unit_type.titan then
    local L3_140293, L4_140294 = A0_140290.execute_impl_titan_relic, A0_140290, A1_140291
    L3_140293(L4_140294, A1_140291)
    local L5_140295 = A1_140291
  end
end

L6_140282.execute_impl = L7_140283

function L7_140283(A0_140296, A1_140297)
  local L2_140298, L3_140299, L4_140300
  L2_140298 = A0_140296.args
  local L2_140298, L8_140304, L10_140306 = L2_140298.hero_id, nil, nil
  L3_140299 = A0_140296.args
  L3_140299 = L3_140299.slot_id
  L4_140300 = A0_140296.args
  L4_140300 = L4_140300.relic_id
  L8_140304 = L3_140279.check_hero_exist
  L10_140306 = A1_140297
  L8_140304(L10_140306, L2_140298)
  if L4_140300 then
    L8_140304 = A0_140296.args
    L8_140304 = L8_140304.relic_tag
    if not L8_140304 then
      L8_140304 = A0_140296.throw
      L10_140306 = "need argument relic_tag"
      L8_140304(L10_140306)
    end
  end
  L8_140304 = A1_140297.ds
  L8_140304 = L8_140304.heroes
  L8_140304 = L8_140304[L2_140298]
  L10_140306 = L8_140304.get_relics_chain
  local L10_140306, L7_140303 = L10_140306(L8_140304)
  local L9_140305 = L0_140276.ifind, L10_140306, function(A0_140312)
    local L1_140313, L2_140314
    L1_140313 = A0_140312.slot
    L2_140314 = L3_140299
    L1_140313 = L1_140313 == L2_140314
    return L1_140313
  end
  L9_140305 = L9_140305(L10_140306, function(A0_140312)
    local L1_140313, L2_140314
    L1_140313 = A0_140312.slot
    L2_140314 = L3_140299
    L1_140313 = L1_140313 == L2_140314
    return L1_140313
  end)
  if L3_140299 ~= 0 then
    if not L2_140278.relic_chain_slots.by_id[L3_140299] then
    end
    if L4_140300 and (not (L7_140303[L3_140299] or {}).quality or (L7_140303[L3_140299] or {}).quality < L2_140278.relics.by_id[L4_140300].quality) then
    end
  end
  if L9_140305(L10_140306, function(A0_140312)
    local L1_140313, L2_140314
    L1_140313 = A0_140312.slot
    L2_140314 = L3_140299
    L1_140313 = L1_140313 == L2_140314
    return L1_140313
  end) then
    if L2_140278.relics.by_id[L9_140305(L10_140306, function(A0_140312)
      local L1_140313, L2_140314
      L1_140313 = A0_140312.slot
      L2_140314 = L3_140299
      L1_140313 = L1_140313 == L2_140314
      return L1_140313
    end).id] then
    end
  end
  if L4_140300 then
    local L11_140307, L12_140308 = L9_140305(L10_140306, function(A0_140312)
      local L1_140313, L2_140314
      L1_140313 = A0_140312.slot
      L2_140314 = L3_140299
      L1_140313 = L1_140313 == L2_140314
      return L1_140313
    end)
    local L13_140309 = L8_140304.set_relic, L8_140304, L4_140300, A0_140296.args
    local L14_140310 = L8_140304, L4_140300, A0_140296.args.relic_tag, L3_140299
    L13_140309(L14_140310, L4_140300, A0_140296.args.relic_tag, L3_140299)
    local L15_140311 = L4_140300
  end
end

L6_140282.execute_impl_hero_relic = L7_140283

function L7_140283(A0_140315, A1_140316)
  local L2_140317, L3_140318, L4_140319
  L2_140317 = A0_140315.args
  local L2_140317, L8_140323 = L2_140317.hero_id, nil
  L3_140318 = A0_140315.args
  L3_140318 = L3_140318.slot_id
  L4_140319 = A0_140315.args
  L4_140319 = L4_140319.relic_id
  L8_140323 = L4_140280.check_exist
  L8_140323(A1_140316, L2_140317)
  if L4_140319 then
    L8_140323 = A0_140315.args
    L8_140323 = L8_140323.relic_tag
    if not L8_140323 then
      L8_140323 = A0_140315.throw
      L8_140323("need argument relic_tag")
    end
  end
  L8_140323 = A1_140316.ds
  L8_140323 = L8_140323.titans
  L8_140323 = L8_140323[L2_140317]
  local L6_140321, L7_140322 = L8_140323:get_relics_chain()
  local L9_140324 = L0_140276.ifind, L6_140321, function(A0_140331)
    local L1_140332, L2_140333
    L1_140332 = A0_140331.slot
    L2_140333 = L3_140318
    L1_140332 = L1_140332 == L2_140333
    return L1_140332
  end
  L9_140324 = L9_140324(L6_140321, function(A0_140331)
    local L1_140332, L2_140333
    L1_140332 = A0_140331.slot
    L2_140333 = L3_140318
    L1_140332 = L1_140332 == L2_140333
    return L1_140332
  end)
  if L3_140318 ~= 0 then
    local L10_140325 = L9_140324(L6_140321, function(A0_140331)
      local L1_140332, L2_140333
      L1_140332 = A0_140331.slot
      L2_140333 = L3_140318
      L1_140332 = L1_140332 == L2_140333
      return L1_140332
    end)
    A0_140315.throw("wrong slot id")
  end
  if L10_140325 then
    if L2_140278.titans_relics.by_id[L10_140325.id] then
    end
  end
  if L4_140319 then
    if not L2_140278.titans_relics.by_id[L4_140319] then
    end
    local L11_140326, L12_140327 = L2_140278.titans_relics.by_id[L4_140319], L8_140323.set_relic, L8_140323, L4_140319
    local L13_140328 = L8_140323, L4_140319, A0_140315.args
    local L14_140329 = L4_140319, A0_140315.args.relic_tag, L3_140318
    L12_140327(L13_140328, L14_140329, A0_140315.args.relic_tag, L3_140318)
    local L15_140330 = A0_140315.args.relic_tag
  end
end

L6_140282.execute_impl_titan_relic = L7_140283
return L6_140282
