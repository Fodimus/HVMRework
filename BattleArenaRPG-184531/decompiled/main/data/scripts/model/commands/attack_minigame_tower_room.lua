local L0_128085, L5_128090 = require, "utils.common"
L0_128085 = L0_128085(L5_128090)
L5_128090 = require
local L5_128090, L2_128087 = L5_128090("model.commands.base"), "model.commands.base"
L2_128087 = require
L2_128087 = L2_128087("model.defs")
local L3_128088 = L0_128085.class, L5_128090
local L3_128088, L4_128089 = L3_128088(L5_128090), L5_128090
L4_128089 = {}
L4_128089.tower_id = {type = "number"}
L4_128089.room_id = {type = "number"}
L3_128088.arguments_def = L4_128089

function L4_128089(A0_128091, A1_128092)
  local L3_128093 = L3_128088.baseclass._init, A0_128091, "attack_minigame_tower_room"
  local L4_128094 = A0_128091, "attack_minigame_tower_room", A1_128092
  L3_128093(L4_128094, "attack_minigame_tower_room", A1_128092)
  local L5_128095 = "attack_minigame_tower_room"
end

L3_128088._init = L4_128089

function L4_128089(A0_128096, A1_128097)
  local L2_128098
  L2_128098 = L2_128087.minigame_towers
  L2_128098 = L2_128098.by_id
  L2_128098 = L2_128098[A0_128096.args.tower_id]
  if not L2_128098 then
    A0_128096.throw("No tower: " .. tostring(A0_128096.args.tower_id))
  end
  local L3_128099 = A1_128097.ds.minigame_towers[L2_128098.id]:get_common_data()
  if L3_128099.stage >= L3_128099.total_stages then
    A0_128096.throw("Tower is completed")
  end
  local L4_128100 = A1_128097.ds.user.check_chapter_unlock, A1_128097.ds.user, L2_128098.chapter_id
  L4_128100 = L4_128100(A1_128097.ds.user, L2_128098.chapter_id, 1)
  if not L4_128100 then
    A0_128096.throw("Chapter locked: " .. L2_128098.chapter_id)
  end
  local L5_128101 = A1_128097.ds.campaign_trophy_road:calc_all_stars()
  if L5_128101 < L3_128099.need_stars then
    local L6_128102 = A0_128096.throw, "Need stars: "
    L6_128102("Need stars: " .. L3_128099.need_stars)
  end
  L6_128102 = A1_128097.ds
  L6_128102 = L6_128102.minigame_towers
  L6_128102 = L6_128102[A0_128096.args.tower_id]
  local L7_128103, L8_128104 = L6_128102.attack_room, L6_128102, A0_128096.args
  L7_128103, L8_128104 = L7_128103(L8_128104, A0_128096.args.room_id)
  if L8_128104 then
    local L9_128105 = A0_128096.throw, "Attack error: "
    local L12_128108 = "Attack error: ", tostring(L8_128104)
    L12_128108 = L12_128108 .. tostring(L8_128104)
    L9_128105(L12_128108)
  end
  A0_128096.win = L7_128103
end

L3_128088.execute_impl = L4_128089
return L3_128088
