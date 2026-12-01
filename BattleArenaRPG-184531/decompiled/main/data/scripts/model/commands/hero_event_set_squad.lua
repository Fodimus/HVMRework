local L0_132257, L5_132262 = require, "utils.common"
L0_132257 = L0_132257(L5_132262)
L5_132262 = require
local L5_132262, L2_132259 = L5_132262("model.commands.base"), "model.commands.base"
L2_132259 = require
L2_132259 = L2_132259("model.defs")
local L3_132260 = L0_132257.class, L5_132262
local L3_132260, L4_132261 = L3_132260(L5_132262), L5_132262
L4_132261 = {}
L4_132261.units = {type = "table"}
L3_132260.arguments_def = L4_132261

function L4_132261(A0_132263, A1_132264)
  local L3_132265 = L3_132260.baseclass._init, A0_132263, "hero_event_set_squad"
  local L4_132266 = A0_132263, "hero_event_set_squad", A1_132264
  L3_132265(L4_132266, "hero_event_set_squad", A1_132264)
  local L5_132267 = "hero_event_set_squad"
end

L3_132260._init = L4_132261

function L4_132261(A0_132268, A1_132269)
  local L2_132270
  L2_132270 = A1_132269.ds
  local L2_132270, L6_132274, L7_132275 = L2_132270.actions, nil, nil
  L2_132270 = L2_132270.hero_event
  L7_132275 = L2_132270
  L6_132274 = L2_132270.is_active
  L6_132274 = L6_132274(L7_132275, A1_132269.exec_time)
  if not L6_132274 then
    L6_132274 = A0_132268.throw
    L7_132275 = "event not active"
    L6_132274(L7_132275)
  end
  L7_132275 = A0_132268
  L6_132274 = A0_132268.divide_units
  local L6_132274, L7_132275, L5_132273 = L6_132274(L7_132275, A0_132268.args.units)
  if #L6_132274 < 1 then
  end
  if #L6_132274 > L2_132259.hero_event_settings.start_units then
  end
  if 1 < #L7_132275 then
    local L8_132276 = #L6_132274, L2_132259.hero_event_settings.start_units, A0_132268.throw, "too many pets"
  end
  local L9_132277 = L2_132259.hero_event_settings.start_units, A1_132269.ds.hero_event_squad, A1_132269.ds.hero_event_squad:get_squad()
  if A1_132269.ds.hero_event_squad:get_squad()[1] then
    local L10_132278 = A1_132269.ds.hero_event_squad, A1_132269.ds.hero_event_squad:get_squad(), A0_132268.throw, "squad exist"
  end
  local L11_132279 = A1_132269.ds.hero_event_squad:get_squad(), A1_132269.ds.hero_event_used_units, A1_132269.ds.hero_event_used_units.save_units, A1_132269.ds.hero_event_used_units, A0_132268.args
  local L12_132280, L13_132281 = A1_132269.ds.hero_event_used_units, A1_132269.ds.hero_event_enemy_map, A1_132269.ds.hero_event_enemy_map.on_point_complete, A1_132269.ds.hero_event_enemy_map, A1_132269
  local L14_132282 = A1_132269.ds.hero_event_enemy_map.on_point_complete, A1_132269.ds.hero_event_enemy_map, A1_132269, 1
  L14_132282(A1_132269.ds.hero_event_enemy_map, A1_132269, 1)
  local L15_132283 = A1_132269.ds.hero_event_enemy_map
end

L3_132260.execute_impl = L4_132261
return L3_132260
