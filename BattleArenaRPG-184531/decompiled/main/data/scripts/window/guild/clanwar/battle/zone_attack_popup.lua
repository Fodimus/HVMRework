local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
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
L12_1.name = "clanwar_attack_modal"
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
  A0_2.cell_layout = "ui/guild/clanwar/division_enemy_defend.layout"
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
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "attack"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonPressed
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_attack_pressed
    L3_3 = A0_3
    L4_3 = A1_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
  return L3_2
end

L13_1.createWidget = L14_1
L14_1 = "#969696"

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "win_lb"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "attack"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "do_attack_lb"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "#24D540"
    L8_2 = TRSTR
    L8_2 = L8_2.YOU_WIN
    L7_2 = L7_2 .. L8_2
    L4_2.caption = L7_2
    L4_2.visible = false
    L5_2.visible = true
    L6_2.visible = true
    L7_2 = A2_2.user
    if L7_2 then
      L8_2 = A1_2
      L7_2 = A1_2.findWidget
      L9_2 = "user_team"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = true
      L8_2 = A1_2
      L7_2 = A1_2.findWidget
      L9_2 = "boss"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = false
      L7_2 = A2_2.death
      if L7_2 then
        L7_2 = L14_1
        if L7_2 then
          goto lbl_39
        end
      end
      L7_2 = ""
      ::lbl_39::
      L8_2 = ""
      L9_2 = A2_2.death
      if L9_2 then
        L9_2 = " ("
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["clanwar.beating_reward_win"]
        L13_2 = A2_2.death
        L11_2.count = L13_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L11_2 = ")"
        L8_2 = L9_2 .. L10_2 .. L11_2
      else
        L9_2 = " ("
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["clanwar.beating_reward"]
        L13_2 = A0_2.window
        L13_2 = L13_2.max_scores
        L11_2.count = L13_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L11_2 = ")"
        L8_2 = L9_2 .. L10_2 .. L11_2
      end
      L10_2 = A1_2
      L9_2 = A1_2.findWidget
      L11_2 = "caption"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L7_2
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2["clanwar.heroes_slot"]
      L14_2 = A2_2.idx
      L12_2.idx = L14_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L12_2 = L8_2
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2.caption = L10_2
      L10_2 = L5_2
      L9_2 = L5_2.findWidget
      L11_2 = "sword"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = 1
      L11_2 = TRSTR
      L11_2 = L11_2.icon_sword
      L10_2 = L10_2 .. L11_2
      L9_2.caption = L10_2
      L9_2 = A2_2.death
      L9_2 = A0_2.window
      L10_2 = L9_2
      L9_2 = L9_2.is_can_attack
      L9_2 = not L9_2 and L9_2
      L5_2.stateSelected = L9_2
      L9_2 = A2_2.death
      L9_2 = not L9_2
      L5_2.visible = L9_2
      L9_2 = A2_2.death
      L9_2 = not L9_2
      L6_2.visible = L9_2
      L9_2 = A2_2.death
      L4_2.visible = L9_2
      L10_2 = A0_2
      L9_2 = A0_2.fill_units
      L11_2 = A1_2
      L12_2 = A2_2
      L9_2(L10_2, L11_2, L12_2)
    else
      L7_2 = A2_2.boss_config
      if L7_2 then
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "user_team"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = false
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "boss"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = true
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "caption"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.caption = ""
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "boss"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A2_2.boss_config
        L10_2 = L7_2
        L9_2 = L7_2.findWidget
        L11_2 = "boss_icon"
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L8_1.get_avatar_image
        L11_2 = L8_2.unit_def
        L11_2 = L11_2.name
        L10_2 = L10_2(L11_2)
        L9_2.image = L10_2
        L11_2 = L7_2
        L10_2 = L7_2.findWidget
        L12_2 = "boss_descr"
        L10_2 = L10_2(L11_2, L12_2)
        L12_2 = L7_2
        L11_2 = L7_2.findWidget
        L13_2 = "boss_title"
        L11_2 = L11_2(L12_2, L13_2)
        L9_2.colour = "#ffffff"
        L9_2.shader = nil
        L13_2 = L7_2
        L12_2 = L7_2.findWidget
        L14_2 = "boss_frame"
        L12_2 = L12_2(L13_2, L14_2)
        L12_2.multistate = 2
        L12_2 = A0_2.window
        L12_2 = L12_2.zone_info
        L12_2 = L12_2.is_titan
        L13_2 = A0_2.window
        L13_2 = L13_2.zone_info
        L13_2 = L13_2.immortal
        if L13_2 then
          if L12_2 then
            L13_2 = TRSTR
            L13_2 = L13_2["clanwar.titan_boss_name"]
            if L13_2 then
              goto lbl_168
            end
          end
          L13_2 = TRSTR
          L13_2 = L13_2["clanwar.boss_name"]
          ::lbl_168::
          L11_2.caption = L13_2
          if L12_2 then
            L13_2 = TRSTR
            L13_2 = L13_2["clanwar.immortal_titan_boss_descr_active"]
            if L13_2 then
              goto lbl_177
            end
          end
          L13_2 = TRSTR
          L13_2 = L13_2["clanwar.immortal_boss_descr_active"]
          ::lbl_177::
          L10_2.caption = L13_2
          L13_2 = L3_1.instance
          L14_2 = L13_2.clanwar
          L15_2 = L14_2
          L14_2 = L14_2.action_update
          L14_2 = L14_2(L15_2)
          L15_2 = L14_2.phase
          if L15_2 then
            L15_2 = L13_2.model
            L15_2 = L15_2.clanwar
            L16_2 = L15_2
            L15_2 = L15_2.get_attacks
            L17_2 = L14_2.phase
            L15_2 = L15_2(L16_2, L17_2)
            if L15_2 then
              goto lbl_193
            end
          end
          L15_2 = 0
          ::lbl_193::
          if L15_2 < 1 then
            L16_2 = TRSTR
            L16_2 = L16_2["clanwar.immortal_boss_descr_looted"]
            L10_2.caption = L16_2
          end
        else
          L13_2 = A0_2.window
          L13_2 = L13_2.zone_info
          L13_2 = L13_2.is_unlock
          if L13_2 then
            L13_2 = A0_2.window
            L13_2 = L13_2.zone_info
            L13_2 = L13_2.state
            L14_2 = L4_1.clanwar_zone_state
            L14_2 = L14_2.boss
            if L13_2 ~= L14_2 then
              goto lbl_239
            end
          end
          L13_2 = A0_2.window
          L13_2 = L13_2._zone
          L14_2 = L13_2
          L13_2 = L13_2.calc_boss_scores
          L15_2 = 0
          L13_2 = L13_2(L14_2, L15_2)
          if 0 < L13_2 then
            L14_2 = TRSTR
            L14_2 = L14_2["clanwar.boss_name"]
            L15_2 = " ("
            L16_2 = L0_1.format
            L17_2 = {}
            L18_2 = TRSTR
            L18_2 = L18_2["clanwar.beating_reward"]
            L17_2.count = L13_2
            L17_2[1] = L18_2
            L16_2 = L16_2(L17_2)
            L17_2 = ")"
            L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
            L11_2.caption = L14_2
          else
            L14_2 = TRSTR
            L14_2 = L14_2["clanwar.boss_name"]
            L11_2.caption = L14_2
          end
          L14_2 = TRSTR
          L14_2 = L14_2["clanwar.boss_descr_active"]
          L10_2.caption = L14_2
          goto lbl_289
          ::lbl_239::
          L13_2 = A0_2.window
          L13_2 = L13_2.zone_info
          L13_2 = L13_2.state
          L14_2 = L4_1.clanwar_zone_state
          L14_2 = L14_2.looted
          if L13_2 == L14_2 then
            L13_2 = L14_1
            L14_2 = TRSTR
            L14_2 = L14_2["clanwar.boss_name"]
            L15_2 = " ("
            L16_2 = L0_1.format
            L17_2 = {}
            L18_2 = TRSTR
            L18_2 = L18_2["clanwar.beating_reward_win"]
            L19_2 = A0_2.window
            L19_2 = L19_2.boss_points
            if not L19_2 then
              L19_2 = 0
            end
            L17_2.count = L19_2
            L17_2[1] = L18_2
            L16_2 = L16_2(L17_2)
            L17_2 = ")"
            L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
            L11_2.caption = L13_2
            L13_2 = L14_1
            L14_2 = TRSTR
            L14_2 = L14_2["clanwar.boss_descr_looted"]
            L13_2 = L13_2 .. L14_2
            L10_2.caption = L13_2
            L5_2.visible = false
            L6_2.visible = false
            L4_2.visible = true
            L13_2 = L14_1
            L9_2.colour = L13_2
            L13_2 = shaders
            L13_2 = L13_2.grayscaled
            L9_2.shader = L13_2
            L14_2 = L7_2
            L13_2 = L7_2.findWidget
            L15_2 = "boss_frame"
            L13_2 = L13_2(L14_2, L15_2)
            L13_2.multistate = 0
          else
            L13_2 = TRSTR
            L13_2 = L13_2["clanwar.boss_name"]
            L11_2.caption = L13_2
            L13_2 = TRSTR
            L13_2 = L13_2["clanwar.boss_descr_disable"]
            L10_2.caption = L13_2
          end
        end
        ::lbl_289::
        L14_2 = L5_2
        L13_2 = L5_2.findWidget
        L15_2 = "sword"
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = 1
        L15_2 = TRSTR
        L15_2 = L15_2.icon_sword
        L14_2 = L14_2 .. L15_2
        L13_2.caption = L14_2
        L13_2 = A0_2.window
        L14_2 = L13_2
        L13_2 = L13_2.is_can_attack
        L13_2 = L13_2(L14_2)
        if L13_2 then
          L14_2 = A0_2.window
          L14_2 = L14_2.zone_info
          L14_2 = L14_2.state
          L15_2 = L4_1.clanwar_zone_state
          L15_2 = L15_2.boss
          if L14_2 ~= L15_2 then
            L13_2 = false
          end
        end
        L5_2.stateSelected = L13_2
      end
    end
  end
end

L13_1.updateWidget = L15_1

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

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.getIndexByWidget
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.getItemData
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.user
  if L5_2 then
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.try_attack
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = L4_2.boss_config
    if L5_2 then
      L5_2 = A0_2.window
      L6_2 = L5_2
      L5_2 = L5_2.try_boss_attack
      L7_2 = A1_2
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L13_1.on_attack_pressed = L15_1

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
  if A1_2 then
    L2_2 = A0_2.closed
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = A0_2.zone_id
  ::lbl_9::
  if L2_2 ~= A1_2 then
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
    L2_2 = L3_1.instance
    L2_2 = L2_2.guild
    L2_2 = L2_2.model
    L2_2 = L2_2.clanwar_enemy_map_divisions
    L3_2 = A0_2._division_id
    L2_2 = L2_2[L3_2]
    L4_2 = L2_2
    L3_2 = L2_2.get_zone
    L5_2 = A0_2.zone_id
    L3_2 = L3_2(L4_2, L5_2)
    A0_2._zone = L3_2
    A0_2._choose_data = nil
    L4_2 = A0_2
    L3_2 = A0_2.show
    L3_2(L4_2)
  end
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
  L2_2 = L3_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.is_hight_for_opponents
  L2_2 = L2_2(L3_2)
  A0_2.is_hi = L2_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.guild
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

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.defender_uid
    if L9_2 == A1_2 then
      L9_2 = L8_2.team_id
      if L9_2 == A2_2 then
        L9_2 = L8_2.result
        if L9_2 then
          L9_2 = L8_2.result
          L10_2 = L4_1.battle_result_code
          L10_2 = L10_2.win
          if L9_2 == L10_2 then
            L9_2 = L8_2.points
            L3_2 = L9_2 or L3_2
            if not L9_2 then
              L3_2 = 0
            end
            break
          end
        end
      end
    end
  end
  return L3_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = nil
  L2_2 = A0_2.zone_info
  if L2_2 then
    L2_2 = A0_2.zone_info
    L1_2 = L2_2.is_unlock
  end
  L2_2 = {}
  L3_2 = A0_2._zone
  L4_2 = L3_2
  L3_2 = L3_2.get_state
  L3_2 = L3_2(L4_2)
  L2_2.state = L3_2
  L3_2 = A0_2._zone
  L4_2 = L3_2
  L3_2 = L3_2.is_unlock_defend
  L3_2 = L3_2(L4_2)
  L2_2.is_unlock = L3_2
  L3_2 = A0_2._zone
  L3_2 = L3_2.def
  L3_2 = L3_2.immortal
  L2_2.immortal = L3_2
  L3_2 = A0_2._zone
  L3_2 = L3_2.def
  L3_2 = L3_2.is_titan
  L2_2.is_titan = L3_2
  A0_2.zone_info = L2_2
  L2_2 = L3_1.instance
  L3_2 = A0_2._zone
  L4_2 = L3_2
  L3_2 = L3_2.get_defenders
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L5_2(L6_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L5_2 = A0_2.zone_info
  L5_2.defenders = L3_2
  L5_2 = A0_2._zone
  L6_2 = L5_2
  L5_2 = L5_2.get_killed
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.guild
  L6_2 = L6_2.model
  L6_2 = L6_2.clanwar_history
  L7_2 = L6_2
  L6_2 = L6_2.get_for_zone
  L8_2 = A0_2._division_id
  L9_2 = A0_2.zone_id
  L11_2 = L2_2
  L10_2 = L2_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L10_2(L11_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.defender_uid
    if L12_2 == "boss" then
      L12_2 = L11_2.result
      L13_2 = L4_1.battle_result_code
      L13_2 = L13_2.win
      if L12_2 == L13_2 then
        L12_2 = L11_2.points
        if not L12_2 then
          L12_2 = 0
        end
        A0_2.boss_points = L12_2
        break
      end
    end
  end
  L7_2 = A0_2.zone_info
  L8_2 = {}
  L7_2.death = L8_2
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.zone_info
    L12_2 = L12_2.death
    L13_2 = L11_2.uid
    L12_2 = L12_2[L13_2]
    if not L12_2 then
      L12_2 = A0_2.zone_info
      L12_2 = L12_2.death
      L13_2 = L11_2.uid
      L14_2 = {}
      L12_2[L13_2] = L14_2
    end
    L12_2 = ipairs
    L13_2 = L11_2.teams
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L15_1
      L18_2 = L6_2
      L19_2 = L11_2.uid
      L20_2 = L16_2
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L18_2 = A0_2.zone_info
      L18_2 = L18_2.death
      L19_2 = L11_2.uid
      L18_2 = L18_2[L19_2]
      L18_2[L16_2] = L17_2
    end
  end
  if L1_2 ~= nil then
    L7_2 = A0_2.zone_info
    L7_2 = L7_2.is_unlock
    if L1_2 ~= L7_2 then
      L7_2 = A0_2.zone_id
      A0_2.need_reload_data = L7_2
    end
  end
end

L12_1.update_zone = L16_1

function L16_1(A0_2)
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

L12_1.on_show_modal = L16_1

function L16_1(A0_2, A1_2, A2_2)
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

L12_1.show_popup = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._start_load
  if L2_2 and A1_2 then
    L2_2 = A0_2.zone_id
    if A1_2 == L2_2 then
      return
    end
  end
  L2_2 = L3_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3
    A0_2._start_load = true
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
        L9_3 = L2_2.clanwar
        L10_3 = L9_3
        L9_3 = L9_3.load_user_data
        L11_3 = L8_3
        L9_3 = L9_3(L10_3, L11_3)
        if not L9_3 then
          L9_3 = {}
        end
        L10_3 = L9_3.teams
        if not L10_3 then
          L10_3 = {}
        end
        L11_3 = L9_3.battle_options
        if not L11_3 then
          L11_3 = {}
        end
        L12_3 = A0_2.zone_id
        if L0_3 ~= L12_3 then
          return
        end
        L12_3 = L2_2.clanwar
        L13_3 = L12_3
        L12_3 = L12_3.get_player_info
        L14_3 = L8_3
        L12_3 = L12_3(L13_3, L14_3)
        L13_3 = ipairs
        L14_3 = L7_3.teams
        L13_3, L14_3, L15_3 = L13_3(L14_3)
        for L16_3, L17_3 in L13_3, L14_3, L15_3 do
          L18_3 = L10_3[L17_3]
          if not L18_3 then
            L18_3 = {}
          end
          L19_3 = table
          L19_3 = L19_3.insert
          L20_3 = L1_3
          L21_3 = {}
          L21_3.user = L12_3
          L21_3.battle_options = L11_3
          L21_3.team_id = L17_3
          L21_3.team = L18_3
          L21_3.idx = L2_3
          L22_3 = A0_2.zone_info
          L22_3 = L22_3.death
          L22_3 = L22_3[L8_3]
          if L22_3 then
            L22_3 = A0_2.zone_info
            L22_3 = L22_3.death
            L22_3 = L22_3[L8_3]
            L22_3 = L22_3[L17_3]
            if L22_3 then
              goto lbl_73
            end
          end
          L22_3 = false
          ::lbl_73::
          L21_3.death = L22_3
          L19_3(L20_3, L21_3)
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
    A0_2._start_load = nil
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.fill_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.teams
  if not L1_2 then
    return
  end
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

L12_1.sort_teams = L16_1

function L16_1(A0_2)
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
    L6_2 = L3_2 - 74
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
    L6_2 = L3_2 - 74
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
    L4_2 = L4_2["clanwar.locked_zone.battle"]
    ::lbl_77::
    L2_2.caption = L4_2
  end
end

L12_1.setup_window = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._choose_data
  return L1_2
end

L12_1.get_attack_data = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._lock
  if L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_can_attack
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.zone_info
  L3_2 = L3_2.state
  L4_2 = L4_1.clanwar_zone_state
  L4_2 = L4_2.defended
  if L3_2 ~= L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["clanwar.wrong_attack.no_defend"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A2_2.user
  L3_2 = L3_2.uid
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2.LOADING
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A2_2.team
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = #L3_2
  if L4_2 == 0 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2.LOADING
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A0_2._zone
  L5_2 = L4_2
  L4_2 = L4_2.get_killed
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.uid
    L11_2 = A2_2.user
    L11_2 = L11_2.uid
    if L10_2 == L11_2 then
      L10_2 = L0_1.is_element_in_table
      L11_2 = L9_2.teams
      L12_2 = A2_2.team_id
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.show_popup
        L12_2 = A1_2
        L13_2 = TRSTR
        L13_2 = L13_2["clanwar.wrong_attack.defender_dead"]
        L10_2(L11_2, L12_2, L13_2)
        return
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.lock
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = A0_2._division_id
  L5_2.division_id = L6_2
  L6_2 = A0_2.zone_id
  L5_2.zone_id = L6_2
  L6_2 = A2_2.user
  L6_2 = L6_2.uid
  L5_2.defender = L6_2
  L6_2 = A2_2.team_id
  L5_2.team_id = L6_2
  L6_2 = A2_2.team
  L5_2.team = L6_2
  L6_2 = A0_2._zone
  L5_2.zone = L6_2
  L6_2 = A2_2.user
  L5_2.user = L6_2
  L6_2 = A2_2.battle_options
  L5_2.battle_options = L6_2
  L6_2 = A0_2._zone
  L6_2 = L6_2.def
  L6_2 = L6_2.is_titan
  L5_2.is_titan = L6_2
  A0_2._choose_data = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.close
  L5_2(L6_2)
end

L12_1.try_attack = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._lock
  if L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_can_attack
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.zone_info
  L3_2 = L3_2.state
  L4_2 = L4_1.clanwar_zone_state
  L4_2 = L4_2.boss
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.zone_info
    L3_2 = L3_2.state
    L4_2 = L4_1.clanwar_zone_state
    L4_2 = L4_2.looted
    if L3_2 == L4_2 then
      L3_2 = TRSTR
      L3_2 = L3_2["clanwar.boss_descr_looted"]
      if L3_2 then
        goto lbl_29
      end
    end
    L3_2 = TRSTR
    L3_2 = L3_2["clanwar.boss_descr_disable"]
    ::lbl_29::
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = {}
  L4_2 = A0_2._division_id
  L3_2.division_id = L4_2
  L4_2 = A0_2.zone_id
  L3_2.zone_id = L4_2
  L4_2 = A0_2._zone
  L3_2.zone = L4_2
  L3_2.boss = true
  L4_2 = A0_2._zone
  L4_2 = L4_2.def
  L4_2 = L4_2.is_titan
  L3_2.is_titan = L4_2
  A0_2._choose_data = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L12_1.try_boss_attack = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.update_zone
  L2_2(L3_2)
  if A1_2 then
    L2_2 = A1_2.clanwar_load_player_info
    if L2_2 then
      L2_2 = A1_2.clanwar_load_player_info
      L3_2 = ipairs
      L4_2 = A0_2.teams
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.user
        if L8_2 then
          L8_2 = L7_2.user
          L8_2 = L8_2.uid
          if L8_2 == L2_2 then
            L8_2 = L3_1.instance
            L8_2 = L8_2.clanwar
            L9_2 = L8_2
            L8_2 = L8_2.get_player_info
            L10_2 = L2_2
            L8_2 = L8_2(L9_2, L10_2)
            L7_2.user = L8_2
          end
        end
      end
    end
  end
  L2_2 = A0_2.defenders_delegate
  if L2_2 then
    L2_2 = A0_2.defenders_delegate
    L2_2 = L2_2.container
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
  end
end

L12_1.process_events = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.guild
  L4_2 = L4_2.model
  L4_2 = L4_2.clanwar_divisions
  L5_2 = L4_2
  L4_2 = L4_2.get_division
  L6_2 = L2_2.user_id
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    if A1_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_popup
      L7_2 = A1_2
      L8_2 = TRSTR
      L8_2 = L8_2["clanwar.wrong_attack.no_division"]
      L5_2(L6_2, L7_2, L8_2)
    end
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2._division_id
  if L4_2 ~= L5_2 then
    if A1_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_popup
      L7_2 = A1_2
      L8_2 = TRSTR
      L8_2 = L8_2["clanwar.wrong_attack.division"]
      L5_2(L6_2, L7_2, L8_2)
    end
    L5_2 = false
    return L5_2
  end
  L5_2 = L2_2.guild
  L5_2 = L5_2.model
  L5_2 = L5_2.clanwar
  L5_2 = L5_2.info
  L5_2 = L5_2.phase
  L6_2 = L3_2.phase
  if L6_2 ~= L5_2 then
    if A1_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_popup
      L8_2 = A1_2
      L9_2 = TRSTR
      L9_2 = L9_2["clanwar.wrong_attack.new_phase"]
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = false
    return L6_2
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.clanwar
  L7_2 = L6_2
  L6_2 = L6_2.can_attack_zone
  L8_2 = A0_2._zone
  L9_2 = L3_2.phase
  L11_2 = L2_2
  L10_2 = L2_2.server_time
  L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L6_2 then
    if A1_2 then
      L9_2 = A0_2
      L8_2 = A0_2.show_popup
      L10_2 = A1_2
      L11_2 = TRSTR
      L12_2 = "clanwar.wrong_attack."
      L13_2 = L7_2
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = false
    return L8_2
  end
  L8_2 = true
  return L8_2
end

L12_1.is_can_attack = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._lock
  if L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.guild.clanwar.battle.replays_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = A0_2._division_id
  L3_2.division_id = L4_2
  L4_2 = A0_2.zone_id
  L3_2.zone_id = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L12_1.on_history_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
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

L12_1.start_thread = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._closed_signal
  L2_2 = L1_2
  L1_2 = L1_2.Wait
  L1_2(L2_2)
end

L12_1.wait_close = L16_1

function L16_1(A0_2, A1_2)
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

L12_1.on_prev_button_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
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

L12_1.on_nex_button_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2._lock = true
end

L12_1.lock = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2._lock = nil
end

L12_1.unlock = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.need_reload_data
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L4_2 = A0_2.need_reload_data
    L2_2(L3_2, L4_2)
    A0_2.need_reload_data = nil
  end
end

L12_1.update = L16_1
return L12_1
