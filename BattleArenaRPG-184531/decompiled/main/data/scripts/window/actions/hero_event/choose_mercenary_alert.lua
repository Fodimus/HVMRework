local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_event.choose_battle_buffs_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.hero_event.prev_point_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.hero_scene_class"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "he_choose_mercenary_wnd"
L14_1 = L0_1.class
L15_1 = L10_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = L9_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._hero_proto
  L3_2 = L3_2.rank
  L4_2 = 1
  L5_2 = #L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L2_2[L7_2]
    L9_2 = {}
    L9_2.idx = L7_2
    L10_2 = L8_2.skill_id
    L9_2.id = L10_2
    L10_2 = L8_2.icon
    L9_2.icon = L10_2
    L10_2 = L9_1.skills
    L10_2 = L10_2.by_id
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L9_2.def = L10_2
    L11_2 = L9_2.id
    L12_2 = A0_2.hero_def
    L12_2 = L12_2.basic_skill
    L12_2 = L12_2.id
    if L11_2 ~= L12_2 then
      L11_2 = L8_2.unlock
      if L3_2 >= L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L1_2
        L13_2 = L9_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = A0_2.window
  L4_2 = L4_2.skill_popup
  if not L4_2 then
    L4_2 = A0_2.window
    L5_2 = L11_1
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/common/notification_popup2.layout"
    L9_2 = ""
    L10_2 = A0_2.root
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L7_2 = {}
    L7_2.resizable = true
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.skill_popup = L5_2
  end
  L4_2 = L12_1.setup_skill_panel
  L5_2 = L1_2
  L6_2 = A0_2.setup_skill_data
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "skill_container"
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L14_1.fill_skills = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    if L6_2 == "doctor" then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = L1_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L2_2 = A0_2.window
  L2_2 = L2_2.tags_popup
  if not L2_2 then
    L2_2 = A0_2.window
    L3_2 = L11_1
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
    L2_2.tags_popup = L3_2
  end
  L2_2 = L12_1.setup_tags_panel
  L3_2 = L1_2
  L4_2 = A0_2.root
  L2_2(L3_2, L4_2)
end

L14_1.fill_tags = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._hero_proto
  L2_2 = require
  L3_2 = "client.units_controller"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.set_full_fields
  L4_2 = L1_2
  L5_2 = nil
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = require
  L5_2 = "window.hire_hero.hire_one_hero_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = {}
  L7_2 = L3_2
  L6_2[1] = L7_2
  L7_2 = L1_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.show
  L5_2(L6_2)
end

L14_1.on_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._battle_buff_type = "mercenary"
  A0_2.layout = "ui/actions/hero_event/choose_mercenary_window.layout"
  L2_2 = {}
  A0_2.heroes_scenes = L2_2
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sp_popup = L1_2
end

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tags_popup
  if L1_2 then
    L1_2 = A0_2.tags_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.scene
  L1_2 = L1_2.map
  if L1_2 then
    L1_2 = A0_2.scene
    L1_2 = L1_2.map
    L2_2 = L1_2
    L1_2 = L1_2.reset_selected
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs_info = L1_2
  L1_2 = A0_2.battle_buffs_info
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_reroll_panel
  L1_2(L2_2)
end

L13_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2.point_data = L3_2
  L3_2 = L1_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_user_squad
  L5_2 = get_user_squad
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2[1]
  L4_2 = not L4_2
  L4_2 = not L4_2
  A0_2.squad_is_ready = L4_2
  L4_2 = A0_2.point_data
  L4_2 = L4_2.mercenary
  return L4_2
end

L13_1.fill_battle_buffs = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L13_1.baseclass
  L3_2 = L3_2.fill_buff
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L3_1.instance
  L4_2 = L9_1.hero_event_settings
  L4_2 = L4_2.mercenary_price
  L5_2 = L3_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_he_attack
  L8_2 = L3_2
  L7_2 = L3_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "choose"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.point_data
  L7_2 = L7_2.is_locked
  L7_2 = not L7_2
  L6_2.visible = L7_2
  if L4_2 > L5_2 then
    L7_2 = L5_1.colors
    L7_2 = L7_2.insufficient
    if L7_2 then
      goto lbl_30
    end
  end
  L7_2 = ""
  ::lbl_30::
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["hero_event.choose_mercenary.bnt"]
  L11_2 = L7_2
  L12_2 = L4_2
  L13_2 = "#ffffff"
  L14_2 = TRSTR
  L14_2 = L14_2.icon_he_attack
  L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
  L9_2.price = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L6_2.caption = L8_2
  if L4_2 <= L5_2 then
    L8_2 = A0_2.squad_is_ready
    if L8_2 then
      L8_2 = A0_2.point_data
      L8_2 = L8_2.is_available
    end
    L6_2.stateSelected = L8_2
  else
    L6_2.stateSelected = false
  end
  L9_2 = A0_2
  L8_2 = A0_2.load_hero
  L10_2 = A2_2
  L11_2 = A1_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "cell"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L13_1.fill_buff_layout
    L10_2 = L8_2
    L11_2 = A2_2
    L9_2(L10_2, L11_2)
    L8_2.visible = false
  end
end

L13_1.fill_buff = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.heroes_scenes
  L3_2 = L3_2[A1_2]
  if L3_2 then
    return
  end
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_team_level
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.get_ideal
  L5_2 = A1_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "hero_scene_w"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L14_1
  L7_2 = L5_2
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2._hero_proto = L4_2
  L6_2.scene_layout = "ui/actions/hero_event/hero_scene.layout"
  L7_2 = {}
  L7_2.anim_off = true
  L6_2.setup_skill_data = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.set_hero_def
  L9_2 = L9_1.units
  L9_2 = L9_2.by_id
  L9_2 = L9_2[A1_2]
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.set_scale
  L9_2 = 0.9
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.setup_hero
  L7_2(L8_2)
  L7_2 = A0_2.heroes_scenes
  L7_2[A1_2] = L6_2
end

L13_1.load_hero = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_team_level
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.get_ideal
  L4_2 = A1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.fill_layout
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = {}
  L7_2.is_mercenary = true
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.setUserString
  L6_2 = "drop_to"
  L7_2 = "team_panel"
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.fill_buff_layout = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.hero_event_choose_buff
  L3_2 = {}
  L4_2 = A0_2._battle_buff_type
  L3_2.type = L4_2
  L3_2.buff_id = A1_2
  L4_2 = A0_2._point_id
  L3_2.point_id = L4_2
  return L2_2(L3_2)
end

L13_1.create_choose_cmd = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.check_active
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.command_in_progress
  if L3_2 then
    return
  end
  L3_2 = L3_1.instance
  L4_2 = L3_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_all_units_in_squad
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    if L10_2 == A2_2 then
      L10_2 = A0_2.tags_popup
      if L10_2 then
        L11_2 = A1_2
        L10_2 = A1_2.findWidget
        L12_2 = "choose"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = A0_2.tags_popup
        L12_2 = L11_2
        L11_2 = L11_2.show_on_widget
        L13_2 = L10_2
        L14_2 = TRSTR
        L14_2 = L14_2["hero_event.popup.has_unit"]
        L11_2(L12_2, L13_2, L14_2)
      end
      return
    end
  end
  L5_2 = L9_1.hero_event_settings
  L5_2 = L5_2.mercenary_price
  L6_2 = L3_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_he_attack
  L9_2 = L3_2
  L8_2 = L3_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  if L5_2 > L6_2 then
    L7_2 = L8_1.add_he_attack
    L7_2()
    return
  end
  L7_2 = A0_2._point
  L8_2 = L7_2
  L7_2 = L7_2.dump
  L7_2 = L7_2(L8_2)
  A0_2.point_data = L7_2
  L7_2 = A0_2.point_data
  L7_2 = L7_2.is_available
  if not L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "choose"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.sp_popup
    L9_2 = L8_2
    L8_2 = L8_2.show
    L10_2 = L7_2
    L11_2 = TRSTR
    L11_2 = L11_2["titans_pve.lock_defend"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L7_2 = A0_2.squad_is_ready
  if not L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "choose"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.sp_popup
    L9_2 = L8_2
    L8_2 = L8_2.show
    L10_2 = L7_2
    L11_2 = TRSTR
    L11_2 = L11_2["hero_event.need_team"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  A0_2.accepted = true
  L7_2 = L13_1.baseclass
  L7_2 = L7_2.do_choose_buff
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
end

L13_1.do_choose_buff = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.update_reroll_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._point
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  A0_2.point_data = L1_2
  L1_2 = A0_2.point_data
  L1_2 = L1_2.is_available
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "do_reroll"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "do_reroll_by_gems"
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.visible = false
    L2_2.visible = false
    L3_2 = A0_2.root
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = A0_2.root
    L5_2 = L5_2.width
    L6_2 = 240
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.size = L4_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "reroll_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
  end
end

L13_1.update_reroll_data = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.heroes_scenes = L1_2
end

L13_1.do_reroll_prepear = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A2_2.type = "mercenary"
  A2_2.sub_type = A1_2
  A2_2.k4 = nil
  A2_2.k5 = nil
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "buff_choice"
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.send_gain_stat = L15_1
return L13_1
