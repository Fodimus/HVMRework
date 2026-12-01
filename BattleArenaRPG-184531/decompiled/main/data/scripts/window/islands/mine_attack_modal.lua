local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.resource_drop_label"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.scene_manager"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.chest"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_chest_opening_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.islands.chest_info_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.context"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.defs"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "model.constants"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "model.commands"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "platform.social"
L20_1 = L20_1(L21_1)
L21_1 = "islands"
L22_1 = L0_1.class
L23_1 = require
L24_1 = "window.islands.mine_heroes_slot"
L23_1, L24_1, L25_1 = L23_1(L24_1)
L22_1 = L22_1(L23_1, L24_1, L25_1)
L22_1.layout = "ui/islands/mine_attack_slot.layout"
L22_1.hero_layout = "ui/islands/attack_defender_hero_cell.layout"
L22_1.pet_layout = "ui/islands/attack_defender_pet_cell.layout"

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_fight_click
  L4_2 = A0_2.idx
  L2_2(L3_2, L4_2)
end

L22_1.on_fight_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L22_1.baseclass
  L4_2 = L4_2.setup_hero
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.is_dead
  if L6_2 then
    L6_2 = L6_1.set_dead
    L7_2 = A1_2
    L6_2(L7_2)
  else
    L6_2 = L6_1.set_alive
    L7_2 = A1_2
    L6_2(L7_2)
    L6_2 = A2_2.hp_percent
    L4_2.progressPosition = L6_2
    L6_2 = A2_2.mp_percent
    L5_2.progressPosition = L6_2
  end
end

L22_1.setup_hero = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.all_dead = true
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_dead
    if not L7_2 then
      A0_2.all_dead = false
    end
  end
  L2_2 = L22_1.baseclass
  L2_2 = L2_2.fill
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.fill = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fight"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L22_1.clear = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fight"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fight"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.all_dead
  L2_2 = not L2_2
  L1_2.enabled = L2_2
end

L22_1.set_not_empty = L23_1
L23_1 = L0_1.class
L24_1 = require
L25_1 = "window.islands.mine_slots_list"
L24_1, L25_1 = L24_1(L25_1)
L23_1 = L23_1(L24_1, L25_1)
L23_1.slot_class = L22_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2.slots
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.fill
    L10_2 = A1_2
    L9_2 = A1_2.get_units
    L11_2 = L6_2.idx
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

L23_1.fill = L24_1
L24_1 = L0_1.class
L25_1 = L2_1
L24_1 = L24_1(L25_1)
L24_1.name = "mine_attack_modal"

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/islands/mine_attack_window.layout"
  A0_2._time = 0
end

L24_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_attackpoints_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.attack_points_label = L1_2
  L1_2 = L23_1
  L2_2 = A0_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "slots"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.slots_list = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_defenders
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_values
  L1_2(L2_2)
end

L24_1.on_show = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.on_show_modal
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A1_2.looted_mine
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_mine_looted
        L2_3 = A1_2.looted_mine
        L3_3 = A1_2.drop
        L0_3(L1_3, L2_3, L3_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  end
  if A1_2 then
    L2_2 = A1_2.looted_mine
    if L2_2 then
      goto lbl_23
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_defenders
  L2_2(L3_2)
  A0_2._lock_timeout = false
  L3_2 = A0_2
  L2_2 = A0_2.check_timeout
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_chests_block
  L2_2(L3_2)
  ::lbl_23::
end

L24_1.on_show_modal = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.has_current_mine
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.get_mine
    return L2_2(L3_2)
  end
  L2_2 = nil
  return L2_2
end

L24_1.get_mine_model = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_mine_model
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.slots_list
    L3_2 = L2_2
    L2_2 = L2_2.fill
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.slots_list
    L3_2 = L2_2
    L2_2 = L2_2.clear
    L2_2(L3_2)
  end
end

L24_1.fill_defenders = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_squad"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "player_rating"
  L5_2 = L5_2(L6_2, L7_2)
  if A1_2 then
    L6_2 = A1_2.name
    if not L6_2 then
      L6_2 = TRSTR
      L6_2 = L6_2.default_user_name
    end
    L7_2 = L16_1.get_name_or_banned_name
    L8_2 = L6_2
    L9_2 = false
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L3_2.caption = L6_2
    L3_2.visible = true
    L7_2 = L5_1.fill_player_cell
    L8_2 = L2_2
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L2_2.visible = true
    L4_2.visible = true
    L7_2 = L16_1.get_guild_name_or_banned_name
    L8_2 = A1_2.squad_name
    L9_2 = false
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_1.setup_guild_name
    L9_2 = L4_2
    L10_2 = L7_2
    L11_2 = TRSTR
    L11_2 = L11_2["top.guild"]
    L12_2 = " #0fe7ff"
    L11_2 = L11_2 .. L12_2
    L8_2(L9_2, L10_2, L11_2)
    L5_2.visible = true
    L8_2 = TRSTR
    L8_2 = L8_2["top.rating"]
    L9_2 = " "
    L10_2 = "#0fe7ff"
    L11_2 = L9_1.int_to_string
    L12_2 = A1_2.fame
    if not L12_2 then
      L12_2 = 0
    end
    L11_2 = L11_2(L12_2)
    L12_2 = "#ffffff"
    L13_2 = TRSTR
    L13_2 = L13_2.icon_sword
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    L5_2.caption = L8_2
  else
    L2_2.visible = false
    L3_2.visible = false
    L4_2.visible = false
    L5_2.visible = false
  end
end

L24_1.fill_user = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L14_1.instance
  L3_2 = L3_2.islands
  L5_2 = L3_2
  L4_2 = L3_2.get_selected_mines
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findSkinWidget
  L7_2 = "selector"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2[A2_2]
  if L6_2 == nil then
    L7_2 = L3_2
    L6_2 = L3_2.change_mine_select
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
    L5_2.visible = true
    return
  end
  L6_2 = L4_2[A2_2]
  L5_2.visible = L6_2
  L6_2 = L5_2.visible
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.is_last_selector
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  L7_2 = not L6_2
  L5_2.enabled = L7_2
end

L24_1.fill_search_selector = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 0
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == true then
      L2_2 = L2_2 + 1
    end
  end
  L3_2 = L2_2 == 1
  return L3_2
end

L24_1.is_last_selector = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L17_1.islands_mines
  L1_2 = L1_2.by_id_sorted
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "w_"
    L10_2 = L6_2.type
    L11_2 = "find_enemy"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.fill_search_selector
    L10_2 = L7_2
    L11_2 = L6_2.type
    L8_2(L9_2, L10_2, L11_2)
  end
end

L24_1.fill_search_selectors = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "filter_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L17_1.islands_mines
  L2_2 = L2_2.by_id_sorted
  L3_2 = L14_1.instance
  L3_2 = L3_2.islands
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = "w_"
    L10_2 = L8_2.type
    L9_2 = L9_2 .. L10_2
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L9_2
    L13_2 = "find_enemy"
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L11_2 = MyGUI
      L11_2 = L11_2.LayoutManager
      L11_2 = L11_2.getInstancePtr
      L11_2 = L11_2()
      L12_2 = L11_2
      L11_2 = L11_2.loadLayout
      L13_2 = "ui/islands/mine_search_cell.layout"
      L14_2 = L9_2
      L15_2 = L1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      L10_2 = L11_2[1]
    end
    L11_2 = L7_2 - 1
    L12_2 = L10_2.size
    L12_2 = L12_2.width
    L12_2 = L12_2 + 3
    L11_2 = L11_2 * L12_2
    L12_2 = {}
    L13_2 = L11_2
    L14_2 = L10_2.position
    L14_2 = L14_2.top
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L10_2.position = L12_2
    L13_2 = L10_2
    L12_2 = L10_2.findWidget
    L14_2 = L9_2
    L15_2 = "resource_icon"
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = images
    L13_2 = L13_2.icons
    L13_2 = L13_2.currency
    L14_2 = L18_1.currency
    L14_2 = L14_2._tostring
    L15_2 = L8_2.currency
    L14_2 = L14_2[L15_2]
    L13_2 = L13_2[L14_2]
    L12_2.image = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.fill_search_selector
    L15_2 = L10_2
    L16_2 = L8_2.type
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L10_2
    L13_2 = L10_2.eventMouseButtonClick
    
    function L15_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L3_2
      L1_3 = L0_3
      L0_3 = L0_3.get_selected_mines
      L0_3 = L0_3(L1_3)
      L1_3 = L8_2.type
      L1_3 = L0_3[L1_3]
      if L1_3 then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.is_last_selector
        L4_3 = L0_3
        L2_3 = L2_3(L3_3, L4_3)
        if L2_3 then
          return
        end
      end
      L2_3 = L10_2
      L3_3 = L2_3
      L2_3 = L2_3.findSkinWidget
      L4_3 = "selector"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = not L1_3
      L2_3.visible = L3_3
      L2_3 = L3_2
      L3_3 = L2_3
      L2_3 = L2_3.change_mine_select
      L4_3 = L8_2.type
      L2_3(L3_3, L4_3)
      L2_3 = L3_2
      L3_3 = L2_3
      L2_3 = L2_3.reset_next_attack
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_search_selectors
      L2_3(L3_3)
    end
    
    L13_2(L14_2, L15_2)
  end
end

L24_1.fill_search_filters = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.get_attacked_at
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_mine_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_robbery_loot
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L24_1.get_loot_value = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.configure_attackpoints_label
  L2_2 = A0_2.attack_points_label
  L1_2(L2_2)
  L1_2 = L14_1.instance
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.get_current_user
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "time_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_mine_model
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.reward_chest
    A0_2.reward_chest = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_loot_value
    L6_2 = L6_2(L7_2)
    L8_2 = L5_2
    L7_2 = L5_2.get_currency
    L7_2 = L7_2(L8_2)
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["islands.attack.loot"]
    L11_2 = L9_1.int_to_string
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
    L9_2.amount = L11_2
    L11_2 = TRSTR
    L12_2 = "icon_"
    L13_2 = L18_1.currency
    L13_2 = L13_2._tostring
    L13_2 = L13_2[L7_2]
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L9_2.res_icon = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L3_2.caption = L8_2
    L4_2.visible = true
    L9_2 = A0_2
    L8_2 = A0_2.update_timeout
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.setup_chests_block
    L8_2(L9_2)
  else
    L3_2.caption = ""
    L4_2.visible = false
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_user
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.configure_find_btn
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_search_filters
  L6_2(L7_2)
end

L24_1.update_values = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_timeout
  return L1_2(L2_2)
end

L24_1.get_timeout = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_timeout
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "lost_time"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "time_progress"
  L4_2 = L4_2(L5_2, L6_2)
  if not L1_2 or L1_2 < 0 then
    L3_2.caption = ""
    L4_2.progressPosition = 0
    return
  end
  if L2_2 < L1_2 then
    L1_2 = L2_2
  end
  L4_2.progressPosition = L1_2
  L4_2.progressRange = L2_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["islands.attack.timer"]
  L8_2 = L1_1.timediff_tostring
  L9_2 = L1_2
  L8_2 = L8_2(L9_2)
  L6_2.time = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L3_2.caption = L5_2
end

L24_1.update_timeout = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timeout
    L2_2(L3_2)
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
  end
end

L24_1.update = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "find_enemy"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L14_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.get_level_def
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.select_mine_cost
  L3_2 = L15_1.configure_purchase_button
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = L18_1.currency
  L6_2 = L6_2.gold
  L7_2 = TRSTR
  L7_2 = L7_2["islands.find"]
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L24_1.configure_find_btn = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.attack_points_label
  if L1_2 then
    L1_2 = A0_2.attack_points_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L24_1.on_close = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L4_1.add_attackpoints
  L1_2()
end

L24_1.on_add_attackpoints_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_level_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.select_mine_cost
  L2_2 = L14_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gold
  if L1_2 > L2_2 then
    L2_2 = L4_1.need_more_gold
    L3_2 = {}
    L4_2 = {}
    L5_2 = "find_enemy"
    L6_2 = "islands"
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.mechanics = L4_2
    L3_2.cost = L1_2
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.configure_find_btn
      L0_3(L1_3)
      L0_3 = L14_1.instance
      L0_3 = L0_3.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gold
      L1_3 = L1_2
      if L0_3 >= L1_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.find_enemy
        L0_3(L1_3)
      end
    end
    
    L3_2.wait_callback = L4_2
    L2_2(L3_2)
  else
    L2_2 = L14_1.instance
    L2_2 = L2_2.islands
    L3_2 = L2_2
    L2_2 = L2_2.has_active_mine
    L2_2, L3_2 = L2_2(L3_2)
    L4_2 = L2_2 or L4_2
    if L2_2 then
      L4_2 = L14_1.instance
      L4_2 = L4_2.islands
      L5_2 = L4_2
      L4_2 = L4_2.get_mine
      L4_2 = L4_2(L5_2)
    end
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.is_attacked
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = L8_1.show
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["islands.attack.find_confirm"]
        L6_2.text = L7_2
        L6_2.with_close = false
        L7_2 = {}
        L8_2 = TRSTR
        L8_2 = L8_2["islands.attack.find_confirm_btn"]
        L7_2.text = L8_2
        
        function L8_2()
          local L0_3, L1_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.find_enemy
          L0_3(L1_3)
        end
        
        L7_2.on = L8_2
        L6_2.ok = L7_2
        L7_2 = {}
        L7_2.red = true
        L6_2.cancel = L7_2
        L5_2(L6_2)
    end
    else
      L6_2 = A0_2
      L5_2 = A0_2.find_enemy
      L5_2(L6_2)
    end
  end
end

L24_1.on_find_enemy_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_defenders
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_values
  L1_2(L2_2)
end

L24_1.on_enemy_found = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["pvp_arena.opponent_searching"]
  L2_2.text = L3_2
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L14_1.instance
    L0_3 = L0_3.islands
    L1_3 = L0_3
    L0_3 = L0_3.find_attack
    L0_3, L1_3 = L0_3(L1_3)
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
    if not L0_3 then
      L2_3 = A0_2.close
      if L2_3 then
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.close
        L2_3(L3_3)
      end
      L2_3 = L8_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["islands.find_failed"]
      L3_3.text = L4_3
      L2_3(L3_3)
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_enemy_found
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L24_1.find_enemy = L25_1

function L25_1(A0_2, ...)
  local L1_2
end

L24_1.on_timeout = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._lock_timeout
  if L1_2 then
    L1_2 = nil
    L2_2 = nil
    return L1_2, L2_2
  end
  L1_2 = L14_1.instance
  L1_2 = L1_2.islands
  L3_2 = L1_2
  L2_2 = L1_2.has_current_mine
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L3_2 = L1_2
  L2_2 = L1_2.get_attacked_at
  L2_2 = L2_2(L3_2)
  L3_2 = L14_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L17_1.islands_settings
  L4_2 = L4_2.attack_time
  L5_2 = L2_2 + L4_2
  L5_2 = L5_2 - L3_2
  if L5_2 < 0 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    L6_2 = nil
    return L6_2
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L24_1.check_timeout = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._battle_start_thread
  if L2_2 then
    return
  end
  L2_2 = L14_1.instance
  L3_2 = L2_2.islands
  L5_2 = L3_2
  L4_2 = L3_2.has_current_mine
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "mine not found"
    L4_2(L5_2)
    return
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "on_fight_click:"
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_attackpoints
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  if L4_2 < 1 then
    L5_2 = L4_1.add_attackpoints
    L5_2()
    return
  end
  L5_2 = require
  L6_2 = "window.islands.select_attack_heroes_modal"
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_attacked_at
  L6_2 = L6_2(L7_2)
  L7_2 = L17_1.islands_settings
  L7_2 = L7_2.attack_time
  L8_2 = Sandbox
  L8_2 = L8_2.LuaThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L5_2
    L1_3 = {}
    L2_3 = L6_2
    L3_3 = L7_2
    L2_3 = L2_3 + L3_3
    L1_3.locked_to = L2_3
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if not L1_3 then
      L1_3 = L0_3.timeout
      if L1_3 then
        L1_3 = L8_1.show
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["guild.select_heroes_timout"]
        L2_3.text = L3_3
        L2_3.with_close = false
        
        function L3_3()
          local L0_4, L1_4
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.check_timeout
          L0_4(L1_4)
        end
        
        L2_3.on_close = L3_3
        L1_3(L2_3)
      end
      A0_2._battle_start_thread = nil
      return
    end
    A0_2._lock_timeout = true
    L2_3 = L0_3
    L1_3 = L0_3.get_selected_list
    L1_3 = L1_3(L2_3)
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3 = L2_3(L3_3)
    L3_3 = L3_2
    L4_3 = L3_3
    L3_3 = L3_3.get_attack_params
    L5_3 = L1_3
    L6_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    L4_3 = L19_1.start_islands_battle
    L5_3 = L3_3
    L4_3 = L4_3(L5_3)
    L5_3 = L2_2
    L6_3 = L5_3
    L5_3 = L5_3.execute
    L7_3 = L4_3
    L5_3 = L5_3(L6_3, L7_3)
    if L5_3 then
      L5_3 = L0_3.auto_battle
      if L5_3 then
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.get_mine_model
        L5_3 = L5_3(L6_3)
        L6_3 = A0_2.scene
        L7_3 = L6_3
        L6_3 = L6_3.play_auto_battle
        L8_3 = {}
        L8_3.heroes = L1_3
        L10_3 = L5_3
        L9_3 = L5_3.get_units
        L11_3 = A1_2
        L9_3 = L9_3(L10_3, L11_3)
        L8_3.enemies = L9_3
        L8_3.battle_at = L2_3
        L6_3(L7_3, L8_3)
      else
        L5_3 = require
        L6_3 = "scenes.islands_battle_scene"
        L5_3 = L5_3(L6_3)
        L6_3 = assert
        L7_3 = L3_2
        L8_3 = L7_3
        L7_3 = L7_3.create_battle
        L9_3 = L1_3
        L10_3 = A1_2
        L11_3 = L4_3.start_id
        L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
        L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
        L8_3 = L5_3
        L7_3 = L5_3.send_start_stat
        L9_3 = L4_3
        L10_3 = A1_2
        L7_3(L8_3, L9_3, L10_3)
        L7_3 = L20_1.send_gameplay_event
        if L7_3 then
          L7_3 = L20_1.send_gameplay_event
          L8_3 = "start"
          L7_3(L8_3)
        end
        L7_3 = L10_1
        L8_3 = L7_3
        L7_3 = L7_3.present
        L9_3 = L5_3.name
        L10_3 = {}
        L10_3.battle = L6_3
        L10_3.battle_at = L2_3
        L7_3(L8_3, L9_3, L10_3)
      end
    end
    A0_2._battle_start_thread = nil
  end
  
  L8_2 = L8_2(L9_2)
  A0_2._battle_start_thread = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  L10_2 = A0_2._battle_start_thread
  L8_2(L9_2, L10_2)
end

L24_1.on_fight_click = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L21_1
  L5_2 = "on_mine_looted"
  L6_2 = L0_1.tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L24_1.on_mine_looted = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2
  L1_2 = A0_2.get_mine_model
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "attacked islands have not current mine. No chest"
    L2_2(L3_2)
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.get_wins_progress
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.size
  L5_2 = L5_2.width
  L6_2 = L2_2 ~= 1
  L4_2.visible = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "chest_lbl"
  L6_2 = L6_2(L7_2, L8_2)
  if L2_2 == 1 then
    L7_2 = TRSTR
    L7_2 = L7_2["tower.victory_reward"]
    L6_2.caption = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = 0
    L9_2 = 6
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.position = L7_2
  else
    L7_2 = TRSTR
    L7_2 = L7_2["tower.victory_rewards"]
    L6_2.caption = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = 0
    L9_2 = -5
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.position = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L5_2 / L2_2
    L7_2 = L7_2(L8_2)
    L5_2 = L7_2 * L2_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = L5_2
    L10_2 = 14
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.size = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.destroyAllChilds
    L8_2(L9_2)
    L8_2 = 1
    L9_2 = L2_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L4_2
      L12_2 = L4_2.createWidget
      L14_2 = "Widget"
      L15_2 = "nx_common_progress_tile"
      L16_2 = MyGUI
      L16_2 = L16_2.IntCoord
      L17_2 = L11_2 - 1
      L17_2 = L7_2 * L17_2
      L18_2 = 0
      L19_2 = L7_2 + 1
      L20_2 = 14
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L17_2 = MyGUI
      L17_2 = L17_2.Align
      L17_2 = L17_2()
      L18_2 = "taken_"
      L19_2 = L11_2
      L18_2 = L18_2 .. L19_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L12_2.enabled = false
    end
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chests_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = {}
  A0_2.chest = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/islands/chest.layout"
  L11_2 = ""
  L12_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L8_2[1]
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L5_2
  L11_2 = 0
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.position = L9_2
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "chest"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L11_1
  L10_2 = L10_2()
  L11_2 = 0.25
  L13_2 = L10_2
  L12_2 = L10_2.load
  L14_2 = {}
  L15_2 = A0_2.reward_chest
  L14_2.type = L15_2
  L14_2.widget = L9_2
  L14_2.shadow = true
  L15_2 = {}
  L16_2 = 10
  L17_2 = L9_2.height
  L17_2 = L17_2 / 2
  L17_2 = L17_2 + 3
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L14_2.pos = L15_2
  L14_2.scale = L11_2
  L12_2(L13_2, L14_2)
  L12_2 = {}
  L12_2.layout = L8_2
  L12_2.anim = L10_2
  L12_2.idx = 1
  L13_2 = L14_1.instance
  L13_2 = L13_2.model
  L13_2 = L13_2.pvp_arena_chests
  L13_2 = L13_2[1]
  L12_2.model = L13_2
  L13_2 = L18_1.pvp_arena_chest_state
  L13_2 = L13_2.empty
  L12_2.state = L13_2
  A0_2.chest = L12_2
  L12_2 = 1
  L13_2 = L3_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L4_2
    L16_2 = L4_2.findWidget
    L18_2 = "taken_"
    L19_2 = L15_2
    L18_2 = L18_2 .. L19_2
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L16_2.enabled = true
    end
  end
  L12_2 = A0_2.chest
  L12_2 = L12_2.layout
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "tick"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = false
  L13_2 = A0_2.chest
  L13_2 = L13_2.layout
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "chest_progress_lbl"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = false
  if L3_2 < L2_2 then
    L13_2 = A0_2.chest
    L13_2 = L13_2.anim
    L14_2 = L13_2
    L13_2 = L13_2.play
    L15_2 = "static"
    L13_2(L14_2, L15_2)
  else
    L13_2 = A0_2.chest
    L13_2 = L13_2.anim
    L14_2 = L13_2
    L13_2 = L13_2.play
    L15_2 = "jamp"
    L16_2 = true
    L13_2(L14_2, L15_2, L16_2)
  end
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "chest_block"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L13_2
  L13_2 = L13_2.eventMouseButtonClick
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.start_thread
    
    function L2_3()
      local L0_4, L1_4
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.on_chest_click
      L0_4(L1_4)
    end
    
    L0_3(L1_3, L2_3)
  end
  
  L13_2(L14_2, L15_2)
end

L24_1.setup_chests_block = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1
  L2_2 = A0_2.reward_chest
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.wait_close
  L2_2(L3_2)
end

L24_1.on_chest_click = L25_1
return L24_1
