local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.depths_chaos.choose_room_reward_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.units_controller"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.hero"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "depths_chaos.choose_bonfire_wnd"

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = L11_1.baseclass
  L6_2 = L6_2._init
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  A0_2._battle_buff_type = "bonfire"
  A0_2.layout = "ui/actions/depths_chaos/select_bonfire_window.layout"
  A0_2._battle_model = A5_2
  A0_2.reborn_value = 0
  L6_2 = {}
  L7_2 = {}
  L6_2.alive = L7_2
  L7_2 = {}
  L6_2.dead = L7_2
  L7_2 = {}
  L6_2.dead_list = L7_2
  A0_2.battle_team = L6_2
  L6_2 = {}
  A0_2.unit_for_reborn = L6_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2[1]
    if L3_2 then
      goto lbl_10
    end
  end
  A0_2._skip_content = true
  do return end
  ::lbl_10::
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_ui
  L3_2(L4_2)
end

L11_1.setup_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._point
  L2_2 = L1_2
  L1_2 = L1_2.get_room_bonfire
  L1_2, L2_2 = L1_2(L2_2)
  return L2_2
end

L11_1.fill_battle_buffs = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs_info = L1_2
  L1_2 = L0_1.ifind
  L2_2 = A0_2.battle_buffs_info
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.type
    L1_3 = L1_3 == "reborn"
    return L1_3
  end
  
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L2_2 then
    L3_2 = L2_2.value
    if not L3_2 then
      L3_2 = 0
    end
    A0_2.reborn_value = L3_2
  end
  L3_2 = A0_2.log
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A0_2.log
    L4_2 = L4_2.heroes
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.unit_type
      L9_2 = L4_1.unit_type
      L9_2 = L9_2.pet
      if L8_2 ~= L9_2 then
        L8_2 = L7_2.is_dead
        if L8_2 then
          L8_2 = A0_2.battle_team
          L8_2 = L8_2.dead
          L9_2 = L7_2.id
          L8_2[L9_2] = L7_2
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = A0_2.battle_team
          L9_2 = L9_2.dead_list
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        else
          L8_2 = A0_2.battle_team
          L8_2 = L8_2.alive
          L9_2 = L7_2.id
          L8_2[L9_2] = L7_2
        end
      end
    end
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A0_2.battle_team
    L4_2 = L4_2.dead_list
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.id
      L3_3 = A1_3.id
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L3_2(L4_2, L5_2)
  end
  L3_2 = {}
  L4_2 = {}
  L5_2 = A0_2.battle_team
  L5_2 = L5_2.dead_list
  L6_2 = 1
  L7_2 = A0_2.reborn_value
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L5_2[L9_2]
    if L10_2 then
      L10_2 = L5_2[L9_2]
      L3_2[L9_2] = L10_2
      L10_2 = L5_2[L9_2]
      L10_2 = L10_2.id
      L4_2[L10_2] = true
      L10_2 = A0_2.reborn_value
      L10_2 = L10_2 - 1
      A0_2.reborn_value = L10_2
    else
      break
    end
  end
  L6_2 = A0_2.reborn_value
  if 0 < L6_2 then
    L6_2 = L2_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.depths_chaos_squad
    L7_2 = L6_2
    L6_2 = L6_2.find_bonfire_reborn_targets
    L8_2 = A0_2.reborn_value
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L3_2
      L15_2 = L11_2
      L14_2 = L11_2.dump
      L14_2, L15_2 = L14_2(L15_2)
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  A0_2.unit_for_reborn = L3_2
end

L11_1.fill_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L1_2 = L2_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "content_root"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "container_1"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0
  L5_2 = 4
  L6_2 = L3_2.width
  L7_2 = 0
  L8_2 = nil
  L9_2 = nil
  L10_2 = {}
  L11_2 = false
  L12_2 = ipairs
  L13_2 = A0_2.battle_buffs_info
  if not L13_2 then
    L13_2 = {}
  end
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.type
    if L17_2 ~= "hp" then
      L17_2 = L16_2.type
      if L17_2 ~= "energy" then
        goto lbl_33
      end
    end
    L17_2 = L16_2.type
    L18_2 = L16_2.value
    L10_2[L17_2] = L18_2
    goto lbl_59
    ::lbl_33::
    L17_2 = L16_2.type
    if L17_2 == "reborn" then
      L8_2 = L16_2.value
    else
      L17_2 = L16_2.type
      if L17_2 == "coins" then
        L17_2 = L1_2.model
        L17_2 = L17_2.depths_chaos_map
        L18_2 = L17_2
        L17_2 = L17_2.get_battle_mult
        L17_2 = L17_2(L18_2)
        L18_2 = L1_2.model
        L18_2 = L18_2.depths_chaos
        L19_2 = L18_2
        L18_2 = L18_2.get_coins_modifier
        L21_2 = L1_2
        L20_2 = L1_2.server_time
        L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2 = L20_2(L21_2)
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2)
        L19_2 = L16_2.value
        L19_2 = L19_2 * L18_2
        L9_2 = L19_2 * L17_2
        L19_2 = L18_2 * L17_2
        L11_2 = 1 < L19_2
      end
    end
    ::lbl_59::
  end
  L12_2 = L1_2.depths_chaos
  L13_2 = L12_2
  L12_2 = L12_2.get_all_units_in_squad
  L12_2 = L12_2(L13_2)
  L13_2 = L0_1.filter
  L14_2 = L12_2
  
  function L15_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.unit_type
    L2_3 = L4_1.unit_type
    L2_3 = L2_3.pet
    L1_3 = L1_3 ~= L2_3
    return L1_3
  end
  
  L13_2(L14_2, L15_2)
  L13_2 = 0
  L14_2 = 0
  L15_2 = false
  L16_2 = ipairs
  L17_2 = L12_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = L20_2.is_dead
    if not L21_2 then
      L21_2 = A0_2.battle_team
      L21_2 = L21_2.dead
      L22_2 = L20_2.id
      L21_2 = L21_2[L22_2]
      if not L21_2 then
        L13_2 = L13_2 + 1
        L21_2 = L20_2.is_used
        if not L21_2 then
          L15_2 = true
        end
    end
    else
      L14_2 = L14_2 + 1
    end
  end
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["depths_chaos.bonfire.hp_energy"]
  L19_2 = L10_2.hp
  L17_2.hp = L19_2
  L19_2 = L10_2.energy
  L17_2.energy = L19_2
  L17_2.amount = L13_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L17_2 = L10_2.hp
  L17_2 = L17_2 * 0.01
  A0_2._hp_add = L17_2
  L17_2 = L10_2.energy
  L17_2 = L17_2 * 0.01
  A0_2._mp_add = L17_2
  L17_2 = L11_1.create_text_widget
  L18_2 = L3_2
  L19_2 = L4_2 + 4
  L20_2 = L5_2
  L21_2 = L6_2 - 8
  L22_2 = "nx_label_h4_ol"
  L23_2 = L16_2
  L24_2 = "#191919"
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L18_2 = L17_2.height
  L18_2 = L5_2 + L18_2
  L5_2 = L18_2 + 4
  L18_2 = L2_1.instance
  L18_2 = L18_2.depths_chaos
  L19_2 = L18_2
  L18_2 = L18_2.get_user_used_squad
  L18_2 = L18_2(L19_2)
  L19_2 = ipairs
  L20_2 = L18_2
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = A0_2.battle_team
    L24_2 = L24_2.alive
    L25_2 = L23_2.id
    L24_2 = L24_2[L25_2]
    if L24_2 then
      L25_2 = L24_2.hp_percent
      L23_2.hp_percent = L25_2
      L25_2 = L24_2.mp_percent
      L23_2.mp_percent = L25_2
      L25_2 = L24_2.level
      L23_2.level = L25_2
    end
  end
  L19_2 = L0_1.filter
  L20_2 = L18_2
  
  function L21_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.unit_type
    L2_3 = L4_1.unit_type
    L2_3 = L2_3.pet
    if L1_3 ~= L2_3 then
      L1_3 = A0_3.is_dead
      if not L1_3 then
        L1_3 = A0_2.battle_team
        L1_3 = L1_3.dead
        L2_3 = A0_3.id
        L1_3 = L1_3[L2_3]
        if not L1_3 then
          L1_3 = true
          return L1_3
        end
      end
    end
    L1_3 = false
    return L1_3
  end
  
  L19_2(L20_2, L21_2)
  L19_2 = #L18_2
  L19_2 = L19_2 * 40
  L20_2 = #L18_2
  L20_2 = L20_2 - 1
  L20_2 = 4 * L20_2
  L19_2 = L19_2 + L20_2
  L20_2 = L6_2 - L19_2
  L20_2 = L20_2 * 0.5
  L22_2 = L3_2
  L21_2 = L3_2.findWidget
  L23_2 = "team_container"
  L21_2 = L21_2(L22_2, L23_2)
  L22_2 = MyGUI
  L22_2 = L22_2.IntPoint
  L23_2 = L20_2
  L24_2 = L5_2
  L22_2 = L22_2(L23_2, L24_2)
  L21_2.position = L22_2
  L22_2 = L7_1.sort_hero_list
  L23_2 = L18_2
  L22_2(L23_2)
  L22_2 = L6_1.setup_units_panel
  L23_2 = {}
  L23_2.container = L21_2
  L23_2.units = L18_2
  L23_2.hero_layout = "ui/actions/depths_chaos/bonfire_hero.layout"
  L23_2.pet_layout = "ui/actions/hero_event/my_pet.layout"
  
  function L24_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_unit
    L2_3 = ...
    L0_3(L1_3, L2_3)
  end
  
  L23_2.setup_item = L24_2
  L24_2 = #L18_2
  L24_2 = L24_2 - 1
  L23_2.multy = L24_2
  L23_2.space = 4
  L22_2(L23_2)
  L22_2 = L21_2.height
  L22_2 = L5_2 + L22_2
  L5_2 = L22_2 + 4
  if L15_2 then
    L22_2 = L11_1.create_text_widget
    L23_2 = L3_2
    L24_2 = L4_2
    L25_2 = L5_2
    L26_2 = L6_2
    L27_2 = "nx_label_h4_ol"
    L28_2 = TRSTR
    L28_2 = L28_2["depths_chaos.bonfire.other"]
    L29_2 = "#191919"
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    L17_2 = L22_2
    L22_2 = L17_2.height
    L22_2 = L5_2 + L22_2
    L5_2 = L22_2 + 4
  end
  L5_2 = L5_2 + 4
  L22_2 = MyGUI
  L22_2 = L22_2.IntSize
  L23_2 = L3_2.width
  L24_2 = L5_2
  L22_2 = L22_2(L23_2, L24_2)
  L3_2.size = L22_2
  L22_2 = L3_2.top
  L22_2 = L5_2 + L22_2
  L5_2 = L22_2 + 4
  L23_2 = L2_2
  L22_2 = L2_2.findWidget
  L24_2 = "container_2"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = MyGUI
  L23_2 = L23_2.IntPoint
  L24_2 = L22_2.left
  L25_2 = L5_2
  L23_2 = L23_2(L24_2, L25_2)
  L22_2.position = L23_2
  L7_2 = L5_2
  L5_2 = 4
  if L8_2 then
    L23_2 = A0_2._battle_model
    L23_2 = L23_2.level
    L24_2 = ipairs
    L25_2 = A0_2.unit_for_reborn
    L24_2, L25_2, L26_2 = L24_2(L25_2)
    for L27_2, L28_2 in L24_2, L25_2, L26_2 do
      L29_2 = L28_2.level
      if L23_2 > L29_2 then
        L28_2.level = L23_2
        L29_2 = L10_1.get_ideal
        L30_2 = L28_2.id
        L31_2 = L28_2.level
        L32_2 = L28_2.level
        L29_2 = L29_2(L30_2, L31_2, L32_2)
        L30_2 = L29_2.rank
        L28_2.rank = L30_2
      end
    end
    L24_2 = A0_2.unit_for_reborn
    L24_2 = #L24_2
    L25_2 = TRSTR
    L26_2 = "depths_chaos.bonfire.reborn_"
    L27_2 = L24_2
    L26_2 = L26_2 .. L27_2
    L16_2 = L25_2[L26_2]
    L25_2 = L11_1.create_text_widget
    L26_2 = L22_2
    L27_2 = L4_2 + 4
    L28_2 = L5_2
    L29_2 = L6_2 - 8
    L30_2 = "nx_label_h4_ol"
    L31_2 = L16_2
    L32_2 = "#191919"
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
    L17_2 = L25_2
    L25_2 = L17_2.height
    L25_2 = L5_2 + L25_2
    L5_2 = L25_2 + 4
    if L24_2 < 1 then
      L5_2 = L5_2 + 4
      L25_2 = L11_1.create_text_widget
      L26_2 = L22_2
      L27_2 = 0
      L28_2 = L5_2
      L29_2 = L6_2
      L30_2 = "nx_label_h4_ol"
      L31_2 = TRSTR
      L31_2 = L31_2["depths_chaos.bonfire.all_alive"]
      L32_2 = "#191919"
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L26_2 = L25_2.height
      L26_2 = L5_2 + L26_2
      L5_2 = L26_2 + 4
    else
      L25_2 = L24_2 * 40
      L26_2 = L24_2 - 1
      L26_2 = 4 * L26_2
      L19_2 = L25_2 + L26_2
      L25_2 = L6_2 - L19_2
      L20_2 = L25_2 * 0.5
      L26_2 = L22_2
      L25_2 = L22_2.createWidget
      L27_2 = "Widget"
      L28_2 = "PanelEmpty"
      L29_2 = MyGUI
      L29_2 = L29_2.IntCoord
      L30_2 = L20_2
      L31_2 = L5_2
      L32_2 = L19_2
      L33_2 = 46
      L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
      L30_2 = MyGUI
      L30_2 = L30_2.Align
      L30_2 = L30_2()
      L31_2 = ""
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
      L26_2 = L6_1.setup_units_panel
      L27_2 = {}
      L27_2.container = L25_2
      L28_2 = A0_2.unit_for_reborn
      L27_2.units = L28_2
      L27_2.hero_layout = "ui/actions/hero_event/my_hero.layout"
      L27_2.pet_layout = "ui/actions/hero_event/my_pet.layout"
      
      function L28_2(...)
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_reborn_unit
        L2_3 = ...
        L0_3(L1_3, L2_3)
      end
      
      L27_2.setup_item = L28_2
      L28_2 = A0_2.unit_for_reborn
      L28_2 = #L28_2
      L28_2 = L28_2 - 1
      L27_2.multy = L28_2
      L27_2.space = 4
      L26_2(L27_2)
      L26_2 = L25_2.height
      L5_2 = L5_2 + L26_2
    end
    L5_2 = L5_2 + 4
  else
    L22_2.visible = false
  end
  if L9_2 then
    if L11_2 then
      L23_2 = L3_1.colors
      L23_2 = L23_2.attrib_base
      if L23_2 then
        goto lbl_329
      end
    end
    L23_2 = ""
    ::lbl_329::
    L24_2 = TRSTR
    L24_2 = L24_2["depths_chaos.bonfire.coins"]
    L25_2 = L23_2
    L26_2 = " x"
    L27_2 = L9_1.int_to_string
    L28_2 = L9_2
    L27_2 = L27_2(L28_2)
    L16_2 = L24_2 .. L25_2 .. L26_2 .. L27_2
    L24_2 = L11_1.create_text_widget
    L25_2 = L22_2
    L26_2 = L4_2
    L27_2 = L5_2 + 4
    L28_2 = L6_2
    L29_2 = "nx_label_h4_ol"
    L30_2 = L16_2
    L31_2 = "#191919"
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    L26_2 = L22_2
    L25_2 = L22_2.createWidget
    L27_2 = "ImageWidget"
    L28_2 = "ng_common_image_keep_aspect"
    L29_2 = MyGUI
    L29_2 = L29_2.IntCoord
    L30_2 = 0
    L31_2 = L5_2
    L32_2 = 18
    L33_2 = 18
    L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
    L30_2 = MyGUI
    L30_2 = L30_2.Align
    L30_2 = L30_2()
    L31_2 = ""
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    L26_2 = images
    L26_2 = L26_2.icons
    L26_2 = L26_2.currency
    L26_2 = L26_2.depths_chaos_coins
    L25_2.image = L26_2
    L26_2 = L5_1.center_widgets_in_container_h
    L27_2 = L22_2
    L28_2 = {}
    L29_2 = L24_2
    L30_2 = L25_2
    L28_2[1] = L29_2
    L28_2[2] = L30_2
    L29_2 = 4
    L30_2 = nil
    L26_2(L27_2, L28_2, L29_2, L30_2)
    L26_2 = L25_2.height
    L26_2 = L5_2 + L26_2
    L5_2 = L26_2 + 4
    L27_2 = L25_2
    L26_2 = L25_2.setUserString
    L28_2 = "create_fireworks"
    L29_2 = "depths_chaos_coins"
    L26_2(L27_2, L28_2, L29_2)
    L27_2 = L25_2
    L26_2 = L25_2.setUserString
    L28_2 = "item_amount"
    L29_2 = L9_2
    L26_2(L27_2, L28_2, L29_2)
    L27_2 = L25_2
    L26_2 = L25_2.setUserString
    L28_2 = "dnt_destroy"
    L29_2 = "true"
    L26_2(L27_2, L28_2, L29_2)
    A0_2._drop_icon_coins = L25_2
  end
  L23_2 = MyGUI
  L23_2 = L23_2.IntSize
  L24_2 = L22_2.width
  L25_2 = L5_2
  L23_2 = L23_2(L24_2, L25_2)
  L22_2.size = L23_2
  L23_2 = L7_2 + L5_2
  L7_2 = L23_2 + 4
  L24_2 = L2_2
  L23_2 = L2_2.findWidget
  L25_2 = "choose"
  L23_2 = L23_2(L24_2, L25_2)
  L24_2 = MyGUI
  L24_2 = L24_2.IntPoint
  L25_2 = L23_2.left
  L26_2 = L7_2
  L24_2 = L24_2(L25_2, L26_2)
  L23_2.position = L24_2
  L24_2 = L23_2.height
  L24_2 = L7_2 + L24_2
  L7_2 = L24_2 + 6
  L24_2 = MyGUI
  L24_2 = L24_2.IntSize
  L25_2 = L2_2.width
  L26_2 = L7_2
  L24_2 = L24_2(L25_2, L26_2)
  L2_2.size = L24_2
end

L11_1.setup_ui = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L8_2 = A0_2
  L7_2 = A0_2.createWidget
  L9_2 = "TextWidget"
  L10_2 = A4_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntCoord
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = A3_2
  L15_2 = 10
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.Align
  L12_2 = L12_2()
  L13_2 = ""
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L7_2
  L8_2 = L7_2.setProperty
  L10_2 = "WordWrap"
  L11_2 = "true"
  L8_2(L9_2, L10_2, L11_2)
  if A6_2 then
    L9_2 = L7_2
    L8_2 = L7_2.setProperty
    L10_2 = "TextOutlineColour"
    L11_2 = A6_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L7_2.caption = A5_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L7_2.width
  L10_2 = L7_2.textSize
  L10_2 = L10_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  return L7_2
end

L11_1.create_text_widget = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = L6_1.fill_layout
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L3_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2.is_dead
    if L6_2 then
      L4_2.progressPosition = 0
    else
      L6_2 = A2_2.hp_percent
      L4_2.progressPosition = L6_2
    end
  end
  if L5_2 then
    L6_2 = A2_2.is_dead
    if L6_2 then
      L5_2.progressPosition = 0
    else
      L6_2 = A2_2.mp_percent
      L5_2.progressPosition = L6_2
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "add_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.battle_team
  L7_2 = L7_2.alive
  L8_2 = A2_2.id
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = A0_2._battle_model
  L9_2 = L8_2
  L8_2 = L8_2.get_unit
  L10_2 = L7_2.unit_id
  L8_2 = L8_2(L9_2, L10_2)
  if L6_2 and L8_2 then
    L9_2 = L8_2.attribs
    L9_2 = L9_2.HP
    L10_2 = A0_2._hp_add
    L9_2 = L9_2 * L10_2
    L10_2 = L8_2.attribs
    L10_2 = L10_2.MP
    L11_2 = A0_2._mp_add
    L10_2 = L10_2 * L11_2
    L11_2 = "#24D540"
    L12_2 = "+"
    L13_2 = L9_1.int_to_string
    L14_2 = L9_2
    L13_2 = L13_2(L14_2)
    L14_2 = "\n"
    L15_2 = "#F2DB22"
    L16_2 = "+"
    L17_2 = L9_1.int_to_string
    L18_2 = L10_2
    L17_2 = L17_2(L18_2)
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
    L6_2.caption = L11_2
  end
end

L11_1.setup_unit = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L6_1.fill_layout
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L3_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L4_2.visible = false
  end
  if L5_2 then
    L5_2.visible = false
  end
  L7_2 = A1_2
  L6_2 = A1_2.eventMouseButtonClick
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_popup
    L3_3 = A0_3
    L4_3 = L3_1.get_unit_name
    L5_3 = A2_2.id
    L4_3, L5_3 = L4_3(L5_3)
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L6_2(L7_2, L8_2)
end

L11_1.setup_reborn_unit = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2._drop_icon_coins
  if L4_2 then
    L4_2 = L5_1.drop_rewards_widget
    L5_2 = A0_2._drop_icon_coins
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L11_1.drop_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.reborn_value
  if not L2_2 then
    return
  end
  L2_2 = A0_2.reborn_value
  if L2_2 < 0 then
    A0_2.reborn_value = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.do_choose_buff
  L4_2 = A1_2
  L5_2 = A0_2.reborn_value
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_choose_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.inventory_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = "buffs"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L11_1.on_inventory_MouseButtonClick = L12_1
return L11_1
