local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.new_skin_modal"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "new_skins"
L3_1.parent_visible = false

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.skin_rnd = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.set_data
  L4_2(L5_2)
  L4_2 = L3_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A0_2.skin_id
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  A0_2.layout = "ui/hero_info/new_skins.layout"
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L0_1.skins_random_lists
  L1_2 = L1_2.by_id
  L2_2 = A0_2.skin_rnd
  L1_2 = L1_2[L2_2]
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2.skins
  L4_2 = L4_2.by_variant_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2.skin
    L8_2(L9_2, L10_2)
  end
  A0_2._skins_data = L2_2
  A0_2._idx = 1
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
end

L3_1.set_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._skins_data
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.id
  A0_2.skin_id = L2_2
  A0_2.data = L1_2
end

L3_1.update_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L3_1.on_show = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L2_2 = A0_2._skins_data
    L1_2 = #L2_2
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_skin
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L3_1.on_prev_button_MouseButtonClick = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._skins_data
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_skin
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L3_1.on_nex_button_MouseButtonClick = L4_1
return L3_1
