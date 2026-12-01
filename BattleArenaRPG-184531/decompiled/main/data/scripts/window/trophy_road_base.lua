local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.icon"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_info_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2.is_mini = true
  L3_2 = A0_2.text_pref
  if not L3_2 then
    L3_2 = ""
  end
  A0_2.text_pref = L3_2
  L3_2 = A0_2._mechanics
  if not L3_2 then
    L3_2 = ""
  end
  A0_2._mechanics = L3_2
  L3_2 = A0_2._popup_mechanics
  if not L3_2 then
    L3_2 = "none"
  end
  A0_2._popup_mechanics = L3_2
  A0_2.window = A2_2
  A0_2.item_size = 35
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = A0_2.road_container
  if not L5_2 then
    L5_2 = "trophy"
  end
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.root = L3_2
  L3_2 = L8_1
  L4_2 = A1_2
  L5_2 = A0_2._popup_mechanics
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.sb_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_road
  L3_2(L4_2)
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
end

L10_1.create_take_reward_command = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.load_bg = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.get_pass_image = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.get_common_pass = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.get_trophy_road_model = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.get_model = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pass_image
  return L1_2(L2_2)
end

L10_1.get_pass_badge_image = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_pass
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L10_1.get_pass = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.load_bg
  L1_2(L2_2)
  L1_2 = A0_2.root
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L3_2.name = "/images/animations/legend_item_back.nxa"
  L3_2.scale = 0.4
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "reward_animation"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.object = nil
  L6_2 = A0_2
  L5_2 = A0_2.add_anim
  L7_2 = L2_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
end

L10_1.fill_road = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_pass_button
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_trophy_road
  L1_2(L2_2)
end

L10_1.update_visual = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "pass_bnt"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_pass
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_common_pass
    L4_2 = L4_2(L5_2)
    if L3_2 == L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.changeWidgetSkin
      L6_2 = "nx_common_gold_button"
      L4_2(L5_2, L6_2)
      L4_2 = TRSTR
      L4_2 = L4_2["subscribe.upgrade"]
      L2_2.caption = L4_2
    else
      L5_2 = L2_2
      L4_2 = L2_2.changeWidgetSkin
      L6_2 = "nx_common_green_button"
      L4_2(L5_2, L6_2)
      L4_2 = TRSTR
      L4_2 = L4_2["collection.rewards"]
      L2_2.caption = L4_2
    end
  else
    L5_2 = L2_2
    L4_2 = L2_2.changeWidgetSkin
    L6_2 = "nx_common_gold_button"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2.ACTIVATE
    L2_2.caption = L4_2
  end
end

L10_1.update_pass_button = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.root
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_road_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_progress_for_next_reward
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if 0 < L4_2 then
    L6_2 = L1_2
    L5_2 = L1_2.findWidget
    L7_2 = "title"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L9_2 = A0_2.text_pref
    L10_2 = ".trophy_road_header"
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L7_2.count = L4_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  else
    L6_2 = L1_2
    L5_2 = L1_2.findWidget
    L7_2 = "title"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["bastion.trophy_road_header_final"]
    L5_2.caption = L6_2
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_max_trophy_progress
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_trophy_rewards
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.do_no_rewards
    L7_2(L8_2)
    return
  end
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "trophy_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = {}
  L9_2 = {}
  L10_2 = pairs
  L11_2 = L6_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = {}
    L16_2 = L14_2.id
    L15_2.item_id = L16_2
    L16_2 = L2_1.extra_reward_type
    L16_2 = L16_2._tostring
    L17_2 = L14_2.reward_type
    L16_2 = L16_2[L17_2]
    L15_2.string_type = L16_2
    L16_2 = L14_2.reward_type
    L15_2.type = L16_2
    L16_2 = L14_2.reward_id
    L15_2.id = L16_2
    L16_2 = L14_2.reward_amount
    L15_2.amount = L16_2
    L16_2 = L14_2.reward_tag
    L15_2.tag = L16_2
    L16_2 = L14_2.is_donate
    L15_2.is_donate = L16_2
    L16_2 = L14_2.progress_target
    L15_2.progress = L16_2
    L16_2 = L14_2.reward_variants
    L15_2.variants = L16_2
    L16_2 = L15_2.string_type
    if L16_2 == "none" then
      L16_2 = L14_2.reward_tag
      if L16_2 then
        L16_2 = L14_2.reward_tag
        if L16_2 ~= "" then
          L16_2 = L14_2.reward_tag
          L15_2.chest_type = L16_2
        end
      end
    end
    L16_2 = L14_2.progress_target
    if L16_2 == L5_2 then
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L9_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    else
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L8_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
  end
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "progress"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2.width
  L11_2 = A0_2.item_size
  L12_2 = #L9_2
  if 1 < L12_2 then
    L12_2 = 1.5
    if L12_2 then
      goto lbl_117
    end
  end
  L12_2 = 0.5
  ::lbl_117::
  L13_2 = #L9_2
  if 1 < L13_2 then
    L13_2 = -0.2
    if L13_2 then
      goto lbl_124
    end
  end
  L13_2 = 1
  ::lbl_124::
  L14_2 = #L8_2
  L14_2 = L14_2 + L12_2
  L14_2 = L14_2 * L11_2
  L14_2 = L10_2 - L14_2
  L16_2 = A0_2
  L15_2 = A0_2.get_rewards_step
  L17_2 = L14_2
  L18_2 = L8_2
  L19_2 = L13_2
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
  L16_2 = 0
  L17_2 = ipairs
  L18_2 = L8_2
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L16_2 + L15_2
    L23_2 = MyGUI
    L23_2 = L23_2.LayoutManager
    L23_2 = L23_2.getInstancePtr
    L23_2 = L23_2()
    L24_2 = L23_2
    L23_2 = L23_2.loadLayout
    L25_2 = "ui/treasure/reward_empty.layout"
    L26_2 = ""
    L27_2 = L7_2
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L23_2 = L23_2[1]
    L24_2 = MyGUI
    L24_2 = L24_2.IntPoint
    L25_2 = L22_2
    L26_2 = 0
    L24_2 = L24_2(L25_2, L26_2)
    L23_2.position = L24_2
    L25_2 = A0_2
    L24_2 = A0_2.fill_trophy_reward
    L26_2 = L23_2
    L27_2 = L21_2
    L24_2(L25_2, L26_2, L27_2)
    L24_2 = L11_2 / 2
    L24_2 = L22_2 + L24_2
    L21_2.x_coord = L24_2
    L16_2 = L22_2 + L11_2
  end
  L17_2 = L11_2 * L12_2
  L16_2 = L10_2 - L17_2
  L17_2 = ipairs
  L18_2 = L9_2
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L16_2
    L23_2 = MyGUI
    L23_2 = L23_2.LayoutManager
    L23_2 = L23_2.getInstancePtr
    L23_2 = L23_2()
    L24_2 = L23_2
    L23_2 = L23_2.loadLayout
    L25_2 = "ui/treasure/reward_empty.layout"
    L26_2 = ""
    L27_2 = L7_2
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L23_2 = L23_2[1]
    L24_2 = MyGUI
    L24_2 = L24_2.IntPoint
    L25_2 = L22_2
    L26_2 = 0
    L24_2 = L24_2(L25_2, L26_2)
    L23_2.position = L24_2
    L25_2 = A0_2
    L24_2 = A0_2.fill_trophy_reward
    L26_2 = L23_2
    L27_2 = L21_2
    L24_2(L25_2, L26_2, L27_2)
    L24_2 = L11_2 / 2
    L24_2 = L10_2 - L24_2
    L21_2.x_coord = L24_2
    L24_2 = L16_2 + L11_2
    L25_2 = L13_2 * L11_2
    L16_2 = L24_2 + L25_2
  end
  L18_2 = A0_2
  L17_2 = A0_2.fill_progress
  L19_2 = L8_2
  L20_2 = L5_2
  L21_2 = L9_2[1]
  L17_2(L18_2, L19_2, L20_2, L21_2)
end

L10_1.update_trophy_road = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_trophy_road_model
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A2_2.is_donate
  L6_2.is_donate = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.is_trophy_reward_taken
  L9_2 = A2_2.item_id
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.disabled = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_pass_badge_image
  L7_2 = L7_2(L8_2)
  L6_2.badge = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.apply_config_size
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.is_trophy_reward_available
  L9_2 = A2_2.item_id
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = {}
  L8_2.name = "/images/animations/legend_item_back.nxa"
  L8_2.scale = 0.34
  L8_2.need_pulse = L7_2
  L9_2 = L4_1.fill_event_reward
  L10_2 = A1_2
  L11_2 = A2_2
  L12_2 = L6_2
  L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
  if L9_2 then
    L11_2 = A2_2.is_donate
    L11_2 = A2_2.is_donate
    L11_2 = not L11_2 or L11_2 and L11_2
    L8_2.no_bliss = L11_2
    L12_2 = L9_2
    L11_2 = L9_2.findWidget
    L13_2 = "reward_animation"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.object = nil
    L13_2 = A0_2
    L12_2 = A0_2.add_anim
    L14_2 = L9_2
    L15_2 = L8_2
    L16_2 = L9_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L6_1.setup_button_click
    L13_2 = A1_2
    
    function L14_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.trophy_reward_click
      L3_3 = L10_2
      L4_3 = A2_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L10_1.fill_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.width
  L5_2 = L4_2 / A2_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_trophy_road_model
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.get_current_progress
  L11_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.progressRange = A2_2
  if L9_2 == 0 then
    L6_2.progressPosition = 0
  elseif A2_2 <= L9_2 then
    L6_2.progressPosition = A2_2
  else
    L10_2 = nil
    L11_2 = false
    L12_2 = ipairs
    L13_2 = A1_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.progress
      if L9_2 <= L17_2 then
        if L10_2 then
          L17_2 = L10_2.x_coord
          if L17_2 then
            goto lbl_43
          end
        end
        L17_2 = 0
        ::lbl_43::
        if L10_2 then
          L18_2 = L10_2.progress
          if L18_2 then
            goto lbl_49
          end
        end
        L18_2 = 0
        ::lbl_49::
        L19_2 = L16_2.progress
        L19_2 = L19_2 - L18_2
        L20_2 = L16_2.x_coord
        L20_2 = L20_2 - L17_2
        L20_2 = L20_2 / L5_2
        L21_2 = L20_2 / L19_2
        L22_2 = L9_2 - L18_2
        L22_2 = L21_2 * L22_2
        L23_2 = L17_2 / L5_2
        L23_2 = L23_2 + L22_2
        L6_2.progressPosition = L23_2
        L11_2 = true
        break
      else
        L10_2 = L16_2
      end
    end
    if not L11_2 then
      L12_2 = A3_2.progress
      if L9_2 <= L12_2 then
        if L10_2 then
          L12_2 = L10_2.x_coord
          if L12_2 then
            goto lbl_77
          end
        end
        L12_2 = 0
        ::lbl_77::
        if L10_2 then
          L13_2 = L10_2.progress
          if L13_2 then
            goto lbl_83
          end
        end
        L13_2 = 0
        ::lbl_83::
        L14_2 = A3_2.progress
        L14_2 = L14_2 - L13_2
        L15_2 = A3_2.x_coord
        L15_2 = L15_2 - L12_2
        L15_2 = L15_2 / L5_2
        L16_2 = L15_2 / L14_2
        L17_2 = L9_2 - L13_2
        L17_2 = L16_2 * L17_2
        L18_2 = L12_2 / L5_2
        L18_2 = L18_2 + L17_2
        L6_2.progressPosition = L18_2
      end
    end
  end
end

L10_1.fill_progress = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_trophy_road_model
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.is_trophy_reward_available
  L9_2 = A2_2.item_id
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.create_take_reward_command
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L3_2
    L8_2 = L3_2.execute_drop
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = L6_2
      L9_2 = L6_2.get_trophy_reward
      L11_2 = A2_2.item_id
      L12_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = {}
      L11_2 = A0_2._mechanics
      L10_2.mechanics = L11_2
      L11_2 = L9_2.id
      L10_2.k1 = L11_2
      L11_2 = L9_2.is_donate
      L10_2.k2 = L11_2
      L11_2 = L9_2.reward_type
      L12_2 = L2_1.extra_reward_type
      L12_2 = L12_2.none
      if L11_2 == L12_2 then
        L11_2 = L9_2.reward_tag
        if L11_2 ~= "" then
          L11_2 = L3_2.model
          L11_2 = L11_2.user
          L11_2 = L11_2.pvp_arena
          L12_2 = L11_2
          L11_2 = L11_2.get_current_league_level
          L14_2 = L3_2
          L13_2 = L3_2.server_time
          L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2)
          L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
          L13_2 = L9_2.reward_tag
          L10_2.k1 = L13_2
          L10_2.k2 = L12_2
          L14_2 = A0_2
          L13_2 = A0_2.show_chest_open
          L15_2 = A1_2
          L16_2 = L8_2
          L17_2 = L7_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
      end
      else
        L11_2 = L9_2.reward_type
        L12_2 = L2_1.extra_reward_type
        L12_2 = L12_2.legend_soul_stone_rnd
        if L11_2 == L12_2 then
          L11_2 = require
          L12_2 = "window.collection.collection_chest_opening_modal"
          L11_2 = L11_2(L12_2)
          L12_2 = L11_2
          L13_2 = {}
          L14_2 = {}
          L14_2.type = "legend"
          L14_2.scale = 0.3
          L13_2[1] = L14_2
          L14_2 = {}
          L15_2 = L7_2.rewards
          L14_2[1] = L15_2
          L15_2 = L8_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L14_2 = L12_2
          L13_2 = L12_2.show
          L13_2(L14_2)
        else
          L11_2 = L9_2.reward_type
          L12_2 = L2_1.extra_reward_type
          L12_2 = L12_2.rune_rnd
          if L11_2 == L12_2 then
            L11_2 = L7_2.drop_rune_rnd
            if L11_2 then
              L11_2 = L7_2.drop_rune_rnd
              L11_2 = #L11_2
              if 0 < L11_2 then
                L11_2 = require
                L12_2 = "window.rune.random_rune_modal"
                L11_2 = L11_2(L12_2)
                L12_2 = L11_2
                L13_2 = L7_2.drop_rune_rnd
                L14_2 = L8_2
                L12_2 = L12_2(L13_2, L14_2)
                L14_2 = L12_2
                L13_2 = L12_2.show
                L13_2(L14_2)
              end
            end
          else
            L11_2 = L9_2.reward_type
            L12_2 = L2_1.extra_reward_type
            L12_2 = L12_2.pair_chest
            if L11_2 == L12_2 then
              L11_2 = application
              L11_2 = L11_2.stat
              L12_2 = L11_2
              L11_2 = L11_2.send_event
              L13_2 = "gain"
              L14_2 = L0_1.merge
              L15_2 = L10_2
              L16_2 = {}
              L16_2.count = 1
              L16_2.value = 1
              L16_2.type = "pair_chest"
              L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2)
              L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
            else
              L11_2 = L7_2.chests
              if L11_2 then
                L11_2 = L7_2.chests
                L11_2 = L11_2[1]
                if L11_2 then
                  L12_2 = A0_2
                  L11_2 = A0_2.show_chest_open
                  L13_2 = A1_2
                  L14_2 = L8_2
                  L15_2 = L7_2
                  L11_2(L12_2, L13_2, L14_2, L15_2)
              end
              else
                L11_2 = L6_1.drop_rewards_widget
                L12_2 = A1_2
                L13_2 = L8_2
                L11_2(L12_2, L13_2)
              end
            end
          end
        end
      end
      L11_2 = L3_1.stat_rewards
      L12_2 = L7_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L12_2 = A0_2
      L11_2 = A0_2.update_trophy_road
      L11_2(L12_2)
    end
  else
    L7_2 = A2_2.is_donate
    if L7_2 then
      L8_2 = L5_2
      L7_2 = L5_2.has_pass
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      if not L7_2 then
        L7_2 = A0_2.window
        L8_2 = L7_2
        L7_2 = L7_2.show_pass_window
        L9_2 = A1_2
        L7_2(L8_2, L9_2)
    end
    else
      L7_2 = A2_2.progress
      L9_2 = L6_2
      L8_2 = L6_2.get_current_progress
      L10_2 = L4_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L7_2 - L8_2
      L8_2 = nil
      if 0 < L7_2 then
        L9_2 = L0_1.format
        L10_2 = {}
        L11_2 = TRSTR
        L12_2 = A0_2.text_pref
        L13_2 = ".trophy_road_hint"
        L12_2 = L12_2 .. L13_2
        L11_2 = L11_2[L12_2]
        L10_2.count = L7_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L8_2 = L9_2
      end
      L9_2 = L9_1.get_reward_info
      L10_2 = A2_2
      L9_2 = L9_2(L10_2)
      if L8_2 then
        L10_2 = "#0fe7ff"
        L11_2 = L8_2
        L10_2 = L10_2 .. L11_2
        L9_2.status = L10_2
      end
      L10_2 = A0_2.sb_popup
      L11_2 = L10_2
      L10_2 = L10_2.update_info
      L12_2 = L9_2
      L13_2 = {}
      L15_2 = A0_2
      L14_2 = A0_2.get_scores_icon
      L14_2 = L14_2(L15_2)
      L13_2.status_icon = L14_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = A0_2.sb_popup
      L10_2 = L10_2.root
      L11_2 = L10_2
      L10_2 = L10_2.show_on_widget
      L12_2 = A1_2
      L10_2(L11_2, L12_2)
    end
  end
end

L10_1.trophy_reward_click = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A3_2 then
    L4_2 = A3_2.Thread
    L5_2 = L4_2
    L4_2 = L4_2.Clear
    L4_2(L5_2)
    L4_2 = A2_2.need_pulse
    if L4_2 then
      L4_2 = L7_1.pulse_widget
      L5_2 = A3_2
      L6_2 = nil
      L7_2 = 1.1
      L8_2 = 2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
  end
  L4_2 = A2_2.no_bliss
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "reward_animation"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.inheritsPick = true
    L5_2 = Sandbox
    L5_2 = L5_2.ContainerBlend
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2.width
    L8_2 = L4_2.height
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L7_2 * 0.5
    L11_2 = L8_2 * 0.5
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.Translate = L9_2
    L9_2 = L5_1.load_skeleton_animation
    L10_2 = {}
    L11_2 = A2_2.name
    L10_2.skelet = L11_2
    L11_2 = A2_2.scale
    L10_2.scale = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = A1_2.Thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Loop"
    L13_2 = true
    L10_2(L11_2, L12_2, L13_2)
    L4_2.object = L5_2
    L11_2 = L5_2
    L10_2 = L5_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
  end
end

L10_1.add_anim = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L10_1.show_chest_open = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.sb_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.do_no_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = #A2_2
  L5_2 = L5_2 + A3_2
  L5_2 = A1_2 / L5_2
  return L4_2(L5_2)
end

L10_1.get_rewards_step = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.is_mini
  A1_2.is_mini = L2_2
  L2_2 = A0_2.is_small
  A1_2.is_small = L2_2
end

L10_1.apply_config_size = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.get_scores_icon = L11_1
return L10_1
