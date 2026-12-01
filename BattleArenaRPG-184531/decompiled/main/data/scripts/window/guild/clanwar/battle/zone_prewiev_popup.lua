local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.busy_indicator"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.units_controller"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.battle.battle"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()
L12_1.name = "clanwar_preview_modal"
L12_1.show_sound = "tap_gui"
L13_1 = L2_1.close_sound
L12_1.close_sound = L13_1
L13_1 = L0_1.class
L13_1 = L13_1()

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  A0_2.window = A1_2
  A0_2.division_id = A2_2
  L5_2 = assert
  L6_2 = A3_2
  L7_2 = "need members"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.members = L5_2
  A0_2.container = A4_2
  A0_2.cell_layout = "ui/guild/clanwar/division_enemy_prewiev.layout"
  A0_2.hero_layout = "ui/hero_cell/nano.layout"
  A0_2.pet_layout = "ui/pets/nano.layout"
  A0_2.titan_layout = "ui/titans/unit_35.layout"
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.members
  L1_2 = #L1_2
  return L1_2
end

L13_1.getItemsCount = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.members
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L13_1.getItemData = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.cell_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  return L3_2
end

L13_1.createWidget = L14_1
L14_1 = "#969696"

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A3_2.update
  if L4_2 then
    L4_2 = A2_2.user
    if L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "user_team"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = true
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "boss"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = false
      L4_2 = A2_2.death
      if L4_2 then
        L4_2 = L14_1
        if L4_2 then
          goto lbl_22
        end
      end
      L4_2 = ""
      ::lbl_22::
      L5_2 = " ("
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["clanwar.beating_reward"]
      L9_2 = A0_2.window
      L9_2 = L9_2.max_scores
      L7_2.count = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L7_2 = ")"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "caption"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L4_2
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["clanwar.heroes_slot"]
      L11_2 = A2_2.idx
      L9_2.idx = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L9_2 = L5_2
      L7_2 = L7_2 .. L8_2 .. L9_2
      L6_2.caption = L7_2
      L7_2 = A0_2
      L6_2 = A0_2.fill_units
      L8_2 = A1_2
      L9_2 = A2_2
      L6_2(L7_2, L8_2, L9_2)
    else
      L4_2 = A2_2.boss_config
      if L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.findWidget
        L6_2 = "user_team"
        L4_2 = L4_2(L5_2, L6_2)
        L4_2.visible = false
        L5_2 = A1_2
        L4_2 = A1_2.findWidget
        L6_2 = "boss"
        L4_2 = L4_2(L5_2, L6_2)
        L4_2.visible = true
        L5_2 = A1_2
        L4_2 = A1_2.findWidget
        L6_2 = "caption"
        L4_2 = L4_2(L5_2, L6_2)
        L4_2.caption = ""
        L5_2 = A1_2
        L4_2 = A1_2.findWidget
        L6_2 = "boss"
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = A2_2.boss_config
        L7_2 = L4_2
        L6_2 = L4_2.findWidget
        L8_2 = "boss_icon"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = L8_1.get_avatar_image
        L8_2 = L5_2.unit_def
        L8_2 = L8_2.name
        L7_2 = L7_2(L8_2)
        L6_2.image = L7_2
        L8_2 = L4_2
        L7_2 = L4_2.findWidget
        L9_2 = "boss_descr"
        L7_2 = L7_2(L8_2, L9_2)
        L9_2 = L4_2
        L8_2 = L4_2.findWidget
        L10_2 = "boss_title"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = A0_2.window
        L9_2 = L9_2.zone_info
        L9_2 = L9_2.immortal
        if L9_2 then
          L10_2 = A0_2
          L9_2 = A0_2.fill_immortal_boss_info
          L11_2 = L8_2
          L12_2 = L7_2
          L13_2 = A0_2.window
          L13_2 = L13_2.zone_info
          L13_2 = L13_2.is_titan
          L9_2(L10_2, L11_2, L12_2, L13_2)
        else
          L10_2 = A0_2
          L9_2 = A0_2.fill_boss_info
          L11_2 = L8_2
          L12_2 = L7_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
  end
end

L13_1.updateWidget = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  if A3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.titan_boss_name"]
    if L4_2 then
      goto lbl_9
    end
  end
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.boss_name"]
  ::lbl_9::
  A1_2.caption = L4_2
  if A3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.immortal_titan_boss_descr_active"]
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.immortal_boss_descr_active"]
  ::lbl_18::
  A2_2.caption = L4_2
end

L13_1.fill_immortal_boss_info = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.window
  L3_2 = L3_2.zone_info
  L3_2 = L3_2.is_unlock
  if L3_2 then
    L3_2 = A0_2.window
    L3_2 = L3_2.zone_info
    L3_2 = L3_2.state
    L4_2 = L4_1.clanwar_zone_state
    L4_2 = L4_2.boss
    if L3_2 ~= L4_2 then
      goto lbl_40
    end
  end
  L3_2 = A0_2.window
  L3_2 = L3_2._zone
  L3_2 = L3_2.def
  L3_2 = L3_2.boss_max_lost_points
  if 0 < L3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.boss_name"]
    L5_2 = " ("
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["clanwar.beating_reward"]
    L7_2.count = L3_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = ")"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    A1_2.caption = L4_2
  else
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.boss_name"]
    A1_2.caption = L4_2
  end
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.boss_descr_active"]
  A2_2.caption = L4_2
  goto lbl_54
  ::lbl_40::
  L3_2 = A0_2.window
  L3_2 = L3_2.zone_info
  L3_2 = L3_2.state
  L4_2 = L4_1.clanwar_zone_state
  L4_2 = L4_2.looted
  if L3_2 == L4_2 then
    L3_2 = TRSTR
    L3_2 = L3_2["clanwar.boss_descr_looted"]
    A2_2.caption = L3_2
  else
    L3_2 = TRSTR
    L3_2 = L3_2["clanwar.boss_descr_disable"]
    A2_2.caption = L3_2
  end
  ::lbl_54::
end

L13_1.fill_boss_info = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2.team
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "units_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = L11_1.sort_hero_list
  L6_2 = L3_2
  L5_2(L6_2)
  L5_2 = L9_1.setup_units_panel
  L6_2 = {}
  L6_2.container = L4_2
  L6_2.units = L3_2
  L7_2 = A0_2.hero_layout
  L6_2.hero_layout = L7_2
  L7_2 = A0_2.pet_layout
  L6_2.pet_layout = L7_2
  L7_2 = A0_2.titan_layout
  L6_2.titan_layout = L7_2
  L7_2 = {}
  L7_2.mirror = true
  L8_2 = A2_2.death
  L7_2.disabled = L8_2
  L6_2.flags = L7_2
  
  function L7_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_hero
    L2_3 = ...
    L0_3(L1_3, L2_3)
  end
  
  L6_2.setup_item = L7_2
  L6_2.multy = 5
  L5_2(L6_2)
end

L13_1.fill_units = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L9_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L10_1.get_unit_name
    L3_3 = A1_3.id
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2.window
    L4_3 = L3_3
    L3_3 = L3_3.show_popup
    L5_3 = A0_3
    L6_3 = L2_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L13_1.setup_hero = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.root = A1_2
  A0_2.outside = A2_2
  L5_2 = Sandbox
  L5_2 = L5_2.ThreadsMgr
  L5_2 = L5_2()
  A0_2.thread = L5_2
  L5_2 = A0_2.thread
  L5_2.DropEmpty = false
  L5_2 = L1_1.bindEvents
  L6_2 = A0_2.root
  L7_2 = A0_2.__index
  L8_2 = A0_2
  L9_2 = nil
  L10_2 = false
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L1_1.bindWindowButtons
  L6_2 = A0_2.root
  L7_2 = A0_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L5_2.visible = false
  L5_2 = A0_2.outside
  L5_2.visible = false
  A0_2.closed = true
  A0_2._division_id = A3_2
  A0_2.guild = A4_2
  L5_2 = L0_1.create_signal
  L5_2 = L5_2()
  A0_2._closed_signal = L5_2
  L5_2 = L7_1
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "busy"
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2.busy = L5_2
end

L12_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.closed
  if not L2_2 then
    L2_2 = A0_2.zone_id
    if L2_2 == A1_2 then
      goto lbl_35
    end
  end
  L2_2 = A0_2.scene
  L2_2 = L2_2.map
  L3_2 = L2_2
  L2_2 = L2_2.move_to_zone
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scene
  L2_2 = L2_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_selected
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.teams = nil
  A0_2.zone_id = A1_2
  L2_2 = A0_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_map_divisions
  L3_2 = A0_2._division_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_zone
  L5_2 = A0_2.zone_id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._zone = L3_2
  L3_2 = A0_2._zone
  L3_2 = L3_2.def
  L3_2 = L3_2.is_titan
  A0_2._is_titan = L3_2
  A0_2._choose_data = nil
  L4_2 = A0_2
  L3_2 = A0_2.show
  L3_2(L4_2)
  ::lbl_35::
end

L12_1.show_zone = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = assert
  L2_2 = A0_2.zone_id
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = A0_2._zone
  L1_2(L2_2)
  A0_2.closed = false
  L1_2 = A0_2._closed_signal
  L2_2 = L1_2
  L1_2 = L1_2.Reset
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.setVisibleSmooth
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.outside
  L1_2.visible = true
  L1_2 = ui_event_sound
  L2_2 = A0_2.show_sound
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "building.clanwar_point_"
  L4_2 = A0_2.zone_id
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = A0_2.scene
  L1_2 = L1_2._is_hi
  A0_2.is_hi = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "defenders_list"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2.scroll = 0
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "lock_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.calc_scores
  L4_2 = A0_2.zone_id
  L5_2 = 0
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.max_scores = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_zone
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L12_1.show = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.closed
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.unlock
  L2_2(L3_2)
  L2_2 = A0_2.popup
  if L2_2 then
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
  end
  L2_2 = A0_2.busy
  if L2_2 then
    L2_2 = A0_2.busy
    L3_2 = L2_2
    L2_2 = L2_2.hide
    L2_2(L3_2)
  end
  L2_2 = A0_2.scene
  L2_2 = L2_2.map
  L3_2 = L2_2
  L2_2 = L2_2.reset_selected
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = A0_2.close_sound
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.setVisibleSmooth
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.outside
  L2_2.visible = false
  A0_2.closed = true
  L2_2 = A0_2._closed_signal
  L3_2 = L2_2
  L2_2 = L2_2.Emmit
  L2_2(L3_2)
end

L12_1.close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  A0_2.zone_info = L1_2
  L1_2 = L3_1.instance
  L2_2 = A0_2._zone
  L3_2 = L2_2
  L2_2 = L2_2.get_defenders
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L4_2 = A0_2.zone_info
  L4_2.defenders = L2_2
  L4_2 = A0_2.zone_info
  L5_2 = {}
  L4_2.death = L5_2
  L4_2 = A0_2.zone_info
  L5_2 = L2_2[1]
  if L5_2 then
    L5_2 = L4_1.clanwar_zone_state
    L5_2 = L5_2.defended
    if L5_2 then
      goto lbl_24
    end
  end
  L5_2 = L4_1.clanwar_zone_state
  L5_2 = L5_2.boss
  ::lbl_24::
  L4_2.state = L5_2
  L4_2 = A0_2.zone_info
  L5_2 = A0_2._zone
  L6_2 = L5_2
  L5_2 = L5_2.is_unlock_defend
  L5_2 = L5_2(L6_2)
  L4_2.is_unlock = L5_2
  L4_2 = A0_2.zone_info
  L5_2 = A0_2._zone
  L5_2 = L5_2.def
  L5_2 = L5_2.immortal
  L4_2.immortal = L5_2
  L4_2 = A0_2.zone_info
  L5_2 = A0_2._zone
  L5_2 = L5_2.def
  L5_2 = L5_2.is_titan
  L4_2.is_titan = L5_2
end

L12_1.update_zone = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_zone
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.sort_teams
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L12_1.on_show_modal = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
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

L12_1.show_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2.zone_id
    L1_3 = {}
    L2_3 = A0_2.zone_info
    L2_3 = L2_3.is_unlock
    if L2_3 then
      L2_3 = 1
      L3_3 = ipairs
      L4_3 = A0_2.zone_info
      L4_3 = L4_3.defenders
      if not L4_3 then
        L4_3 = {}
      end
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = L7_3.uid
        L9_3 = L1_2.clanwar
        L10_3 = L9_3
        L9_3 = L9_3.get_player_teams
        L11_3 = L8_3
        L12_3 = A0_2._is_titan
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L10_3 = A0_2.zone_id
        if L0_3 ~= L10_3 then
          return
        end
        L10_3 = L1_2.clanwar
        L11_3 = L10_3
        L10_3 = L10_3.get_player_info
        L12_3 = L8_3
        L10_3 = L10_3(L11_3, L12_3)
        L11_3 = ipairs
        L12_3 = L7_3.teams
        L11_3, L12_3, L13_3 = L11_3(L12_3)
        for L14_3, L15_3 in L11_3, L12_3, L13_3 do
          L16_3 = L9_3[L15_3]
          if not L16_3 then
            L16_3 = {}
          end
          L17_3 = table
          L17_3 = L17_3.insert
          L18_3 = L1_3
          L19_3 = {}
          L19_3.user = L10_3
          L19_3.team_id = L15_3
          L19_3.team = L16_3
          L19_3.idx = L2_3
          L20_3 = A0_2.zone_info
          L20_3 = L20_3.death
          L20_3 = L20_3[L8_3]
          if L20_3 then
            L20_3 = A0_2.zone_info
            L20_3 = L20_3.death
            L20_3 = L20_3[L8_3]
            L20_3 = L20_3[L15_3]
            if L20_3 then
              goto lbl_61
            end
          end
          L20_3 = false
          ::lbl_61::
          L19_3.death = L20_3
          L17_3(L18_3, L19_3)
          L2_3 = L2_3 + 1
        end
      end
    end
    A0_2.teams = L1_3
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = A0_2.teams
    L4_3 = {}
    L5_3 = A0_2._zone
    L5_3 = L5_3.def
    L5_3 = L5_3.boss_config
    L4_3.boss_config = L5_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_2.busy
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.sort_teams
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.setup_window
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L12_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.teams
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.boss_config
    if L2_3 then
      L2_3 = A1_3.death
      if not L2_3 then
        L2_3 = false
        return L2_3
      end
      L2_3 = A0_2.zone_info
      L2_3 = L2_3.state
      L3_3 = L4_1.clanwar_zone_state
      L3_3 = L3_3.looted
      L2_3 = L2_3 ~= L3_3
      return L2_3
    end
    L2_3 = A1_3.boss_config
    if L2_3 then
      L2_3 = A0_3.death
      if not L2_3 then
        L2_3 = true
        return L2_3
      end
      L2_3 = A0_2.zone_info
      L2_3 = L2_3.state
      L3_3 = L4_1.clanwar_zone_state
      L3_3 = L3_3.looted
      L2_3 = L2_3 == L3_3
      return L2_3
    end
    L2_3 = A0_3.death
    L3_3 = A1_3.death
    if L2_3 == L3_3 then
      L2_3 = A0_3.idx
      L3_3 = A1_3.idx
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.death
    L2_3 = not L2_3
    return L2_3
  end
  
  L1_2(L2_2, L3_2)
end

L12_1.sort_teams = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.teams
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "defenders_list"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = A0_2.defenders_delegate
  if not L2_2 then
    L2_2 = L13_1
    L3_2 = A0_2
    L4_2 = A0_2._division_id
    L5_2 = A0_2.teams
    L6_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L1_2.delegate = L2_2
    A0_2.defenders_delegate = L2_2
  else
    L2_2 = A0_2.defenders_delegate
    L3_2 = A0_2.teams
    L2_2.members = L3_2
    L2_2 = A0_2.defenders_delegate
    L2_2 = L2_2.container
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "lock_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.height
  L4_2 = A0_2.zone_info
  L4_2 = L4_2.is_unlock
  if L4_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L1_2.width
    L6_2 = L3_2 - 44
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.size = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L1_2.left
    L6_2 = 33
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.position = L4_2
    L2_2.visible = false
  else
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L1_2.width
    L6_2 = L3_2 - 44
    L6_2 = L6_2 - 24
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.size = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L1_2.left
    L6_2 = 57
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.position = L4_2
    L2_2.visible = true
    L4_2 = A0_2.zone_info
    L4_2 = L4_2.immortal
    if L4_2 then
      L4_2 = TRSTR
      L4_2 = L4_2["clanwar.locked_zone.immortal"]
      if L4_2 then
        goto lbl_77
      end
    end
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.locked_zone.prepear"]
    ::lbl_77::
    L2_2.caption = L4_2
  end
end

L12_1.setup_window = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_zone
  L2_2(L3_2)
end

L12_1.process_events = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "function" then
    L3_2 = Sandbox
    L3_2 = L3_2.LuaThread
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L2_2 = A1_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.Update
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L12_1.start_thread = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._closed_signal
  L2_2 = L1_2
  L1_2 = L1_2.Wait
  L1_2(L2_2)
end

L12_1.wait_close = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._lock
  if L2_2 then
    return
  end
  L2_2 = A0_2.zone_id
  L2_2 = L2_2 - 1
  if L2_2 < 1 then
    L3_2 = L6_1.clanwar_map_configs
    L3_2 = L3_2.by_id_sorted
    L2_2 = #L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_zone
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L12_1.on_prev_button_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._lock
  if L2_2 then
    return
  end
  L2_2 = A0_2.zone_id
  L2_2 = L2_2 + 1
  L3_2 = L6_1.clanwar_map_configs
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  if L2_2 > L3_2 then
    L2_2 = 1
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_zone
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L12_1.on_nex_button_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2
  A0_2._lock = true
end

L12_1.lock = L15_1

function L15_1(A0_2)
  local L1_2
  A0_2._lock = nil
end

L12_1.unlock = L15_1
return L12_1
