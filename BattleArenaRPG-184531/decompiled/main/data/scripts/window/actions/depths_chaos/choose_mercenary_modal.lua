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
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.hero_scene_class"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.actions.depths_chaos.team_hero_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "depths_chaos.room_mercenary_wnd"
L11_1 = L0_1.class
L12_1 = L5_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2)
  local L1_2
end

L11_1.add_platform = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = L4_1.skill_slots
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
    L10_2 = L4_1.skills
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
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "skill_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = L4_2.width
  L7_2 = #L1_2
  L7_2 = L7_2 * 20
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 * 0.5
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.setUserString
  L8_2 = "position_x"
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.window
  L7_2 = L9_1
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/common/notification_popup2.layout"
  L11_2 = ""
  L12_2 = A0_2.root
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L8_2[1]
  L9_2 = {}
  L9_2.resizable = true
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.skill_popup = L7_2
  L6_2 = L6_1.setup_skill_panel
  L7_2 = L1_2
  L8_2 = A0_2.setup_skill_data
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.fill_skills = L12_1

function L12_1(A0_2)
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
    L3_2 = L9_1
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
  L2_2 = L6_1.setup_tags_panel
  L3_2 = L1_2
  L4_2 = A0_2.root
  L2_2(L3_2, L4_2)
end

L11_1.fill_tags = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._hero_proto
  L2_2 = L7_1
  L3_2 = {}
  L4_2 = L1_2
  L3_2[1] = L4_2
  L4_2 = L1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L11_1.on_click = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L10_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._battle_buff_type = "hire"
  A0_2.layout = "ui/actions/depths_chaos/choose_mercenary_window.layout"
  L5_2 = {}
  A0_2.heroes_scenes = L5_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs_info = L1_2
  L1_2 = A0_2.battle_buffs_info
  if L1_2 then
    L1_2 = A0_2.battle_buffs_info
    L1_2 = L1_2[1]
    if L1_2 then
      goto lbl_13
    end
  end
  A0_2._skip_content = true
  do return end
  ::lbl_13::
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "do_win"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.have_choose
  L2_2 = not L2_2
  L1_2.visible = L2_2
end

L10_1.setup_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._point
  L2_2 = L1_2
  L1_2 = L1_2.get_room_mercenary
  L3_2 = A0_2.room_data
  L3_2 = L3_2.room_id
  return L1_2(L2_2, L3_2)
end

L10_1.fill_battle_buffs = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.fill_buff
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L10_1.fill_quality_glow
  L4_2 = A0_2._point_data
  L4_2 = L4_2.quality
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.load_hero
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_used_unit
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.fill_buff = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.heroes_scenes
  L3_2 = L3_2[A1_2]
  if L3_2 then
    return
  end
  L3_2 = {}
  L3_2.id = A1_2
  L3_2.mercenary = true
  L4_2 = L2_1.instance
  L4_2 = L4_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.path_unit_proto
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "hero_scene_w"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L11_1
  L6_2 = L4_2
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2._hero_proto = L3_2
  L5_2.scene_layout = "ui/actions/depths_chaos/hero_scene.layout"
  L6_2 = {}
  L6_2.skill_layout = "ui/common/skill_icon_20.layout"
  L6_2.anim_off = true
  L5_2.setup_skill_data = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.set_hero_def
  L8_2 = L4_1.units
  L8_2 = L8_2.by_id
  L8_2 = L8_2[A1_2]
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.set_scale
  L8_2 = 0.8
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.setup_hero
  L6_2(L7_2)
  L6_2 = A0_2.heroes_scenes
  L6_2[A1_2] = L5_2
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L10_1.fill_buff_layout
  L8_2 = L6_2
  L9_2 = L3_2
  L7_2(L8_2, L9_2)
  L6_2.visible = false
  L8_2 = A2_2
  L7_2 = A2_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L8_1.get_hero_name
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
  end
end

L10_1.load_hero = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "choose"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "used_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.depths_chaos_mercenary
  L6_2 = L5_2
  L5_2 = L5_2.get_all
  L5_2, L6_2 = L5_2(L6_2)
  if L4_2 then
    L7_2 = L6_2[A1_2]
    L4_2.visible = L7_2
    L7_2 = L4_2.visible
    L7_2 = not L7_2
    L3_2.visible = L7_2
    L7_2 = L3_2.visible
    if L7_2 then
      A0_2.have_choose = true
    end
  end
end

L10_1.check_used_unit = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = true
    L4_2 = L6_1.drop_rewards_widget
    L5_2 = L3_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.drop_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.command_in_progress
  if L3_2 then
    return
  end
  L3_2 = L2_1.instance
  L4_2 = L3_2.depths_chaos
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
  L5_2 = L10_1.baseclass
  L5_2 = L5_2.do_choose_buff
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L10_1.do_choose_buff = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L5_2.is_mercenary = true
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.setUserString
  L4_2 = "drop_to"
  L5_2 = "depths_chaos_items"
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.fill_buff_layout = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.setup_ui
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.battle_buffs_info
  L1_2 = #L1_2
  L1_2 = 3 - L1_2
  if 0 < L1_2 then
    L2_2 = 3
    L3_2 = L1_2
    L4_2 = -1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "buff_"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    end
    L2_2 = 120 * L1_2
    L2_2 = L2_2 * 0.5
    L2_2 = 12 + L2_2
    L3_2 = 1
    L4_2 = A0_2.battle_buffs_info
    L4_2 = #L4_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "buff_"
      L10_2 = L6_2
      L9_2 = L9_2 .. L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = MyGUI
      L8_2 = L8_2.IntPoint
      L9_2 = L2_2
      L10_2 = L7_2.top
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.position = L8_2
      L8_2 = L2_2 + 135
      L2_2 = L8_2 + 5
    end
  end
end

L10_1.setup_ui = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.have_choose
  if L2_2 then
    L2_2 = A0_2.tags_popup
    if L2_2 then
      L2_2 = A0_2.tags_popup
      L3_2 = L2_2
      L2_2 = L2_2.show_on_widget
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["depths_chaos.choose_mercenary.caption"]
      L2_2(L3_2, L4_2, L5_2)
    end
    return
  end
  L2_2 = L2_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.create_choose_cmd
  L5_2 = nil
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
end

L10_1.on_do_win_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.inventory_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = "units"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L10_1.on_inventory_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.heroes_scenes
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_window_close
    L6_2(L7_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L12_1
return L10_1
