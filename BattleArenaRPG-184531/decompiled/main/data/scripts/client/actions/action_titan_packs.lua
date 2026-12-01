local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.titans.season_packs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "client.actions.action_with_animate_btn"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)
L5_1.priority = 11

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "titan_packs"
  L1_2(L2_2, L3_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.titan_packs"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L5_1.on_click = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = A0_2._name
  L1_2.name = L2_2
  L1_2.icon = ""
  L2_2 = {}
  L2_2.window = ""
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = L1_2.icon
  L2_2.icon = L5_2
  L1_2.def = L2_2
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L2_1
    L6_2 = L5_2
    L5_2 = L5_2.get_active_pack
    L7_2 = L3_2.model
    L9_2 = L3_2
    L8_2 = L3_2.server_time
    L8_2, L9_2 = L8_2(L9_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if L5_2 then
      L6_2 = L4_2.active
      L1_2.active = L6_2
      L6_2 = L5_2.start_at
      L1_2.start_at = L6_2
      L6_2 = L5_2.end_at
      L1_2.end_at = L6_2
      L6_2 = L4_2.current_season
      L1_2.current_season = L6_2
      L6_2 = L5_2.sale_def
      L1_2.sale_def = L6_2
      L6_2 = L5_2.pack_idx
      L1_2.pack_idx = L6_2
    end
  end
  return L1_2
end

L5_1.get = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.current_scene
  if L1_2 then
    L1_2 = L4_1.current_scene
    L1_2 = L1_2.name
    if L1_2 == "TitansPveScene" then
      L2_2 = A0_2
      L1_2 = A0_2.get
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2.active
      return L2_2
    end
  end
end

L5_1.need_show_btn = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2.sale_def
  if not L3_2 then
    return L2_2
  end
  L3_2 = ipairs
  L4_2 = L1_2.sale_def
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1
    L9_2 = L8_2
    L8_2 = L8_2.get_titan_with_stone
    L10_2 = L7_2.item_id
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L8_2.id
    L9_2(L10_2, L11_2)
  end
  return L2_2
end

L5_1.fill_units = L6_1
return L5_1
