local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.resource_label"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.money_get"
L5_1 = L5_1(L6_1)

function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = L1_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.islands
  L1_2 = L0_2
  L0_2 = L0_2.get_level
  L0_2 = L0_2(L1_2)
  L1_2 = nil
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L3_1.islands_mine_chest
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.level
    if L0_2 < L8_2 then
      L1_2 = L7_2.key_cost
      L2_2 = L6_2
      break
    end
  end
  if not L1_2 then
    L3_2 = L3_1.islands_mine_chest
    L3_2 = L3_2.by_id_sorted
    L2_2 = #L3_2
    L3_2 = L3_1.islands_mine_chest
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    L1_2 = L3_2.key_cost
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  if A1_2 == 0 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = 50
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L3_1.islands_mine_chest
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.key_cost
    if A1_2 >= L10_2 then
      L4_2 = L4_2 + 1
    else
      break
    end
  end
  L5_2 = A0_2 * L3_2
  L6_2 = L4_2 * L3_2
  if 0 < L6_2 then
    L7_2 = L3_1.islands_mine_chest
    L7_2 = L7_2.by_id
    L8_2 = L4_2 + 1
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L7_2 = L3_1.islands_mine_chest
      L7_2 = L7_2.by_id
      L8_2 = L4_2 + 1
      L7_2 = L7_2[L8_2]
      L7_2 = L7_2.key_cost
      L8_2 = L3_1.islands_mine_chest
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L4_2]
      L8_2 = L8_2.key_cost
      L7_2 = L7_2 - L8_2
      L8_2 = L3_1.islands_mine_chest
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L4_2]
      L8_2 = L8_2.key_cost
      L8_2 = A1_2 - L8_2
      L9_2 = L8_2 / L7_2
      L9_2 = L3_2 * L9_2
      L6_2 = L6_2 + L9_2
      L9_2 = L6_2 / L5_2
      L10_2 = L3_1.islands_mine_chest
      L10_2 = L10_2.by_id
      L10_2 = L10_2[A0_2]
      L10_2 = L10_2.key_cost
      L2_2 = L9_2 * L10_2
  end
  else
    if 0 < L6_2 then
      L7_2 = L3_1.islands_mine_chest
      L7_2 = L7_2.by_id
      L8_2 = L4_2 + 1
      L7_2 = L7_2[L8_2]
      if not L7_2 then
        L2_2 = A1_2
    end
    elseif L4_2 == 0 then
      L7_2 = L3_1.islands_mine_chest
      L7_2 = L7_2.by_id
      L8_2 = L4_2 + 1
      L7_2 = L7_2[L8_2]
      L7_2 = L7_2.key_cost
      L8_2 = L7_2 - A1_2
      L9_2 = L8_2 / L7_2
      L9_2 = 1 - L9_2
      L6_2 = L3_2 * L9_2
      L9_2 = L6_2 / L5_2
      L10_2 = L3_1.islands_mine_chest
      L10_2 = L10_2.by_id
      L10_2 = L10_2[A0_2]
      L10_2 = L10_2.key_cost
      L2_2 = L9_2 * L10_2
    else
      L2_2 = 0
    end
  end
  return L2_2
end

L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  A0_2._lockers = L2_2
  L2_2 = A1_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "drop_target_keys_progress"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "progress"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._progress_bar = L3_2
  L3_2 = TRSTR
  L3_2 = L3_2["islands.chest.keys_count"]
  L4_2 = " "
  L3_2 = L3_2 .. L4_2
  A0_2.prefix = L3_2
  L3_2 = A1_2._reset_on_discard
  L3_2.keys_label = true
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._lockers
  L3_2[A2_2] = A2_2
end

L8_1.start_drop = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lockers
  L2_2[A1_2] = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L2_2(L3_2)
end

L8_1.end_drop = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A1_2 then
    L4_2 = A1_2
    L3_2 = A1_2.accept
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_value
  L3_2(L4_2)
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.animate
  L4_2 = A0_2
  L3_2(L4_2)
end

L8_1.animate = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_keys
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = A0_2._lockers
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.value
    L3_2 = L3_2 - L9_2
  end
  if L3_2 < 0 then
    L3_2 = 0
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_value
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L6_1
  L4_2, L5_2 = L4_2()
  L6_2 = A0_2._progress_bar
  L6_2.progressRange = L4_2
  L6_2 = A0_2._progress_bar
  L7_2 = L7_1
  L8_2 = L5_2
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.progressPosition = L7_2
  L6_2 = true
  return L6_2
end

L8_1.update_value = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.floot
  L3_2 = A0_2._count
  L3_2 = A1_2 * L3_2
  return L2_2(L3_2)
end

L8_1.get_locked = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.set_value
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.prefix
  L3_2 = A0_2._counter
  L3_2 = L3_2.object
  L3_2 = L3_2.caption
  L4_2 = " "
  L5_2 = TRSTR
  L5_2 = L5_2.icon_island_keys
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2
  L3_2 = A0_2._counter
  L3_2 = L3_2.object
  L3_2.caption = L2_2
end

L8_1.set_value = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.create_fireworks
  L3_2 = {}
  L4_2 = A1_2.start_pos
  L3_2.start_pos = L4_2
  L3_2.to_label = A0_2
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.island_keys
  L3_2.icon = L4_2
  L4_2 = L4_1.current_scene
  L3_2.modal = L4_2
  L4_2 = A1_2.count
  L3_2.count = L4_2
  L4_2 = A1_2.locker
  L3_2.locker = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_value
    L0_3(L1_3)
  end
  
  L3_2.on_end = L4_2
  L2_2(L3_2)
end

L8_1.drop_items = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2._lockers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._lockers
    L6_2[L4_2] = nil
  end
  L1_2 = {}
  A0_2._lockers = L1_2
end

L8_1.discard = L9_1
return L8_1
