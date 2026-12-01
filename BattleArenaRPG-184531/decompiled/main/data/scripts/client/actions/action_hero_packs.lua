local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = require
L4_1 = "client.actions.action_with_btn"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L2_1.main_btn_layout = "ui/main/action_icon.layout"
L2_1.priority = 8

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "hero_packs"
  L1_2(L2_2, L3_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = nil
    L3_2 = L1_2.def
    L3_2 = L3_2.show_after_complete
    if L3_2 then
      L3_2 = require
      L4_2 = "window.actions.special_hero_packs"
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    else
      L3_2 = require
      L4_2 = "window.actions.hero_packs"
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    end
    L3_2 = L2_2
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L2_1.on_click = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if not L2_2 then
    return L1_2
  end
  L2_2 = true
  L3_2 = ipairs
  L4_2 = L1_2.sale_def
  L4_2 = L4_2.variants
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.donate
    L9_2 = L7_2.donate_id
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2
    L8_2 = L8_2.get_purchases_from
    L10_2 = L1_2.start_at
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2.donate_count
    if L8_2 < L9_2 then
      L2_2 = false
    end
  end
  L3_2 = L0_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_packs
  L4_2 = L3_2
  L3_2 = L3_2.is_bulk_reward_available
  L5_2 = L0_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L1_2.need_notification = L3_2
  if L2_2 and not L3_2 then
    L1_2.active = false
    L1_2.start_at = nil
  end
  return L1_2
end

L2_1.get = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  return L2_2
end

L2_1.need_show_btn = L3_1
return L2_1
