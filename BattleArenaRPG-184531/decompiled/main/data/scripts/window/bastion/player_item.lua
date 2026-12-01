local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.widgetType = 1
L9_1.size = 38

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._parent = A1_2
  A0_2._data = A2_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.bastion
  L4_2 = L3_2
  L3_2 = L3_2.compare_place
  L5_2 = A2_2.place
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._is_hi = L3_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/bastion/player_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.widget = L2_2
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "points_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.currency
  L3_2 = L3_2.bastion_points
  L2_2.image = L3_2
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "atk"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.setup_button_click
  L4_2 = L2_2
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._parent
    L1_3 = L0_3
    L0_3 = L0_3.on_atk_click
    L2_3 = A0_2.widget
    L3_3 = A0_2._data
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.widget
  return L3_2
end

L9_1.create_widget = L10_1
L10_1 = {}
L11_1 = "#fae86c"
L12_1 = "#d4d4d4"
L13_1 = "#cb833c"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.widget
  L2_2 = A0_2._data
  L3_2 = L2_1.instance
  L3_2 = L3_2.bastion
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "self_selected_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.setup_top_element_bg
  L6_2 = L4_2
  L7_2 = L2_2.uid
  L8_2 = L2_1.instance
  L8_2 = L8_2.user_id
  L7_2 = L7_2 == L8_2
  L5_2(L6_2, L7_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "user_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L6_1.fill_player_cell
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "player_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L2_2.vip_level
  L8_2.vip = L9_2
  L9_2 = L2_2.level
  L8_2.level = L9_2
  L9_2 = L2_2.avatar
  L8_2.avatar = L9_2
  L9_2 = L2_2.uid
  L8_2.uid = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.name_shrinker
  L7_2 = L5_2
  L8_2 = L2_2.name
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = ""
  end
  L5_2.caption = L6_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "points_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "reward_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "win_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_2.place
  if not L9_2 then
    L9_2 = 0
  end
  L9_2 = L10_1[L9_2]
  if not L9_2 then
    L9_2 = ""
  end
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "index"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L12_2 = L2_2.place
  L11_2 = L11_2 .. L12_2
  L10_2.caption = L11_2
  L11_2 = L6_2
  L10_2 = L6_2.findWidget
  L12_2 = "points"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L3_1.int_to_string
  L12_2 = L2_2.scores
  if not L12_2 then
    L12_2 = 0
  end
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L10_2 = L7_1.bastion_phase_rating
  L10_2 = L10_2.by_id
  L10_2 = L10_2[1]
  L11_2 = A0_2._is_hi
  if L11_2 then
    L11_2 = L10_2.phase_hi_max_rating
    if L11_2 then
      goto lbl_87
    end
  end
  L11_2 = L10_2.phase_lo_max_rating
  ::lbl_87::
  L12_2 = "#ffea70"
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["bastion.opponent.beating_reward"]
  L14_2.count = L11_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2 = L12_2 .. L13_2
  L8_2.caption = L12_2
  L7_2.visible = false
  L13_2 = L3_2
  L12_2 = L3_2.get_active_type_def
  L12_2 = L12_2(L13_2)
  if L12_2 then
    L13_2 = L12_2.final_rewards
    L13_2 = L13_2.by_place
    L14_2 = L2_2.place
    L13_2 = L13_2[L14_2]
    if L13_2 then
      L14_2 = L13_2.rewards
      if L14_2 then
        L14_2 = next
        L15_2 = L13_2.rewards
        L15_2 = L15_2[1]
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L15_2 = A0_2
          L14_2 = A0_2.fill_list_rewards
          L16_2 = L7_2
          L17_2 = L13_2.rewards
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L13_2 = A0_2.widget
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "atk"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2.widget
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "status"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A0_2._parent
  L15_2 = L15_2.phase
  L17_2 = L3_2
  L16_2 = L3_2.can_attack_opponent
  L18_2 = L15_2
  L19_2 = L2_2.uid
  L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
  if L16_2 then
    L13_2.visible = true
    L18_2 = L2_1.instance
    L19_2 = L18_2
    L18_2 = L18_2.check_server_update
    L18_2 = L18_2(L19_2)
    L18_2 = not L18_2
    L13_2.stateSelected = L18_2
    L14_2.visible = false
  else
    L13_2.stateSelected = false
    if L17_2 == "is_me" then
      L13_2.visible = false
      L14_2.visible = true
      L18_2 = TRSTR
      L18_2 = L18_2["chat.user_info.it_is_you"]
      L14_2.caption = L18_2
    elseif L17_2 == "is_attacked" then
      L13_2.visible = false
      L14_2.visible = true
      L19_2 = L3_2
      L18_2 = L3_2.get_model
      L18_2 = L18_2(L19_2)
      L19_2 = L18_2
      L18_2 = L18_2.get_battle
      L20_2 = L2_2.uid
      L18_2 = L18_2(L19_2, L20_2)
      if L18_2 then
        L20_2 = L18_2
        L19_2 = L18_2.get_result
        L19_2 = L19_2(L20_2)
        L20_2 = L1_1.battle_result_code
        L20_2 = L20_2.win
        if L19_2 == L20_2 then
          L20_2 = "#ffea70"
          if L20_2 then
            goto lbl_175
          end
        end
        L20_2 = "#969696"
        ::lbl_175::
        L21_2 = L20_2
        L22_2 = TRSTR
        L23_2 = "bastion_battle.result_"
        L24_2 = L19_2
        L23_2 = L23_2 .. L24_2
        L22_2 = L22_2[L23_2]
        L21_2 = L21_2 .. L22_2
        L14_2.caption = L21_2
      else
        L19_2 = TRSTR
        L19_2 = L19_2["quantum_converter_heroes.unavailable"]
        L14_2.caption = L19_2
      end
    else
      L13_2.visible = true
      L14_2.visible = false
    end
  end
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = 253
  L20_2 = L7_2.top
  L18_2 = L18_2(L19_2, L20_2)
  L7_2.position = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = 299
  L20_2 = L6_2.top
  L18_2 = L18_2(L19_2, L20_2)
  L6_2.position = L18_2
  L18_2 = MyGUI
  L18_2 = L18_2.IntPoint
  L19_2 = L5_2.left
  L20_2 = 12
  L18_2 = L18_2(L19_2, L20_2)
  L5_2.position = L18_2
  L19_2 = L3_2
  L18_2 = L3_2.is_completed
  L18_2 = L18_2(L19_2)
  if L18_2 then
    L13_2.visible = false
    L14_2.visible = false
    L8_2.visible = false
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = 329
    L21_2 = L7_2.top
    L19_2 = L19_2(L20_2, L21_2)
    L7_2.position = L19_2
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = 375
    L21_2 = L6_2.top
    L19_2 = L19_2(L20_2, L21_2)
    L6_2.position = L19_2
  elseif not L16_2 then
    L8_2.visible = false
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = 253
    L21_2 = L7_2.top
    L19_2 = L19_2(L20_2, L21_2)
    L7_2.position = L19_2
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = 299
    L21_2 = L6_2.top
    L19_2 = L19_2(L20_2, L21_2)
    L6_2.position = L19_2
  end
  L19_2 = L8_2.visible
  if L19_2 then
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = L5_2.left
    L21_2 = 5
    L19_2 = L19_2(L20_2, L21_2)
    L5_2.position = L19_2
  end
end

L9_1.update_widget = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.amount
  L3_2 = A0_2._data
  L4_2 = L2_1.instance
  L5_2 = nil
  L6_2 = L3_2.uid
  L7_2 = L4_2.user_id
  if L6_2 == L7_2 then
    L6_2 = A1_2.type
    L7_2 = L1_1.reward_type
    L7_2 = L7_2.essence
    if L6_2 == L7_2 then
      L6_2 = L4_2.model
      L6_2 = L6_2.bastion
      L8_2 = L6_2
      L7_2 = L6_2.get_pass
      L10_2 = L4_2
      L9_2 = L4_2.server_time
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L9_2 = L6_2
      L8_2 = L6_2.has_champion_pass
      L11_2 = L4_2
      L10_2 = L4_2.server_time
      L10_2, L11_2 = L10_2(L11_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L5_2 = "#67EF54"
        L8_2 = math
        L8_2 = L8_2.ceil
        L9_2 = L7_1.bastion_settings
        L9_2 = L9_2.champion_pass_bonus
        L9_2 = L2_2 * L9_2
        L9_2 = L9_2 / 100
        L8_2 = L8_2(L9_2)
        L2_2 = L2_2 + L8_2
      else
        if L7_2 then
          L8_2 = L7_1.bastion_settings
          L8_2 = L8_2.advanced_pass_donate_id
          if L7_2 == L8_2 then
            L5_2 = "#67EF54"
            L8_2 = math
            L8_2 = L8_2.ceil
            L9_2 = L7_1.bastion_settings
            L9_2 = L9_2.advanced_pass_bonus
            L9_2 = L2_2 * L9_2
            L9_2 = L9_2 / 100
            L8_2 = L8_2(L9_2)
            L2_2 = L2_2 + L8_2
        end
        elseif L7_2 then
          L8_2 = L7_1.bastion_settings
          L8_2 = L8_2.pass_donate_id
          if L7_2 == L8_2 then
            L5_2 = "#67EF54"
            L8_2 = math
            L8_2 = L8_2.ceil
            L9_2 = L7_1.bastion_settings
            L9_2 = L9_2.common_pass_bonus
            L9_2 = L2_2 * L9_2
            L9_2 = L9_2 / 100
            L8_2 = L8_2(L9_2)
            L2_2 = L2_2 + L8_2
          end
        end
      end
    end
    L6_2 = L4_2.bastion
    L7_2 = L6_2
    L6_2 = L6_2.is_multy
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L4_2.bastion
      L7_2 = L6_2
      L6_2 = L6_2.get_active_type_def
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        L6_2 = {}
      end
      L5_2 = "#67EF54"
      L7_2 = L6_2.multiplicator
      if not L7_2 then
        L7_2 = 1
      end
      L2_2 = L2_2 * L7_2
    end
  end
  L6_2 = L2_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L9_1.get_reward_amount = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A1_2.visible = true
  L4_2 = A1_2
  L3_2 = A1_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_reward_amount
    L12_2 = L9_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L4_2
    L14_2 = {}
    L15_2 = L9_2.type
    L14_2.type = L15_2
    L15_2 = L9_2.id
    L14_2.id = L15_2
    L14_2.amount = L10_2
    L15_2 = L9_2.tag
    L14_2.tag = L15_2
    L15_2 = {}
    L15_2.text_color = L11_2
    L14_2.conf = L15_2
    L12_2(L13_2, L14_2)
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L3_2
  L7_2 = {}
  L7_2.type = "all_rewards"
  L7_2.rewards = L4_2
  L8_2 = A0_2._parent
  L8_2 = L8_2.window
  L8_2 = L8_2.all_rewards_popup
  L7_2.popup = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L5_1.fill_reawrds_with_cup
  L6_2 = A1_2
  L7_2 = L3_2
  L8_2 = {}
  L9_2 = A0_2._parent
  L9_2 = L9_2.item_popup
  L8_2.popup = L9_2
  L5_2(L6_2, L7_2, L8_2)
end

L9_1.fill_list_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L2_2 = 0.2
  L3_2 = L8_1.build_sequency
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerScaleY
  L8_2 = L1_2.Transform
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 1
  L6_2.End = 0.05
  L6_2[1] = L7_2
  L5_2.time = L2_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "content"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = false
  end
  
  L5_2.on_end = L7_2
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = L1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L9_1.anim_hide = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L2_2 = L1_2.Transform
  L2_2.ScaleY = 0.05
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "content"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L9_1.set_hide = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.widget
  if not L1_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "content"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = 0.2
  L3_2 = L8_1.build_sequency
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerScaleY
  L8_2 = L1_2.Transform
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 0.05
  L6_2.End = 1
  L6_2[1] = L7_2
  L5_2.time = L2_2
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = L1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L9_1.anim_show = L11_1
return L9_1
