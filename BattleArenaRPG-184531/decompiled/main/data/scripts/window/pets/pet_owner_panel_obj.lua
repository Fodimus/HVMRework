local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.root = A1_2
  A0_2.window = A2_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  A0_2.pet_def = A1_2
end

L6_1.set_pet_def = L7_1

function L7_1(A0_2, A1_2)
  A0_2.pet_data = A1_2
end

L6_1.set_pet_data = L7_1

function L7_1(A0_2)
  local L1_2
end

L6_1.on_window_close = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = assert
  L2_2 = L1_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.pet_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  L3_2 = nil
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = L1_2.by_skill_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.skill
    L10_2 = L10_2.active_type
    L11_2 = L2_1.skill_active_type
    L11_2 = L11_2.connection
    if L10_2 == L11_2 then
      L2_2 = L8_2
      L10_2 = L9_2.skill
      skill_def = L10_2
      L4_2 = L9_2
      break
    end
  end
  if not L2_2 then
    return
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "descr"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "skill."
  L8_2 = skill_def
  L8_2 = L8_2.id
  L9_2 = ".descr"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "lock_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "unlock_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.unlock
  L9_2 = A0_2.pet_data
  L9_2 = L9_2.rank
  if L8_2 <= L9_2 then
    L6_2.visible = false
    L7_2.visible = true
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "hero_cell"
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "choose_owner"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = A0_2
    L10_2 = A0_2.get_owner_data
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L4_1.fill_layout
      L12_2 = L8_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L11_2 = TRSTR
      L11_2 = L11_2["pet_info.owner_tab.change"]
      L9_2.caption = L11_2
      L9_2.stateSelected = true
    else
      L12_2 = L8_2
      L11_2 = L8_2.findSkinWidget
      L13_2 = "hero_icon"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = images
      L12_2 = L12_2.busy
      L12_2 = L12_2.item_bg
      L11_2.image = L12_2
      L12_2 = TRSTR
      L12_2 = L12_2["pet_info.owner_tab.choose"]
      L9_2.caption = L12_2
      L9_2.stateSelected = true
    end
  else
    L6_2.visible = true
    L7_2.visible = false
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "require"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["hero_info.skill_requirement_format"]
    L12_2 = L3_1.rank_to_color
    L13_2 = L4_2.unlock
    L12_2 = L12_2(L13_2)
    L13_2 = "["
    L14_2 = L3_1.rank_to_name
    L15_2 = L4_2.unlock
    L14_2 = L14_2(L15_2)
    L15_2 = "]"
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
    L10_2.quality = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  end
end

L6_1.fill_data = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
  L2_2 = A0_2.pet_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_owner
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L3_2 = L3_2[L2_2]
  L5_2 = L3_2
  L4_2 = L3_2.dump
  return L4_2(L5_2)
end

L6_1.get_owner_data = L7_1
return L6_1
