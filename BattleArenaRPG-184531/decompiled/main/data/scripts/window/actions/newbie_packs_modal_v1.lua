local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.newbie_packs_base_modal"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L5_1.name = "newbie_packs_modal_v1"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/newbie_packs_window_v1.layout"
  A0_2.tabs_layout = "ui/actions/newbie_pack_tab.layout"
  A0_2._action_name = "newbie_packs"
  A0_2._show_soul_stone = true
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.offers
  if L1_2 then
    L1_2 = A0_2.offers
    L1_2 = L1_2[3]
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.activate_pack
      L3_2 = 3
      L1_2(L2_2, L3_2)
    end
  end
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_action_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = "NPC_1"
  L3_2 = "NPC_1"
  L4_2 = "NPC_1"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  A0_2.npc_list = L1_2
end

L5_1.update_action_info = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.offers = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "packs_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L4_2 = 48
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = L0_1.newbie_packs
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.fill_pack_data
    L11_2 = L1_2
    L12_2 = L7_2
    L13_2 = L8_2
    L14_2 = L3_2 + 1
    L14_2 = L14_2 - L7_2
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_gui
  L4_2(L5_2)
end

L5_1.fill_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 1
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L0_1.items
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2.category
      L10_2 = L3_1.item_category_types
      L10_2 = L10_2.soul_stone
      if L9_2 == L10_2 then
        L2_2 = L7_2.amount
        break
      end
    end
  end
  L3_2 = L0_1.evolve_levels
  L3_2 = L3_2.by_id_sorted
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L8_2 = L8_2.summon_fragments
    if L2_2 < L8_2 then
      L1_2 = L7_2 - 1
      break
    end
  end
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = L1_2
  L6_2 = 1
  return L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.offers
  L4_2 = A0_2.active_pack
  if not L4_2 then
    L4_2 = 3
  end
  L3_2 = L3_2[L4_2]
  L4_2 = A2_2.unit_def
  L5_2 = A2_2.skin_def
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "scene_descr"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = ""
  if L5_2 then
    L7_2 = L2_1.get_skin_name
    L8_2 = L5_2.id
    L7_2 = L7_2(L8_2)
    L8_2 = L2_1.skin_type_to_color
    L9_2 = L5_2.type
    L8_2 = L8_2(L9_2)
    L9_2 = L3_1.skin_types
    L9_2 = L9_2._tostring
    L10_2 = L5_2.type
    L9_2 = L9_2[L10_2]
    L10_2 = L8_2
    L11_2 = TRSTR
    L12_2 = "hero_skin."
    L13_2 = L9_2
    L14_2 = "_skin"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L12_2 = "\n"
    L13_2 = L7_2
    L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    L6_2.caption = L10_2
  elseif L4_2 then
    L7_2 = L3_2.model
    L8_2 = L7_2
    L7_2 = L7_2.get_days_rewards
    L7_2 = L7_2(L8_2)
    L8_2 = L6_1
    L9_2 = L7_2[1]
    L8_2 = L8_2(L9_2)
    L9_2 = ""
    L10_2 = 1
    L11_2 = 3
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      if L13_2 <= L8_2 then
        L14_2 = ""
        if L14_2 then
          goto lbl_56
        end
      end
      L14_2 = "#969696"
      ::lbl_56::
      L15_2 = L9_2
      L16_2 = L14_2
      L17_2 = TRSTR
      L17_2 = L17_2.icon_star
      L9_2 = L15_2 .. L16_2 .. L17_2
    end
    L10_2 = L2_1.get_unit_name
    L11_2 = L4_2.id
    L10_2 = L10_2(L11_2)
    L11_2 = "\n"
    L12_2 = L9_2
    L10_2 = L10_2 .. L11_2 .. L12_2
    L6_2.caption = L10_2
  end
end

L5_1.fill_anim_description = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.loaded_idx
  if L1_2 then
    return
  end
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.load_npc
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.load_npc = L7_1
return L5_1
