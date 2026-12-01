local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "ui.rewards_info_popup"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.choose_pass.choose_pass_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.iap"
L11_1 = L11_1(L12_1)
L12_1 = L1_1.class
L13_1 = L2_1
L12_1 = L12_1(L13_1)
L12_1.name = "story_event_pass_modal"

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/story_event_pass_window.layout"
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.story_event
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._action_info = L2_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L10_1
  L3_2 = A0_2.root
  L4_2 = "story_event"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.story_event
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  A0_2._action_end_time = L3_2
end

L12_1.set_action_time = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.story_event
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.has_advance_donate_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = nil
    return L5_2
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.has_donate_pass
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2 or L8_2
  if not L7_2 or not L6_2 then
    L8_2 = L5_2
  end
  return L8_2
end

L12_1.pass_donate_id = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L12_1.pass_rewards = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.pass_donate_id
  L1_2 = L1_2(L2_2)
  L2_2 = "pass_icon.nxi"
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  if L1_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_advanced_pass_donate_id
    L4_2 = L4_2(L5_2)
    if L1_2 == L4_2 then
      L2_2 = "advanced_pass_icon.nxi"
    end
  end
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/story_event/"
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = true
  return L4_2, L5_2
end

L12_1.pass_icon = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.story_event
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  L4_2 = L2_2.active
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.has_advance_donate_pass
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L12_1.is_buy_available = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward_header"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = {}
  L4_2 = 285
  L5_2 = L1_2.position
  L5_2 = L5_2.top
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L1_2.position = L3_2
  L3_2 = {}
  L4_2 = 255
  L5_2 = L2_2.size
  L5_2 = L5_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
  L3_2 = {}
  L4_2 = 220
  L5_2 = 20
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
end

L12_1.fill_data = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A2_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "delayed_pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.image = L4_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "title"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.story_event
  L9_2 = L7_2
  L8_2 = L7_2.get_advanced_pass_donate_id
  L8_2 = L8_2(L9_2)
  L8_2 = A2_2 == L8_2
  if L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["story_event_pass.advanced_common_name"]
    if L9_2 then
      goto lbl_33
    end
  end
  L9_2 = TRSTR
  L9_2 = L9_2["story_event_pass.common_name"]
  ::lbl_33::
  L6_2.caption = L9_2
  L9_2 = {}
  L10_2 = L6_2.position
  L10_2 = L10_2.left
  L11_2 = 2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L6_2.position = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.fill_donate_rewards
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "rewards_text"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2
  L9_2 = A0_2.fill_pass_rewards
  L11_2 = A2_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.setup_buy_button
  L11_2 = A1_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
end

L12_1.fill_pass = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L3_2 = A0_2.get_pass_rewards
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ""
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_reward_icon
    L12_2 = L9_2.type
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L4_2
    L12_2 = L10_2
    L13_2 = "x"
    L14_2 = L9_1.int_to_string
    L15_2 = L9_2.amount
    L14_2 = L14_2(L15_2)
    L4_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
    L11_2 = L5_1.reward_type
    L11_2 = L11_2._tostring
    L12_2 = L9_2.type
    L11_2 = L11_2[L12_2]
    L12_2 = L7_1.setup_button_click
    L13_2 = A1_2
    
    function L14_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = A1_2
      L3_3 = {}
      L4_3 = L11_2
      L3_3.string_type = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L12_2(L13_2, L14_2)
  end
  A1_2.caption = L4_2
end

L12_1.fill_donate_rewards = L13_1
L13_1 = {}
L13_1.gems = 1
L13_1.none = 2
L13_1.skin_coins = 3
L13_1.item = 4
L13_1.skin = 5

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  L5_2 = L3_2
  L4_2 = L3_2.get_action_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L4_2.donate
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.need_donate
    if L12_2 then
      L12_2 = L11_2.need_donate
      if L12_2 == A1_2 then
        L13_2 = A0_2
        L12_2 = A0_2.add_reward
        L14_2 = L6_2
        L15_2 = L5_2
        L16_2 = L11_2
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L5_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = 2
  L9_2 = 34
  L10_2 = 1
  L11_2 = #L5_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L5_2[L13_2]
    L15_2 = MyGUI
    L15_2 = L15_2.LayoutManager
    L15_2 = L15_2.getInstancePtr
    L15_2 = L15_2()
    L16_2 = L15_2
    L15_2 = L15_2.loadLayout
    L17_2 = "ui/treasure/reward_empty.layout"
    L18_2 = ""
    L19_2 = L7_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L15_2[1]
    L16_2 = {}
    L17_2 = L9_2
    L18_2 = L9_2
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.size = L16_2
    L16_2 = L8_1.fill_event_reward
    L17_2 = L15_2
    L18_2 = L14_2
    L19_2 = {}
    L19_2.is_mini = true
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    if L16_2 then
      L17_2 = {}
      L18_2 = 0
      L19_2 = L8_2
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L15_2.position = L17_2
      L15_2.inheritsPick = false
      L15_2.needMouse = true
      L17_2 = L7_1.setup_button_click
      L18_2 = L15_2
      
      function L19_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_popup
        L2_3 = L15_2
        L3_3 = L14_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L17_2(L18_2, L19_2)
      L17_2 = L0_1.get_reward_info
      L18_2 = L14_2
      L17_2 = L17_2(L18_2)
      if L17_2 then
        L19_2 = L7_2
        L18_2 = L7_2.createWidget
        L20_2 = "TextWidget"
        L21_2 = "nx_label_h3"
        L22_2 = MyGUI
        L22_2 = L22_2.IntCoord
        L23_2 = L9_2 + 4
        L24_2 = L8_2
        L25_2 = 210
        L26_2 = L9_2
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
        L23_2 = MyGUI
        L23_2 = L23_2.Align
        L23_2 = L23_2()
        L24_2 = ""
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
        L20_2 = L18_2
        L19_2 = L18_2.setProperty
        L21_2 = "TextAlign"
        L22_2 = "Left VCenter"
        L19_2(L20_2, L21_2, L22_2)
        L20_2 = L18_2
        L19_2 = L18_2.setProperty
        L21_2 = "WordWrap"
        L22_2 = "true"
        L19_2(L20_2, L21_2, L22_2)
        L19_2 = L17_2.color
        L20_2 = L17_2.title
        L19_2 = L19_2 .. L20_2
        L20_2 = L14_2.string_type
        if L20_2 == "skin" then
          L20_2 = L4_1.skins
          L20_2 = L20_2.by_id
          L21_2 = L14_2.id
          L20_2 = L20_2[L21_2]
          L21_2 = L6_1.skin_type_to_color
          L22_2 = L20_2.type
          L21_2 = L21_2(L22_2)
          L22_2 = L21_2
          L23_2 = TRSTR
          L24_2 = "hero_skin."
          L25_2 = L5_1.skin_types
          L25_2 = L25_2._tostring
          L26_2 = L20_2.type
          L25_2 = L25_2[L26_2]
          L26_2 = "_skin"
          L24_2 = L24_2 .. L25_2 .. L26_2
          L23_2 = L23_2[L24_2]
          L24_2 = "#ffffff"
          L22_2 = L22_2 .. L23_2 .. L24_2
          L23_2 = TRSTR
          L23_2 = L23_2["hero_skin.hero_skin"]
          L24_2 = " "
          L25_2 = L17_2.title
          L26_2 = " ("
          L27_2 = L22_2
          L28_2 = ")"
          L19_2 = L23_2 .. L24_2 .. L25_2 .. L26_2 .. L27_2 .. L28_2
        else
          L20_2 = L14_2.string_type
          if L20_2 == "skin_coins" then
            L17_2.color = "#ffffff"
            L20_2 = TRSTR
            L20_2 = L20_2["hero_skin.skin_signs"]
            L21_2 = ". "
            L22_2 = TRSTR
            L22_2 = L22_2["skin_coins.descr"]
            L19_2 = L20_2 .. L21_2 .. L22_2
          else
            L20_2 = L14_2.string_type
            if L20_2 == "item" then
              L20_2 = TRSTR
              L20_2 = L20_2["fortune.popup.soul_stone"]
              L21_2 = " "
              L22_2 = L19_2
              L19_2 = L20_2 .. L21_2 .. L22_2
            end
          end
        end
        L18_2.caption = L19_2
      end
    end
    L8_2 = L8_2 + 35
  end
end

L12_1.fill_pass_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L5_1.extra_reward_type
  L4_2 = L4_2._tostring
  L5_2 = A3_2.type
  L4_2 = L4_2[L5_2]
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A2_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.string_type
      L7_3 = L4_2
      if L6_3 == L7_3 then
        L6_3 = L5_3.id
        if L6_3 then
          L6_3 = L5_3.id
          L7_3 = A0_3.id
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        L6_3 = L5_3.tag
        if L6_3 then
          L6_3 = L5_3.tag
          L7_3 = A0_3.tag
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        return L5_3
      end
      ::lbl_24::
    end
    L1_3 = false
    return L1_3
  end
  
  L6_2 = L5_2
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2[L4_2]
  if L7_2 and L6_2 then
    L7_2 = L6_2.amount
    L8_2 = A3_2.amount
    L7_2 = L7_2 + L8_2
    L6_2.amount = L7_2
  else
    L7_2 = {}
    L7_2.string_type = L4_2
    L8_2 = A3_2.type
    L7_2.type = L8_2
    L8_2 = A3_2.id
    L7_2.id = L8_2
    L8_2 = A3_2.amount
    L7_2.amount = L8_2
    L8_2 = A3_2.tag
    L7_2.tag = L8_2
    L8_2 = L1_1.nil_if_empty
    L9_2 = A3_2.tag
    L8_2 = L8_2(L9_2)
    L7_2.chest_type = L8_2
    A1_2[L4_2] = 1
    L8_2 = L13_1[L4_2]
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.priority = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L12_1.add_reward = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.sb_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.sb_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L12_1.show_popup = L14_1
return L12_1
