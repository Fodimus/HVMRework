local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_relic.find_socket_relic_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "equip_relic_for_socket"

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = L4_2.tags
  A0_2._tags = L5_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2._hero_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_relics_chain
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = A0_2._slot_id
  L5_2 = L4_2[L5_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2.quality
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L1_2.model
  L7_2 = L7_2.inventory
  L8_2 = L7_2
  L7_2 = L7_2.get_relics
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.def
    L13_2 = L13_2.quality
    L13_2 = L6_2 >= L13_2
    L12_2.can_use = L13_2
    L13_2 = L12_2.can_use
    if not L13_2 then
      L12_2.unuseful_reason = "slot_quality"
    else
      L13_2 = L3_1.can_use_relic
      L14_2 = A0_2._tags
      L15_2 = L12_2.tag
      L13_2 = L13_2(L14_2, L15_2)
      if not L13_2 then
        L12_2.can_use = false
      else
        L14_2 = L3_1.check_unuseful_relic
        L15_2 = L12_2.def
        L16_2 = L3_2
        L17_2 = L5_2
        L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
        L12_2.unuseful_reason = L15_2
        L12_2.can_use = L14_2
      end
    end
    L13_2 = A0_2._old_choose
    if L13_2 then
      L13_2 = A0_2._old_choose
      L13_2 = L13_2.id
      L14_2 = L12_2.id
      if L13_2 == L14_2 then
        L13_2 = A0_2._old_choose
        L13_2 = L13_2.tag
        L14_2 = L12_2.tag
        if L13_2 == L14_2 then
          L12_2.can_use = false
          L12_2.unuseful_reason = "choosen"
        end
      end
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L7_2
  L10_2 = L3_1.can_use_relic_comp
  L8_2(L9_2, L10_2)
  return L7_2
end

L5_1.get_inventory_relics = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["relic.use_for_hero"]
  L5_2 = L3_1.get_hero_name
  L6_2 = A0_2._hero_id
  L5_2 = L5_2(L6_2)
  L3_2.hero_name = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L5_1.on_show = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.can_use
  if not L2_2 then
    L2_2 = ""
    L3_2 = A1_2.unuseful_reason
    if L3_2 then
      L3_2 = TRSTR
      L4_2 = "cant_use_relic."
      L5_2 = A1_2.unuseful_reason
      L4_2 = L4_2 .. L5_2
      L2_2 = L3_2[L4_2]
    else
      L3_2 = L3_1.get_relic_usage
      L4_2 = A1_2.tag
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    end
    L3_2 = A0_2.notification_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "item_use"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.hero_relic.alert_equip_relic_socket"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2._slot_id
    L3_3 = A1_2
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.accepted
    if L2_3 then
      L2_3 = A1_2
      A0_2._accepted_item = L2_3
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.close
      L2_3(L3_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L5_1.do_use_item = L6_1
return L5_1
