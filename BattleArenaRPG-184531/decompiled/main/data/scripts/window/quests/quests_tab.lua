local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1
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
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.load_ui"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.context"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.iap"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.commands"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.quests.quests_daily_events_rewards_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "alerts.mechanics_closed"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.actions.special_actions"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.social"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.anim.chest"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.vip.vip_chest_opening_modal"
L21_1 = L21_1(L22_1)
L22_1 = L0_1.class
L22_1 = L22_1()
L22_1.widgetType = 1
L22_1.size = 58

function L23_1(A0_2, A1_2)
  A0_2._tab = A1_2
end

L22_1._init = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/quests_daily_events/event_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L8_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3._on_button_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
  return L3_2
end

L22_1.createWidget = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "quest."
  L5_2 = A0_2.name_id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = TRSTR
  L5_2 = "quest."
  L6_2 = A0_2.name_id
  L7_2 = ".descr"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.format_description_data
  if not L5_2 then
    L5_2 = {}
  end
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_icon
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L2_2 = L2_2(L3_2)
  L3_2 = L12_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_state
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_progress
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.quest_state
  L7_2 = L7_2.complete
  L7_2 = L4_2 == L7_2
  L6_2.selected = L7_2
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.complete
  if L4_2 == L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "status"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "completed_amount"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "notification"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "button"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L6_2.enabled = true
    L8_2 = L6_2
    L7_2 = L6_2.changeWidgetSkin
    L9_2 = "nx_common_gold_button"
    L7_2(L8_2, L9_2)
    L7_2 = TRSTR
    L7_2 = L7_2.GET
    L6_2.caption = L7_2
  else
    L6_2 = L2_1.quest_state
    L6_2 = L6_2.active
    if L4_2 == L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "status"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "completed_amount"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A0_2.progress_target
      L7_2 = 1 < L7_2
      L6_2.visible = L7_2
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "completed_amount"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = tostring
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L8_2 = "/"
      L9_2 = tostring
      L10_2 = A0_2.progress_target
      L9_2 = L9_2(L10_2)
      L7_2 = L7_2 .. L8_2 .. L9_2
      L6_2.caption = L7_2
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "notification"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "button"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A0_2.goto_data
      if L7_2 then
        L7_2 = A0_2.goto_data
        L7_2 = L7_2.button
        if L7_2 then
          goto lbl_123
        end
      end
      L6_2.visible = false
      goto lbl_217
      ::lbl_123::
      L6_2.visible = true
      L8_2 = L6_2
      L7_2 = L6_2.changeWidgetSkin
      L9_2 = "nx_common_blue_button"
      L7_2(L8_2, L9_2)
      L7_2 = TRSTR
      L8_2 = A0_2.goto_data
      L8_2 = L8_2.button
      L7_2 = L7_2[L8_2]
      L6_2.caption = L7_2
    else
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.inactive
      if L4_2 == L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "button"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = false
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "status"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = true
        L6_2 = A0_2.def
        L6_2 = L6_2.show_locked
        if L6_2 then
          L6_2 = A0_2.get_available_level
          L7_2 = A0_2
          L6_2 = L6_2(L7_2)
          L8_2 = A1_2
          L7_2 = A1_2.findWidget
          L9_2 = "status"
          L7_2 = L7_2(L8_2, L9_2)
          L8_2 = L0_1.format
          L9_2 = {}
          L10_2 = TRSTR
          L10_2 = L10_2["quests_daily.available_on_level"]
          L9_2.level = L6_2
          L9_2[1] = L10_2
          L8_2 = L8_2(L9_2)
          L7_2.caption = L8_2
        else
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "status"
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = TRSTR
          L7_2 = L7_2.excepted
          L6_2.caption = L7_2
        end
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "completed_amount"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = false
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "notification"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = false
        L7_2 = A0_2
        L6_2 = A0_2.update_icon
        L8_2 = A1_2
        L9_2 = true
        L6_2(L7_2, L8_2, L9_2)
      else
        L6_2 = L2_1.quest_state
        L6_2 = L6_2.taken
        if L4_2 == L6_2 then
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "button"
          L6_2 = L6_2(L7_2, L8_2)
          L6_2.visible = false
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "status"
          L6_2 = L6_2(L7_2, L8_2)
          L6_2.visible = true
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "status"
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = TRSTR
          L7_2 = L7_2["quest.taken"]
          L6_2.caption = L7_2
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "completed_amount"
          L6_2 = L6_2(L7_2, L8_2)
          L6_2.visible = false
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "notification"
          L6_2 = L6_2(L7_2, L8_2)
          L6_2.visible = false
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "reward_lable"
          L6_2 = L6_2(L7_2, L8_2)
          L6_2.visible = false
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "bg"
          L6_2 = L6_2(L7_2, L8_2)
          L6_2.colour = "#969696"
        end
      end
    end
  end
  ::lbl_217::
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "award_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = L2_1.quest_state
  L7_2 = L7_2.taken
  if L4_2 ~= L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "reward_lable"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "bg"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.colour = "#ffffff"
    L8_2 = L2_2
    L7_2 = L2_2.get_rewards
    L9_2 = L12_1.instance
    L10_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L6_1.fill_loot
    L9_2 = L6_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L22_1.updateWidget = L23_1
L23_1 = L0_1.class
L23_1 = L23_1()
L23_1.widgetType = 2
L23_1.size = 10

function L24_1(A0_2)
  local L1_2
end

L23_1._init = L24_1

function L24_1(A0_2)
  local L1_2
end

L23_1.createWidget = L24_1

function L24_1(A0_2)
  local L1_2
end

L23_1.updateWidget = L24_1
L24_1 = L0_1.class
L24_1 = L24_1()

function L25_1(A0_2)
  local L1_2
  L1_2 = L2_1.quest_state
  L1_2 = L1_2.complete
  if A0_2 == L1_2 then
    L1_2 = -100
    return L1_2
  else
    L1_2 = L2_1.quest_state
    L1_2 = L1_2.active
    if A0_2 == L1_2 then
      L1_2 = -50
      return L1_2
    else
      L1_2 = L2_1.quest_state
      L1_2 = L1_2.taken
      if A0_2 == L1_2 then
        L1_2 = 100
        return L1_2
      end
    end
  end
  return A0_2
end

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  L3_2 = A1_2.state
  if L2_2 ~= L3_2 then
    L2_2 = L25_1
    L3_2 = A0_2.state
    L2_2 = L2_2(L3_2)
    L3_2 = L25_1
    L4_2 = A1_2.state
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 < L3_2
    return L2_2
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.group
  if not L2_2 then
    L2_2 = 10
  end
  L3_2 = A1_2.def
  L3_2 = L3_2.group
  if not L3_2 then
    L3_2 = 10
  end
  if L2_2 ~= L3_2 then
    L4_2 = L2_2 < L3_2
    return L4_2
  end
  L4_2 = A0_2.id
  L5_2 = A1_2.id
  L4_2 = L4_2 < L5_2
  return L4_2
end

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L2_1.quest_state
  L2_2 = L2_2.complete
  if L1_2 == L2_2 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = A0_2.state
    L2_2 = L2_1.quest_state
    L2_2 = L2_2.inactive
    if L1_2 == L2_2 then
      L1_2 = 99
      return L1_2
    else
      L1_2 = A0_2.state
      L2_2 = L2_1.quest_state
      L2_2 = L2_2.taken
      if L1_2 == L2_2 then
        L1_2 = 100
        return L1_2
      end
    end
  end
  L1_2 = A0_2.def
  L1_2 = L1_2.group
  if not L1_2 then
    L1_2 = 10
  end
  return L1_2
end

L28_1 = {}
L28_1.button = "Go"

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = nil
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_data
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.progress_data
    L2_2 = L2_2[1]
    if L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.progress_data
      L2_2 = L2_2[1]
      L3_2 = L12_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.stages
      L4_2 = L3_2[L2_2]
      L6_2 = L4_2
      L5_2 = L4_2.is_available
      L5_2, L6_2 = L5_2(L6_2)
      if L5_2 then
        L8_2 = L4_2
        L7_2 = L4_2.is_unlocked
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = {}
          L7_2.stage_id = L2_2
          L1_2 = L7_2
        else
          L7_2 = L4_2.def
          L8_2 = L7_2.required_stage
          L9_2 = L3_2[L8_2]
          while true do
            L11_2 = L9_2
            L10_2 = L9_2.is_unlocked
            L10_2 = L10_2(L11_2)
            if L10_2 then
              break
            end
            L10_2 = L9_2.def
            L8_2 = L10_2.required_stage
            L9_2 = L3_2[L8_2]
          end
          L10_2 = L3_1.show
          L11_2 = {}
          L12_2 = TRSTR
          L12_2 = L12_2["quest.campaign.need_compete_previous"]
          L11_2.text = L12_2
          L12_2 = {}
          L13_2 = TRSTR
          L13_2 = L13_2.Go
          L12_2.text = L13_2
          
          function L13_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = L5_1
            L1_3 = L0_3
            L0_3 = L0_3.present
            L2_3 = "CampaignScene"
            L3_3 = {}
            L4_3 = L8_2
            L3_3.stage_id = L4_3
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L12_2.on = L13_2
          L11_2.ok = L12_2
          L12_2 = {}
          L12_2.red = true
          L11_2.cancel = L12_2
          L10_2(L11_2)
          return
        end
      else
        L7_2 = L3_1.show
        L8_2 = {}
        L9_2 = L0_1.format
        L10_2 = {}
        L11_2 = TRSTR
        L11_2 = L11_2["stageselect.available_on_level"]
        L10_2.level = L6_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L8_2.text = L9_2
        L7_2(L8_2)
        return
      end
    end
  end
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.present
  L4_2 = "CampaignScene"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.open = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = "social."
  L3_2 = A0_2
  L4_2 = ".button"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.button = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = assert
    L3_3 = L19_1.get_social
    L3_3 = L3_3()
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2
    L3_3 = L2_3[L3_3]
    if L3_3 then
      L3_3 = A0_2
      L3_3 = L2_3[L3_3]
      L3_3()
    end
  end
  
  L1_2.open = L2_2
  return L1_2
end

L30_1 = {}
L30_1.button = "Go"

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = nil
  L2_2 = pairs
  L3_2 = L1_1.building_types
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.unlock
    if L7_2 then
      L7_2 = pairs
      L8_2 = L6_2.unlock
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = A0_2.def
        L12_2 = L12_2.unlock
        if L12_2 == L11_2 then
          L1_2 = L6_2
        end
      end
    end
  end
  if L1_2 then
    L2_2 = L1_2.on_click
    if L2_2 then
      L2_2 = load
      L3_2 = L1_2.on_click
      L2_2 = L2_2(L3_2)
      L2_2()
    end
  end
end

L30_1.open = L31_1
L31_1 = {}
L31_1.button = "social.invite_friends"

function L32_1(A0_2)
  local L1_2
  L1_2 = L19_1.show_invite_friends_ui
  L1_2()
end

L31_1.open = L32_1
L32_1 = {}
L32_1.window = "guild.guild_modal"
L32_1.button = "Go"
L32_1.func = "show_window"
L33_1 = {}
L33_1.button = "Go"
L33_1.name = "guild"

function L34_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = L12_1.instance
  L2_2 = L0_2
  L1_2 = L0_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L0_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "guild_battle_pass"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L0_2.guild
  L4_2 = L2_2.active
  if L4_2 and L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L18_1.guild_battle_pass
      L6_2 = L4_2
      L5_2 = L4_2.on_click
      L5_2(L6_2)
  end
  else
    L4_2 = require
    L5_2 = "window.guild.guild_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2.show_window
    L6_2 = "camp"
    L5_2(L6_2)
  end
end

L33_1.open = L34_1
L34_1 = {}
L35_1 = {}
L35_1.scene = "ArenaScene"
L35_1.button = "Go"
L34_1.event_pvp_arena_battle_end = L35_1
L35_1 = {}
L35_1.window = "heroes_info.heroes_info_modal"
L35_1.button = "Go"
L34_1.event_improve_skill = L35_1
L35_1 = {}
L35_1.scene = "SpaceportScene"
L35_1.button = "Go"
L34_1.event_spaceport_stage_complete = L35_1
L34_1.event_stage_win = L28_1
L34_1.event_stage_complete = L28_1
L34_1.complete_stage = L28_1
L35_1 = {}
L35_1.window = "enchantment.choose_hero_modal"
L35_1.button = "Go"
L34_1.event_enchant_equipment = L35_1
L35_1 = {}
L35_1.window = "guild.guild_modal"
L35_1.button = "Go"
L35_1.parameter = "camp"
L35_1.func = "show_window"
L34_1.event_donate_hero = L35_1
L35_1 = {}
L35_1.window = "chest.chests_modal"
L35_1.button = "Go"
L34_1.event_arsenal_chest_open = L35_1
L35_1 = {}
L35_1.scene = "ArenaScene"
L35_1.button = "Go"
L34_1.event_pvp_arena_chest_open = L35_1
L35_1 = {}
L35_1.scene = "PortalMapSceneTrial"
L35_1.button = "Go"
L34_1.event_island_items_stage_win = L35_1
L35_1 = {}
L35_1.scene = "PortalMapSceneTime"
L35_1.button = "Go"
L34_1.event_island_resources_stage_win = L35_1
L35_1 = {}
L35_1.scene = "PortalMapSceneTime"
L35_1.button = "Go"
L34_1.event_island_guardian_stage_win = L35_1
L35_1 = {}
L35_1.scene = "CampaignScene"
L35_1.button = "Go"
L34_1.event_hard_stage_win = L35_1
L35_1 = {}
L35_1.scene = "CampaignScene"
L35_1.button = "Go"
L34_1.event_expert_stage_win = L35_1
L35_1 = {}
L35_1.scene = "IslandsScene"
L35_1.button = "Go"
L34_1.event_start_mine = L35_1
L35_1 = {}
L35_1.scene = "IslandsScene"
L35_1.button = "Go"
L34_1.event_islands_battle = L35_1
L35_1 = {}
L35_1.window = "dungeon.dungeon_building_controller"
L35_1.button = "Go"
L35_1.func = "on_dungeon_enter"
L34_1.event_dungeon_battle = L35_1
L34_1.event_exercise_complete = L30_1
L35_1 = L29_1
L36_1 = "community_join"
L35_1 = L35_1(L36_1)
L34_1.event_social_vk_community_join = L35_1
L35_1 = L29_1
L36_1 = "panel_add"
L35_1 = L35_1(L36_1)
L34_1.event_social_vk_panel_add = L35_1
L34_1.social_friends_vk = L31_1
L34_1.ask_item = L32_1
L34_1.event_take_guild_battle_pass_quest = L33_1

function L35_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L24_1._init = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = L12_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L4_2 = ipairs
  L5_2 = A0_2.triggers
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.quest_trigger_type
    L10_2 = L10_2.daily_time_after
    if L9_2 == L10_2 then
      L9_2 = L10_1.timeofday_tostring
      L10_2 = L8_2.value
      L11_2 = application
      L11_2 = L11_2.app
      L11_2 = L11_2.UTCOffset
      L10_2 = L10_2 + L11_2
      L10_2 = L10_2 - L3_2
      L9_2 = L9_2(L10_2)
      L1_2.time_after = L9_2
    else
      L9_2 = L8_2.type
      L10_2 = L2_1.quest_trigger_type
      L10_2 = L10_2.daily_time_before
      if L9_2 == L10_2 then
        L9_2 = L10_1.timeofday_tostring
        L10_2 = L8_2.value
        L11_2 = application
        L11_2 = L11_2.app
        L11_2 = L11_2.UTCOffset
        L10_2 = L10_2 + L11_2
        L10_2 = L10_2 - L3_2
        L9_2 = L9_2(L10_2)
        L1_2.time_before = L9_2
      end
    end
  end
  L4_2 = L2_2.model
  L4_2 = L4_2.quests_daily
  L5_2 = A0_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_rewards
  L7_2 = L2_2
  L9_2 = L2_2
  L8_2 = L2_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = L4_2
  L6_2 = L4_2.have_modificator
  L8_2 = L2_2
  L10_2 = L2_2
  L9_2 = L2_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  if L6_2 then
    L6_2 = "#67ef54"
    if L6_2 then
      goto lbl_62
    end
  end
  L6_2 = ""
  ::lbl_62::
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2._tostring
    L13_2 = L11_2.type
    L12_2 = L12_2[L13_2]
    L13_2 = L6_2
    L14_2 = L11_2.amount
    L15_2 = "#ffffff"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L1_2[L12_2] = L13_2
  end
  L7_2 = A0_2.progress_target
  L1_2.progress_target = L7_2
  return L1_2
end

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = pairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.widgetType
    if L8_2 == 1 then
      L9_2 = L7_2
      L8_2 = L7_2.get_info
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2.state
      if A1_2 then
        L9_2 = L7_2.id
        if A1_2 ~= L9_2 then
          goto lbl_30
        end
      end
      L9_2 = L2_1.quest_state
      L9_2 = L9_2.complete
      if L8_2 == L9_2 then
        L10_2 = L2_2
        L9_2 = L2_2.getWidgetByIndex
        L11_2 = L6_2 - 1
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L7_2.id
        return L9_2, L10_2
      end
    end
    ::lbl_30::
  end
  L3_2 = nil
  return L3_2
end

L24_1.get_ready_quest_layout = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    if L7_2 == A1_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L24_1.get_quest_by_id = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.list = L1_2
  L1_2.delegate = A0_2
  L2_2 = A0_2.scroll
  if L2_2 then
    L2_2 = A0_2.scroll
    L1_2.scroll = L2_2
  else
    L1_2.scroll = 0
  end
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.items
  L3_2 = #L3_2
  if L3_2 == 0 then
    L1_2.visible = false
    L3_2 = TRSTR
    L4_2 = A0_2.type
    L5_2 = ".empty"
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    L2_2.caption = L3_2
    L2_2.visible = true
  else
    L1_2.visible = true
    L2_2.visible = false
  end
end

L24_1.activate = L36_1

function L36_1(A0_2)
  local L1_2
  L1_2 = A0_2.list
  L1_2 = L1_2.scroll
  A0_2.scroll = L1_2
end

L24_1.deactivate = L36_1

function L36_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L24_1.on_show_modal = L36_1

function L36_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._lock_update
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_data
    L1_2(L2_2)
    L1_2 = A0_2.list
    L2_2 = L1_2
    L1_2 = L1_2.redrawAllItems
    L1_2(L2_2)
  end
end

L24_1.update_content = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.list
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_current_tab
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.items
  if L4_2 then
    L4_2 = L3_2.items
    L5_2 = L2_2 + 1
    L4_2 = L4_2[L5_2]
  end
  if L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.on_button_click
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L24_1._on_button_click = L36_1

function L36_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.get_info
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.state
  L4_2 = L2_1.quest_state
  L4_2 = L4_2.complete
  if L3_2 == L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_award
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = L2_1.quest_state
    L4_2 = L4_2.active
    if L3_2 == L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.go_to
      L6_2 = A1_2
      L8_2 = A2_2
      L7_2 = A2_2.findWidget
      L9_2 = "button"
      L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
end

L24_1.on_button_click = L36_1

function L36_1(A0_2, A1_2)
end

L24_1.get_callback = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L1_1.donate
  L2_2 = L2_2.by_id
  L3_2 = A0_2.triggers
  L3_2 = L3_2[1]
  L3_2 = L3_2.value
  L2_2 = L2_2[L3_2]
  L3_2 = "gems"
  L4_2 = L12_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  L5_2 = nil
  L6_2 = nil
  L7_2 = L2_2.energy
  if L7_2 then
    L7_2 = L2_2.energy
    if 0 < L7_2 then
      L3_2 = "energy"
      L7_2 = L12_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.user
      L8_2 = L7_2
      L7_2 = L7_2.get_energy
      L9_2 = L12_1.instance
      L10_2 = L9_2
      L9_2 = L9_2.server_time
      L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L4_2 = L7_2
  end
  else
    L7_2 = L2_2.quantums
    if L7_2 then
      L7_2 = L2_2.quantums
      if 0 < L7_2 then
        L3_2 = "items"
        L5_2 = "soul_stone"
        L7_2 = A1_2[1]
        L6_2 = L7_2.id
        L7_2 = L12_1.instance
        L7_2 = L7_2.model
        L7_2 = L7_2.inventory
        L8_2 = L7_2
        L7_2 = L7_2.get_items_count
        L9_2 = A1_2[1]
        L9_2 = L9_2.id
        L7_2 = L7_2(L8_2, L9_2)
        L4_2 = L7_2
      end
    end
  end
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.send_event
  L9_2 = "gain"
  L10_2 = {}
  L10_2.mechanics = "instant_purchase_by_real"
  L10_2.type = L3_2
  L10_2.sub_type = L5_2
  L10_2.item = L6_2
  L11_2 = A1_2[1]
  L11_2 = L11_2.amount
  L10_2.count = L11_2
  L10_2.value = L4_2
  L11_2 = L14_1
  L12_2 = L11_2
  L11_2 = L11_2.get_product_id
  L13_2 = L2_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.k1 = L11_2
  L11_2 = L2_1.donate_type
  L11_2 = L11_2._tostring
  L12_2 = L2_2.type
  L11_2 = L11_2[L12_2]
  L10_2.k2 = L11_2
  L11_2 = L12_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.get_vip_level
  L11_2 = L11_2(L12_2)
  L10_2.k3 = L11_2
  L7_2(L8_2, L9_2, L10_2)
end

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.get_cmd_type
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.type
  A0_2._lock_update = true
  L5_2 = L15_1.take_quest
  L6_2 = {}
  L6_2.type = L3_2
  L7_2 = A1_2.id
  L6_2.quest_id = L7_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L12_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.actions
    L6_2 = L6_2.vip_tree
    L6_2 = L6_2.points
    L7_2 = L12_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.execute_drop
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.send_event
      L10_2 = L4_2
      L11_2 = "_complete"
      L10_2 = L10_2 .. L11_2
      L11_2 = {}
      L12_2 = L4_2
      L13_2 = A1_2.id
      L11_2.k1 = L13_2
      L13_2 = A1_2.group
      if not L13_2 then
        L13_2 = nil
      end
      L11_2.k2 = L13_2
      L11_2[1] = L12_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A1_2.def
      if L8_2 then
        L8_2 = A1_2.def
        L8_2 = L8_2.triggers
        L8_2 = L8_2[1]
        L8_2 = L8_2.type
        L9_2 = L2_1.quest_trigger_type
        L9_2 = L9_2.payment_active
        if L8_2 == L9_2 then
          L8_2 = L36_1
          L9_2 = A1_2.def
          L10_2 = L5_2.rewards
          L8_2(L9_2, L10_2)
      end
      else
        L8_2 = L13_1.stat_rewards
        L9_2 = L5_2.rewards
        L10_2 = {}
        L11_2 = L4_2
        L12_2 = A1_2.id
        L10_2.k1 = L12_2
        L12_2 = A1_2.group
        if not L12_2 then
          L12_2 = nil
        end
        L10_2.k2 = L12_2
        L10_2[1] = L11_2
        L11_2 = {}
        L11_2.mechanics = "quest"
        L11_2.before_value = L6_2
        L8_2(L9_2, L10_2, L11_2)
      end
      L9_2 = A0_2
      L8_2 = A0_2.drop_rewards
      L10_2 = A2_2
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = A0_2
      L8_2 = A0_2.get_callback
      L10_2 = A1_2.id
      L8_2(L9_2, L10_2)
      L8_2 = ui_event_sound
      L9_2 = "tap_gui"
      L8_2(L9_2)
    end
  end
  A0_2._lock_update = false
  L7_2 = A0_2
  L6_2 = A0_2.update_content
  L6_2(L7_2)
end

L24_1.get_award = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.drop_rewards
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "award_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L24_1.drop_rewards = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.goto_data
  if L3_2 then
    L4_2 = L3_2.name
    if L4_2 then
      L4_2 = L3_2.name
      L5_2 = L12_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L6_2 = L5_2
      L5_2 = L5_2.check_area_unlock
      L7_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L8_2 = L17_1
        L9_2 = L4_2
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        L10_2 = L8_2
        L9_2 = L8_2.show
        L9_2(L10_2)
        return
      end
    end
    L4_2 = L3_2.window
    if L4_2 then
      L4_2 = L3_2.func
      if L4_2 then
        L4_2 = require
        L5_2 = "window."
        L6_2 = L3_2.window
        L5_2 = L5_2 .. L6_2
        L4_2 = L4_2(L5_2)
        L5_2 = L3_2.func
        L4_2 = L4_2[L5_2]
        L5_2 = L3_2.parameter
        L4_2(L5_2)
      else
        L4_2 = require
        L5_2 = "window."
        L6_2 = L3_2.window
        L5_2 = L5_2 .. L6_2
        L4_2 = L4_2(L5_2)
        L5_2 = L3_2.parameter
        L4_2 = L4_2(L5_2)
        L6_2 = L4_2
        L5_2 = L4_2.show
        L5_2(L6_2)
      end
    else
      L4_2 = L3_2.scene
      if L4_2 then
        L4_2 = L5_1
        L5_2 = L4_2
        L4_2 = L4_2.present
        L6_2 = L3_2.scene
        L4_2(L5_2, L6_2)
      else
        L4_2 = L3_2.open
        if L4_2 then
          L4_2 = L3_2.open
          L5_2 = A1_2
          L6_2 = A2_2
          L4_2(L5_2, L6_2)
        end
      end
    end
  end
end

L24_1.go_to = L37_1

function L37_1(A0_2, A1_2)
end

L24_1.setup_ui = L37_1

function L37_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L24_1.get_quests = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_quests
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  L3_2 = pairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.element_class
    L9_2 = A0_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L2_2 then
      L9_2 = L8_2.group
      if L9_2 ~= L2_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A0_2.items
        L11_2 = L23_1
        L11_2 = L11_2()
        L9_2(L10_2, L11_2)
      end
    end
    L2_2 = L8_2.group
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L24_1.fill_data = L37_1
L37_1 = L0_1.class
L38_1 = L24_1
L37_1 = L37_1(L38_1)

function L38_1()
  local L0_2, L1_2, L2_2
  L0_2 = L12_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.quests_daily
  L1_2 = L0_2
  L0_2 = L0_2.has_complete
  L2_2 = nil
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L0_2 = L37_1
    L1_2 = L0_2
    L0_2 = L0_2.has_ready_chest
    L0_2 = L0_2(L1_2)
  end
  return L0_2
end

L37_1.get_notification = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L37_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.type = "daily_events"
end

L37_1._init = L38_1

function L38_1(A0_2, A1_2)
  local L2_2
  if A1_2 <= 3 then
    L2_2 = L9_1.check_notifications_enabled
    L2_2()
  end
end

L37_1.get_callback = L38_1
L38_1 = L0_1.class
L39_1 = L22_1
L38_1 = L38_1(L39_1)
L38_1.widgetType = 1

function L39_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L22_1._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.id
  A0_2.id = L3_2
  L3_2 = "daily."
  L4_2 = A2_2.id
  L3_2 = L3_2 .. L4_2
  A0_2.name_id = L3_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.progress_target
  A0_2.progress_target = L3_2
  L3_2 = L35_1
  L4_2 = A0_2.def
  L3_2 = L3_2(L4_2)
  A0_2.format_description_data = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.progress_type
  L3_2 = L34_1[L3_2]
  A0_2.goto_data = L3_2
  L3_2 = L27_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A0_2.group = L3_2
end

L38_1._init = L39_1

function L39_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_daily
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L38_1.get_info = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = 0
  L3_2 = A0_2.def
  L3_2 = L3_2.unlock
  if L3_2 then
    L3_2 = A0_2.def
    L3_2 = L3_2.unlock
    if L3_2 ~= "" then
      L3_2 = L12_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.check_area_unlock
      L5_2 = A0_2.def
      L5_2 = L5_2.unlock
      L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
      L1_2 = L5_2 or L1_2
      if not L5_2 then
        L1_2 = 0
      end
    end
  end
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.triggers
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L2_1.quest_trigger_type
    L9_2 = L9_2.team_level
    if L8_2 == L9_2 then
      L2_2 = L7_2.value
    end
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L38_1.get_available_level = L39_1

function L39_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L27_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L27_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L2_2 == L3_2 then
    L4_2 = A0_2.state
    L5_2 = L2_1.quest_state
    L5_2 = L5_2.inactive
    if L4_2 == L5_2 then
      L4_2 = L38_1.get_available_level
      L5_2 = A0_2
      L4_2 = L4_2(L5_2)
      L5_2 = L38_1.get_available_level
      L6_2 = A1_2
      L5_2 = L5_2(L6_2)
      L4_2 = L4_2 < L5_2
      return L4_2
    end
    L4_2 = A0_2.id
    L5_2 = A1_2.id
    L4_2 = L4_2 < L5_2
    return L4_2
  end
  L4_2 = L2_2 < L3_2
  return L4_2
end

function L40_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.visible = true
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "add_icon"
  L4_2 = L4_2(L5_2, L6_2)
  if A1_2 then
    L5_2 = L7_1.split
    L6_2 = ","
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetImage
    L8_2 = "gamedata/art/"
    L9_2 = L5_2[1]
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.image = L6_2
    L6_2 = L5_2[2]
    if L6_2 then
      L6_2 = "gamedata/art/"
      L7_2 = L5_2[2]
      L6_2 = L6_2 .. L7_2
      L4_2.texture = L6_2
    else
      L4_2.texture = ""
    end
    if A2_2 then
      L6_2 = shaders
      L6_2 = L6_2.grayscaled
      L3_2.shader = L6_2
      L3_2.colour = "#969696"
    else
      L3_2.shader = nil
      L3_2.colour = "#ffffff"
    end
  else
    L3_2.image = nil
    L4_2.texture = ""
  end
end

function L41_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "quest_image"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "daily_event_image"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L40_1
  L5_2 = L3_2
  L6_2 = A0_2.def
  L6_2 = L6_2.icon
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L38_1.update_icon = L41_1
L37_1.element_class = L38_1

function L41_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_daily
  L2_2 = L1_2
  L1_2 = L1_2.get_visible_quests
  L3_2 = L12_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L4_2 = L39_1
  L2_2(L3_2, L4_2)
  return L1_2
end

L37_1.get_quests = L41_1

function L41_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_quests
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.ifind
    L8_2 = A0_2.items
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.id
      L2_3 = L6_2.id
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.items
      L11_2 = L38_1
      L12_2 = A0_2
      L13_2 = L6_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
end

L37_1.update_data = L41_1

function L41_1(A0_2)
  local L1_2
  L1_2 = "daily"
  return L1_2
end

L37_1.get_cmd_type = L41_1

function L41_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "chest_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = 104
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 439
  L6_2 = 204
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.size = L4_2
  L2_2.visible = true
  L3_2.visible = false
  L5_2 = A0_2
  L4_2 = A0_2.setup_chests_block
  L4_2(L5_2)
  L4_2 = L11_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.window
  L9_2 = L9_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.popup = L4_2
end

L37_1.on_show = L41_1

function L41_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.popup = nil
  end
end

L37_1.on_close = L41_1

function L41_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = L12_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L12_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.chests_daily
  L4_2 = L3_2
  L3_2 = L3_2.fixed_today
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L12_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.chests_daily
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2.window
  L6_2 = L6_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress_lbl"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["daily_chests.progress"]
  L10_2 = L4_2.curr_progress
  L8_2.curr = L10_2
  L10_2 = L4_2.max_quests
  L8_2.max = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L7_2 = A0_2.window
  L7_2 = L7_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "taken_1"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.chests
  if not (L9_2 and L8_2 and L3_2) or A1_2 then
    L9_2 = 380
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L4_2.max_quests
    L11_2 = L9_2 / L11_2
    L10_2 = L10_2(L11_2)
    L11_2 = L4_2.max_quests
    L9_2 = L10_2 * L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L9_2
    L13_2 = 14
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.size = L11_2
    L12_2 = L7_2
    L11_2 = L7_2.destroyAllChilds
    L11_2(L12_2)
    L11_2 = 1
    L12_2 = L4_2.max_quests
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = L7_2
      L15_2 = L7_2.createWidget
      L17_2 = "Widget"
      L18_2 = "nx_common_progress_tile"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L14_2 - 1
      L20_2 = L10_2 * L20_2
      L21_2 = 0
      L22_2 = L10_2 + 1
      L23_2 = 14
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2()
      L21_2 = "taken_"
      L22_2 = L14_2
      L21_2 = L21_2 .. L22_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L15_2.enabled = false
    end
    L11_2 = A0_2.window
    L11_2 = L11_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "chests_container"
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.destroyAllChilds
    L12_2(L13_2)
    L12_2 = {}
    A0_2.chests = L12_2
    L12_2 = #L5_2
    L13_2 = ipairs
    L14_2 = L5_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/quests_daily_events/daily_chest.layout"
      L21_2 = ""
      L22_2 = L11_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = L18_2[1]
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = math
      L20_2 = L20_2.floor
      L21_2 = L17_2.progress_target
      L21_2 = L9_2 * L21_2
      L22_2 = L4_2.max_quests
      L21_2 = L21_2 / L22_2
      L20_2 = L20_2(L21_2)
      L20_2 = L20_2 - 30
      L21_2 = 0
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.position = L19_2
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "chest"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L20_1
      L20_2 = L20_2()
      L21_2 = 0.2
      if L16_2 == L12_2 then
        L21_2 = 0.25
      end
      L23_2 = L20_2
      L22_2 = L20_2.load
      L24_2 = {}
      L25_2 = assert
      L26_2 = L17_2.def
      L26_2 = L26_2.chest_type_name
      L25_2 = L25_2(L26_2)
      L24_2.type = L25_2
      L24_2.widget = L19_2
      L24_2.shadow = true
      L25_2 = {}
      L26_2 = L19_2.width
      L26_2 = L26_2 / 2
      L27_2 = L19_2.height
      L28_2 = 2 / L21_2
      L27_2 = L27_2 - L28_2
      L25_2[1] = L26_2
      L25_2[2] = L27_2
      L24_2.pos = L25_2
      L24_2.scale = L21_2
      L22_2(L23_2, L24_2)
      L22_2 = A0_2.chests
      L23_2 = {}
      L23_2.layout = L18_2
      L23_2.anim = L20_2
      L22_2[L16_2] = L23_2
    end
  end
  L9_2 = 1
  L10_2 = L4_2.curr_progress
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L7_2
    L13_2 = L7_2.findWidget
    L15_2 = "taken_"
    L16_2 = L12_2
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.enabled = true
  end
  L9_2 = A0_2.window
  L9_2 = L9_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "chest_notification"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = nil
  L11_2 = ipairs
  L12_2 = A0_2.chests
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L5_2[L14_2]
    L17_2 = L15_2.layout
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "chest_progress_lbl"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L15_2.layout
    L19_2 = L18_2
    L18_2 = L18_2.findWidget
    L20_2 = "tick"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = L16_2.state
    L20_2 = L2_1.chest_daily_state
    L20_2 = L20_2.taken
    if L19_2 == L20_2 then
      L19_2 = TRSTR
      L19_2 = L19_2["daily_chests.got"]
      L17_2.caption = L19_2
      L19_2 = L15_2.anim
      L20_2 = L19_2
      L19_2 = L19_2.play
      L21_2 = "disable"
      L19_2(L20_2, L21_2)
      L18_2.visible = true
    else
      L19_2 = L16_2.state
      L20_2 = L2_1.chest_daily_state
      L20_2 = L20_2.ready
      if L19_2 == L20_2 then
        L19_2 = TRSTR
        L19_2 = L19_2["daily_chests.ready"]
        L17_2.caption = L19_2
        L19_2 = L15_2.anim
        L20_2 = L19_2
        L19_2 = L19_2.play
        L21_2 = "jamp"
        L22_2 = true
        L19_2(L20_2, L21_2, L22_2)
        L10_2 = L15_2.anim
        L18_2.visible = false
      else
        L19_2 = L16_2.state
        L20_2 = L2_1.chest_daily_state
        L20_2 = L20_2.active
        if L19_2 == L20_2 then
          L19_2 = L0_1.format
          L20_2 = {}
          L21_2 = TRSTR
          L21_2 = L21_2["daily_chests.target"]
          L22_2 = L16_2.progress_target
          L20_2.target = L22_2
          L20_2[1] = L21_2
          L19_2 = L19_2(L20_2)
          L17_2.caption = L19_2
          L19_2 = L15_2.anim
          L20_2 = L19_2
          L19_2 = L19_2.play
          L21_2 = "static"
          L19_2(L20_2, L21_2)
          L18_2.visible = false
        end
      end
    end
  end
  L11_2 = L10_2 ~= nil
  L9_2.visible = L11_2
  if L10_2 ~= nil then
    L11_2 = "0.95"
    if L11_2 then
      goto lbl_255
    end
  end
  L11_2 = "-1"
  ::lbl_255::
  L12_2 = A0_2.window
  L12_2 = L12_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "chest_block_btn"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.setProperty
  L14_2 = "PressedScale"
  L15_2 = L11_2
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = A0_2.window
  L12_2 = L12_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "chest_block_btn"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.eventMouseButtonPressed
  
  function L14_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L10_2
    if not L1_3 then
      L1_3 = A0_2.popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["daily_chests.header"]
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.window
  L12_2 = L12_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "chest_block_btn"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.eventMouseButtonClick
  
  function L14_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.take_chest
    L2_3 = L10_2
    L0_3(L1_3, L2_3)
  end
  
  L12_2(L13_2, L14_2)
end

L37_1.setup_chests_block = L41_1

function L41_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L37_1.baseclass
  L3_2 = L3_2.get_award
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_chests_block
  L3_2(L4_2)
end

L37_1.get_award = L41_1

function L41_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L12_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L12_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.chests_daily
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.state
    L10_2 = L2_1.chest_daily_state
    L10_2 = L10_2.ready
    if L9_2 == L10_2 then
      L9_2 = true
      return L9_2
    end
  end
  L4_2 = false
  return L4_2
end

L37_1.has_ready_chest = L41_1

function L41_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L15_1.open_daily_chest
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = L12_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute_drop
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = L21_1.send_stat
        L3_3 = L0_3
        L4_3 = "daily"
        L2_3(L3_3, L4_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.animate_open
        L4_3 = A1_2
        L5_3 = L0_3.chest
        L5_3 = L5_3.type
        L6_3 = L0_3.rewards
        L7_3 = L0_3.chest
        L7_3 = L7_3.level
        L8_3 = L1_3
        L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L37_1.take_chest = L41_1

function L41_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.get_scale
  L7_2 = L7_2(L8_2)
  L6_2.scale = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.get_absolute_position
  L7_2 = L7_2(L8_2)
  L6_2.chest_pos = L7_2
  L6_2.type = A2_2
  L6_2.league = A4_2
  L8_2 = A1_2
  L7_2 = A1_2.destroy
  L7_2(L8_2)
  L7_2 = L21_1
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = A3_2
  L9_2[1] = L10_2
  L10_2 = A5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.wait_close
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.setup_chests_block
  L10_2 = true
  L8_2(L9_2, L10_2)
end

L37_1.animate_open = L41_1
L41_1 = L0_1.class
L42_1 = L24_1
L41_1 = L41_1(L42_1)

function L42_1()
  local L0_2, L1_2
  L0_2 = L12_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.quests_lines
  L1_2 = L0_2
  L0_2 = L0_2.has_complete
  return L0_2(L1_2)
end

L41_1.get_notification = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L41_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.type = "quests"
end

L41_1._init = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "chest_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = 41
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 439
  L6_2 = 266
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.size = L4_2
  L2_2.visible = false
  L3_2.visible = false
end

L41_1.on_show = L42_1
L42_1 = L0_1.class
L43_1 = L22_1
L42_1 = L42_1(L43_1)
L42_1.widgetType = 1

function L43_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L22_1._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.id
  A0_2.id = L3_2
  L3_2 = A2_2.id
  A0_2.name_id = L3_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.progress_target
  A0_2.progress_target = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.progress_type
  L3_2 = L34_1[L3_2]
  A0_2.goto_data = L3_2
  L3_2 = L27_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A0_2.group = L3_2
end

L42_1._init = L43_1

function L43_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_lines
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L42_1.get_info = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_lines
  L2_2 = L1_2
  L1_2 = L1_2.get_next_quest
  L3_2 = A0_2.def
  L3_2 = L3_2.line_id
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.id
    A0_2.id = L2_2
    L2_2 = L1_2.id
    A0_2.name_id = L2_2
    L2_2 = L1_2.def
    A0_2.def = L2_2
    L2_2 = A0_2.def
    L2_2 = L2_2.progress_target
    A0_2.progress_target = L2_2
    L2_2 = L1_2.def
    L2_2 = L2_2.progress_type
    L2_2 = L34_1[L2_2]
    A0_2.goto_data = L2_2
  end
end

L42_1.update_next = L43_1

function L43_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "daily_event_image"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "quest_image"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = A0_2.def
  L3_2 = L3_2.icon
  if not L3_2 or L3_2 == "" or L3_2 == "empty" then
    L5_2 = L2_2
    L4_2 = L2_2.setImageTexture
    L6_2 = ""
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.def
    L4_2 = L4_2.rewards
    L4_2 = L4_2[1]
    if L4_2 then
      L5_2 = {}
      L6_2 = L4_2.id
      L5_2.id = L6_2
      L6_2 = L4_2.type
      L5_2.type = L6_2
      L6_2 = L6_1.create_reward_item
      L7_2 = L2_2
      L8_2 = {}
      L8_2.x = 0
      L8_2.y = 0
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L5_2 = L2_2
    L4_2 = L2_2.setImageTexture
    L6_2 = "gamedata/art/"
    L7_2 = L3_2
    L6_2 = L6_2 .. L7_2
    L4_2(L5_2, L6_2)
  end
end

L42_1.update_icon = L43_1
L41_1.element_class = L42_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.quests_lines
  L2_2 = L1_2
  L1_2 = L1_2.get_visible_quests
  L1_2 = L1_2(L2_2)
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L4_2 = L26_1
  L2_2(L3_2, L4_2)
  return L1_2
end

L41_1.get_quests = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.widgetType
    if L6_2 == 1 then
      L7_2 = L5_2
      L6_2 = L5_2.update_next
      L6_2(L7_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_quests
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.ifind
    L8_2 = A0_2.items
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.id
      L2_3 = L6_2.id
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.items
      L11_2 = L42_1
      L12_2 = A0_2
      L13_2 = L6_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
end

L41_1.update_data = L43_1

function L43_1(A0_2)
  local L1_2
  L1_2 = "line"
  return L1_2
end

L41_1.get_cmd_type = L43_1
L43_1 = {}
L43_1.daily_events = L37_1
L43_1.quests = L41_1
L43_1.base_element = L22_1
L43_1.base_tab = L24_1
L43_1.build_description_fields = L35_1
L43_1.stat_subscribe_rewards = L36_1
L43_1.update_daily_quest_icon = L40_1
return L43_1
