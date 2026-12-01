local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.hero_scene_class"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "return_reward_bonus_modal"
L13_1 = L0_1.class
L14_1 = L6_1
L13_1 = L13_1(L14_1)
L12_1.hero_scene_class = L13_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "return_reward"
  end
  A0_2.action_name = L2_2
  A0_2.layout = "ui/actions/return_reward_bonus_window.layout"
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.is_hi_level
  L2_2 = L2_2(L3_2)
  A0_2.unlimited_skills = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "unlimited_skill"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.unlimited_skills
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.resize
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L5_2 = L5_2.parse
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.getUserString
    L8_2 = "WithSkillSize"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["returning_gift.unlimited_skill"]
    L6_2 = L5_1.timediff_to_hms_string
    L8_2 = L1_2
    L7_2 = L1_2.get_def
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2.length
    L8_2 = true
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.time = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.resize
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L5_2 = L5_2.parse
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.getUserString
    L8_2 = "WithoutSkillSize"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L2_2.visible = false
  end
  L4_2 = A0_2
  L3_2 = A0_2.load_hero
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.item_popup
  if not L3_2 then
    L3_2 = L3_1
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
    A0_2.item_popup = L3_2
  end
  L3_2 = {}
  L4_2 = "window_show"
  L3_2.k1 = "bonus"
  L5_2 = A0_2.action_name
  L3_2.k2 = L5_2
  L3_2[1] = L4_2
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "window"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L12_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L7_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L9_1.units
  L3_2 = L3_2.by_id
  L4_2 = assert
  L5_2 = L2_2.hero_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  return L3_2
end

L12_1.get_hero_def = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.unlimited_skills
  if L1_2 then
    L1_2 = 1.4
    return L1_2
  end
  L1_2 = 1.3
  return L1_2
end

L12_1.get_hero_scale = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_scene_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.hero_scene = L2_2
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_hero_def
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_def
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_scale
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_scale
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.setup_hero
  L3_2(L4_2)
  L3_2 = A0_2.unlimited_skills
  if L3_2 then
    L3_2 = {}
    L3_2.size_offset = 9
    L3_2.move_scene_offset = 18
    L4_2 = A0_2.hero_scene
    L5_2 = L4_2
    L4_2 = L4_2.resize
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  else
    L3_2 = {}
    L3_2.size_offset = -9
    L3_2.move_scene_offset = -16
    L4_2 = A0_2.hero_scene
    L5_2 = L4_2
    L4_2 = L4_2.resize
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L12_1.load_hero = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 - 1
  L3_2 = L10_1.return_reward_in_line
  L2_2 = L2_2 / L3_2
  return L1_2(L2_2)
end

function L15_1(A0_2)
  local L1_2
  L1_2 = L10_1.return_reward_in_line
  if A0_2 > L1_2 then
    L1_2 = L10_1.return_reward_in_line
    A0_2 = A0_2 - L1_2
  end
  L1_2 = A0_2 - 1
  L1_2 = L1_2 * 57
  L1_2 = L1_2 + 7
  return L1_2
end

function L16_1(A0_2)
  local L1_2
  return A0_2
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2
  L2_2 = A1_2.get_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = 55
  L4_2 = 14
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reward_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L16_1
  L7_2 = L2_2
  L6_2(L7_2)
  if L2_2 then
    L6_2 = next
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = ipairs
      L7_2 = L2_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L14_1
        L12_2 = L9_2
        L11_2 = L11_2(L12_2)
        L12_2 = L15_1
        L13_2 = L9_2
        L12_2 = L12_2(L13_2)
        L13_2 = L4_1.create_one_reward
        L14_2 = L5_2
        L15_2 = {}
        L15_2.x = L12_2
        L16_2 = L11_2 * L3_2
        L16_2 = L4_2 + L16_2
        L15_2.y = L16_2
        L16_2 = L10_2
        L17_2 = {}
        L17_2.big = true
        L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L13_2.inheritsPick = false
        L16_2 = L13_2
        L15_2 = L13_2.eventMouseButtonPressed
        
        function L17_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = A0_2.item_popup
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = A0_3
          L4_3 = L8_1.get_item_full_descr
          L5_3 = L10_2.id
          L4_3, L5_3 = L4_3(L5_3)
          L1_3(L2_3, L3_3, L4_3, L5_3)
        end
        
        L15_2(L16_2, L17_2)
      end
    end
  end
end

L12_1.fill_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L2_2 = A0_2.action_name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L12_1.get_action_model = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L7_1.instance
  L2_2 = L11_1.start_action
  L3_2 = {}
  L4_2 = A0_2.action_name
  L3_2.action = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L8_1.stat_rewards
    L5_2 = L2_2.rewards
    L6_2 = {}
    L7_2 = "return_reward"
    L6_2[1] = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = L2_1.drop_rewards
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "reward_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    A0_2.accepted = true
    L4_2 = L1_2.checkers_queue
    L5_2 = L4_2
    L4_2 = L4_2.get_checker
    L6_2 = "return_reward"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.force_start
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L12_1.on_get_btn_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L7_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.can_start
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    return
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer_caption"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.timediff_tostring
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L12_1.update = L17_1
return L12_1
