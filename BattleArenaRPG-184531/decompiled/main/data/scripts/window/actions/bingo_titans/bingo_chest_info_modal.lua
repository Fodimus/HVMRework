local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.bingo_titans.rewards_list_item"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.battle_pass.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.guild.battle_pass.skin_rnd_reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.battle_pass.relic_rnd_reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L2_1
L10_1 = L10_1(L11_1)
L10_1.name = "bingo_chest_rewards_info_modal"
L10_1.parent_visible = true

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.reskin = A1_2
  A0_2.layout = "ui/actions/bingo_titans/bingo_titans_chest_info.layout"
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skin_rnd_reward_popup = L1_2
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L4_2 = "chest_rewards"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.relic_rnd_reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_current_chest
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L1_1.bingo_titans_settings
  L1_2 = L1_2.chest_level_max
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.items
    L7_2 = "level"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L8_2 = {}
    L6_2[L7_2] = L8_2
  end
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L6_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.actions
    L6_2 = L6_2.bingo_titans
    L7_2 = L6_2
    L6_2 = L6_2.get_chest_rewards
    L8_2 = L6_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.server_time
    L8_2 = L8_2(L9_2)
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = ipairs
      L8_2 = L6_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.type
        L11_2.reward_type = L12_2
        L12_2 = L11_2.id
        L11_2.reward_id = L12_2
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2.items
        L14_2 = "level"
        L15_2 = L5_2
        L14_2 = L14_2 .. L15_2
        L13_2 = L13_2[L14_2]
        L14_2 = L5_1
        L15_2 = A0_2
        L16_2 = L11_2
        L17_2 = A0_2.items
        L18_2 = "level"
        L19_2 = L5_2
        L18_2 = L18_2 .. L19_2
        L17_2 = L17_2[L18_2]
        L17_2 = #L17_2
        L17_2 = L17_2 + 1
        L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2, L16_2, L17_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      end
    end
  end
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = "level"
    L7_2 = L5_2
    L6_2 = L6_2 .. L7_2
    L7_2 = table
    L7_2 = L7_2.sort
    L8_2 = A0_2.items
    L8_2 = L8_2[L6_2]
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3.info
      L2_3 = L2_3.pass_level
      L3_3 = A1_3.info
      L3_3 = L3_3.pass_level
      if L2_3 ~= L3_3 then
        L2_3 = A0_3.info
        L2_3 = L2_3.pass_level
        L3_3 = A1_3.info
        L3_3 = L3_3.pass_level
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      L2_3 = A0_3.priority
      if not L2_3 then
        L2_3 = A0_3.info
        L2_3 = L2_3.quality
        if not L2_3 then
          L2_3 = 0
        end
      end
      L3_3 = A1_3.priority
      if not L3_3 then
        L3_3 = A1_3.info
        L3_3 = L3_3.quality
        if not L3_3 then
          L3_3 = 0
        end
      end
      L4_3 = L2_3 > L3_3
      return L4_3
    end
    
    L7_2(L8_2, L9_2)
  end
end

L10_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.area = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info_panel = L3_2
  L3_2 = A0_2.info_panel
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.has_advance_donate_pass
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A0_2.info_panel
      L3_2.visible = false
      L3_2 = A0_2.area
      L4_2 = MyGUI
      L4_2 = L4_2.IntPoint
      L5_2 = 6
      L6_2 = 36
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.position = L4_2
      L3_2 = A0_2.area
      L4_2 = MyGUI
      L4_2 = L4_2.IntSize
      L5_2 = 434
      L6_2 = 250
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.size = L4_2
    else
      L3_2 = A0_2.info_panel
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "take_button"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = nil
      L6_2 = L2_2
      L5_2 = L2_2.has_donate_pass
      L7_2 = L1_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = L0_1.format
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["bingo_titans.please_buy_advanced_pass"]
        L8_2 = "#ffea70"
        L9_2 = TRSTR
        L9_2 = L9_2["bingo_titans.advanced_pass_name"]
        L10_2 = "#ffffff"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L6_2.color = L8_2
        L6_2[1] = L7_2
        L5_2 = L5_2(L6_2)
        L6_2 = A0_2.info_panel
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "pass_info"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.caption = L5_2
        L7_2 = L3_2
        L6_2 = L3_2.findWidget
        L8_2 = "purchase_battle_pass_label"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = TRSTR
        L7_2 = L7_2["paragon_wnd.update"]
        L6_2.caption = L7_2
        L6_2 = "gamedata/art/bingo_titans/"
        L7_2 = A0_2.reskin
        L8_2 = "/icon_pass_advanced.nxi"
        L4_2 = L6_2 .. L7_2 .. L8_2
      else
        L5_2 = L0_1.format
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["bingo_titans.please_buy_pass"]
        L8_2 = "#0fe7ff"
        L9_2 = TRSTR
        L9_2 = L9_2["bingo_titans.common_pass_name"]
        L10_2 = "#ffffff"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L6_2.color = L8_2
        L6_2[1] = L7_2
        L5_2 = L5_2(L6_2)
        L6_2 = A0_2.info_panel
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "pass_info"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.caption = L5_2
        L7_2 = L3_2
        L6_2 = L3_2.findWidget
        L8_2 = "purchase_battle_pass_label"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = TRSTR
        L7_2 = L7_2["chat.unblock"]
        L6_2.caption = L7_2
        L6_2 = "gamedata/art/bingo_titans/"
        L7_2 = A0_2.reskin
        L8_2 = "/icon_pass_gold.nxi"
        L4_2 = L6_2 .. L7_2 .. L8_2
      end
      L6_2 = L3_2
      L5_2 = L3_2.findWidget
      L7_2 = "icon_container"
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.findWidget
      L8_2 = "pass_icon"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = application
      L7_2 = L7_2.resources
      L8_2 = L7_2
      L7_2 = L7_2.GetDelayedImage
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.image = L7_2
      L6_2.inheritsPick = true
      L8_2 = L3_2
      L7_2 = L3_2.eventMouseButtonClick
      
      function L9_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.start_thread
        
        function L2_3()
          local L0_4, L1_4, L2_4
          L0_4 = require
          L1_4 = "window.choose_pass.choose_bingo_titans_pass"
          L0_4 = L0_4(L1_4)
          L0_4 = L0_4()
          L2_4 = L0_4
          L1_4 = L0_4.show
          L1_4(L2_4)
          L2_4 = L0_4
          L1_4 = L0_4.wait_close
          L1_4(L2_4)
          L1_4 = L0_4.accepted
          if L1_4 then
            L1_4 = A0_2
            L2_4 = L1_4
            L1_4 = L1_4.fill_data
            L1_4(L2_4)
            L1_4 = A0_2
            L2_4 = L1_4
            L1_4 = L1_4.setup_ui
            L1_4(L2_4)
            L1_4 = A0_2
            L2_4 = L1_4
            L1_4 = L1_4.update_content
            L1_4(L2_4)
          end
        end
        
        L0_3(L1_3, L2_3)
      end
      
      L7_2(L8_2, L9_2)
    end
  end
  L3_2 = {}
  A0_2.containers = L3_2
  L3_2 = L1_1.bingo_titans_settings
  L3_2 = L3_2.chest_level_max
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "level"
    L9_2 = L7_2
    L8_2 = L8_2 .. L9_2
    L9_2 = L2_2.bingo_chest_level
    L10_2 = A0_2.area
    L11_2 = L10_2
    L10_2 = L10_2.createWidget
    L12_2 = "Widget"
    L13_2 = "nx_common_panel"
    L14_2 = {}
    L15_2 = 6
    L16_2 = 6
    L17_2 = 416
    L18_2 = 256
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L14_2[3] = L17_2
    L14_2[4] = L18_2
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = "chest_container_"
    L17_2 = L7_2
    L16_2 = L16_2 .. L17_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = A0_2.containers
    L11_2[L8_2] = L10_2
    L12_2 = L10_2
    L11_2 = L10_2.createWidget
    L13_2 = "TextWidget"
    L14_2 = "nx_label_h2"
    L15_2 = {}
    L16_2 = 20
    L17_2 = 0
    L18_2 = 100
    L19_2 = 20
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L15_2[3] = L18_2
    L15_2[4] = L19_2
    L16_2 = MyGUI
    L16_2 = L16_2.Align
    L16_2 = L16_2()
    L17_2 = "title"
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L11_2
    L12_2 = L11_2.setProperty
    L14_2 = "TextAlign"
    L15_2 = "Left"
    L12_2(L13_2, L14_2, L15_2)
    L11_2.inheritsPick = true
    L12_2 = ""
    L13_2 = L9_2 + 1
    if L7_2 == L13_2 then
      L13_2 = "#67e600"
      L14_2 = " ("
      L15_2 = TRSTR
      L15_2 = L15_2["bingo_titans.current"]
      L16_2 = ")"
      L12_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    elseif L7_2 == L9_2 and L9_2 == L3_2 then
      L13_2 = "#67e600"
      L14_2 = " ("
      L15_2 = TRSTR
      L15_2 = L15_2.MAX
      L16_2 = ")"
      L12_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    end
    L13_2 = L0_1.format
    L14_2 = L7_2
    L15_2 = " "
    L16_2 = TRSTR
    L16_2 = L16_2["dungeon.level.in_popup"]
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2(L14_2)
    L14_2 = L12_2
    L13_2 = L13_2 .. L14_2
    L11_2.caption = L13_2
    L14_2 = L10_2
    L13_2 = L10_2.createWidget
    L15_2 = "ScrollList"
    L16_2 = "nx_common_v_list_no_cache"
    L17_2 = {}
    L18_2 = 4
    L19_2 = 20
    L20_2 = 416
    L21_2 = 208
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L17_2[3] = L20_2
    L17_2[4] = L21_2
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = "list"
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L13_2.inheritsPick = true
    L15_2 = L13_2
    L14_2 = L13_2.setProperty
    L16_2 = "NeedWheel"
    L17_2 = "false"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setProperty
    L16_2 = "SubItemsCount"
    L17_2 = "5"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setProperty
    L16_2 = "ItemSize"
    L17_2 = "86"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setProperty
    L16_2 = "SmallScrollEnabled"
    L17_2 = "false"
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L3_1.setup_scroll_list_as_static_container
    L15_2 = L13_2
    L14_2(L15_2)
    L14_2 = L0_1.class
    L15_2 = L3_1.scroll_list_with_popup_delegate
    L14_2 = L14_2(L15_2)
    L14_2.window = A0_2
    
    function L15_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3
      L3_3 = L14_2.baseclass
      L3_3 = L3_3._init
      L4_3 = A0_3
      L5_3 = A2_3
      L3_3(L4_3, L5_3)
      A0_3.key = A1_3
    end
    
    L14_2._init = L15_2
    
    function L15_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.window
      L1_3 = L1_3.items
      L2_3 = A0_3.key
      L1_3 = L1_3[L2_3]
      L1_3 = #L1_3
      return L1_3
    end
    
    L14_2.getItemsCount = L15_2
    
    function L15_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.window
      L2_3 = L2_3.items
      L3_3 = A0_3.key
      L2_3 = L2_3[L3_3]
      L3_3 = A1_3 + 1
      L2_3 = L2_3[L3_3]
      return L2_3
    end
    
    L14_2.getItemData = L15_2
    
    function L15_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L3_3 = L14_2.baseclass
      L3_3 = L3_3.onItemClick
      L4_3 = A0_3
      L5_3 = A1_3
      L6_3 = A2_3
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      if L3_3 then
        L3_3 = A0_3.window
        L3_3 = L3_3.items
        L4_3 = A0_3.key
        L3_3 = L3_3[L4_3]
        L4_3 = A2_3 + 1
        L3_3 = L3_3[L4_3]
      end
      if L3_3 then
        L5_3 = L3_3
        L4_3 = L3_3.get_popup_info
        L4_3 = L4_3(L5_3)
        L5_3 = L3_3.widget
        L6_3 = L5_3
        L5_3 = L5_3.findWidget
        L7_3 = "reward_container"
        L5_3 = L5_3(L6_3, L7_3)
        L6_3 = L4_3.reward_type
        L7_3 = L4_1.reward_type
        L7_3 = L7_3.skin_rnd
        if L6_3 == L7_3 then
          L6_3 = A0_3.window
          L6_3 = L6_3.skin_rnd_reward_popup
          L7_3 = L6_3
          L6_3 = L6_3.show
          L8_3 = L5_3
          L9_3 = L4_3
          L10_3 = {}
          L6_3(L7_3, L8_3, L9_3, L10_3)
        else
          L6_3 = L4_3.reward_type
          L7_3 = L4_1.reward_type
          L7_3 = L7_3.relic_rnd
          if L6_3 == L7_3 then
            L6_3 = A0_3.window
            L6_3 = L6_3.relic_rnd_reward_popup
            L7_3 = L6_3
            L6_3 = L6_3.update_info
            L8_3 = L4_3
            L6_3(L7_3, L8_3)
            L6_3 = A0_3.window
            L6_3 = L6_3.relic_rnd_reward_popup
            L6_3 = L6_3.root
            L7_3 = L6_3
            L6_3 = L6_3.show_on_widget
            L8_3 = L5_3
            L6_3(L7_3, L8_3)
          else
            L6_3 = A0_3.window
            L6_3 = L6_3.reward_popup
            L7_3 = L6_3
            L6_3 = L6_3.show
            L8_3 = L5_3
            L9_3 = L4_3
            L6_3(L7_3, L8_3, L9_3)
          end
        end
      end
    end
    
    L14_2.onItemClick = L15_2
    
    function L15_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      if L3_3 then
        L3_3 = A0_3.window
        L3_3 = L3_3.items
        L4_3 = A0_3.key
        L3_3 = L3_3[L4_3]
        L4_3 = A2_3 + 1
        L3_3 = L3_3[L4_3]
      end
      L5_3 = L3_3
      L4_3 = L3_3.createWidget
      L6_3 = A1_3
      L7_3 = A2_3
      L8_3 = A0_3.key
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
      if not L4_3 then
        L5_3 = nil
        return L5_3
      end
      L6_3 = L4_3
      L5_3 = L4_3.findWidget
      L7_3 = "cell_area"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = L5_3
      L5_3 = L5_3.eventMouseButtonClick
      
      function L7_3()
        local L0_4, L1_4, L2_4, L3_4
        L0_4 = A0_3
        L1_4 = L0_4
        L0_4 = L0_4.onItemClick
        L2_4 = L3_3
        L3_4 = A2_3
        L0_4(L1_4, L2_4, L3_4)
      end
      
      L5_3(L6_3, L7_3)
      return L4_3
    end
    
    L14_2.createWidget = L15_2
    
    function L15_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3
      L5_3 = A2_3
      L4_3 = A2_3.updateWidget
      L6_3 = A1_3
      L4_3(L5_3, L6_3)
    end
    
    L14_2.updateWidget = L15_2
    L15_2 = L14_2
    L16_2 = L8_2
    L17_2 = L13_2
    L15_2 = L15_2(L16_2, L17_2)
    L13_2.delegate = L15_2
    L13_2.inheritsPick = true
  end
end

L10_1.setup_ui = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = 6
  L2_2 = 86
  L3_2 = 20
  L4_2 = 2
  L5_2 = L1_1.bingo_titans_settings
  L5_2 = L5_2.chest_level_max
  L6_2 = 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "level"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    L11_2 = A0_2.containers
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = A0_2.items
      L12_2 = L12_2[L10_2]
      if L12_2 then
        L12_2 = A0_2.items
        L12_2 = L12_2[L10_2]
        L12_2 = #L12_2
        if 0 < L12_2 then
          L13_2 = L11_2
          L12_2 = L11_2.findWidget
          L14_2 = "list"
          L12_2 = L12_2(L13_2, L14_2)
          L11_2.visible = true
          L13_2 = math
          L13_2 = L13_2.ceil
          L14_2 = A0_2.items
          L14_2 = L14_2[L10_2]
          L14_2 = #L14_2
          L14_2 = L14_2 / 5
          L13_2 = L13_2(L14_2)
          L14_2 = L13_2 * L2_2
          L14_2 = L14_2 + L1_2
          L15_2 = MyGUI
          L15_2 = L15_2.IntPoint
          L16_2 = L11_2.left
          L17_2 = L4_2
          L15_2 = L15_2(L16_2, L17_2)
          L11_2.position = L15_2
          L15_2 = MyGUI
          L15_2 = L15_2.IntSize
          L16_2 = A0_2.area
          L16_2 = L16_2.width
          L16_2 = L16_2 - 18
          L17_2 = L3_2 + L14_2
          L15_2 = L15_2(L16_2, L17_2)
          L11_2.size = L15_2
          if L12_2 then
            L15_2 = MyGUI
            L15_2 = L15_2.IntPoint
            L16_2 = 4
            L17_2 = L3_2
            L15_2 = L15_2(L16_2, L17_2)
            L12_2.position = L15_2
            L15_2 = MyGUI
            L15_2 = L15_2.IntSize
            L16_2 = L11_2.width
            L17_2 = L14_2
            L15_2 = L15_2(L16_2, L17_2)
            L12_2.size = L15_2
            L15_2 = L12_2.size
            L12_2.canvasSize = L15_2
            L16_2 = L12_2
            L15_2 = L12_2.redrawAllItems
            L15_2(L16_2)
          end
          L15_2 = L11_2.height
          L15_2 = L4_2 + L15_2
          L4_2 = L15_2 + L1_2
      end
    end
    elseif L11_2 then
      L11_2.visible = false
    end
  end
  L6_2 = A0_2.area
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A0_2.area
  L8_2 = L8_2.canvasSize
  L8_2 = L8_2.width
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 20
  L11_2 = L4_2 - L1_2
  L11_2 = L11_2 + 2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2, L11_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L6_2.canvasSize = L7_2
end

L10_1.update_content = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skin_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.skin_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.relic_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.relic_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.bingo_titans
  L2_2 = L1_1.bingo_titans_settings
  L2_2 = L2_2.chest_level_max
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = L1_2.bingo_chest_level
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "level"
  L5_2 = L3_2
  L4_2 = L4_2 .. L5_2
  L5_2 = A0_2.containers
  L5_2 = L5_2[L4_2]
  L6_2 = A0_2.area
  if not L6_2 or not L5_2 then
    return
  end
  L6_2 = L5_2.position
  L6_2 = L6_2.top
  L6_2 = L6_2 - 2
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = 0
  L9_2 = A0_2.area
  L9_2 = L9_2.canvasSize
  L9_2 = L9_2.height
  L10_2 = A0_2.area
  L10_2 = L10_2.height
  L9_2 = L9_2 - L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = 0
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L6_2
  L12_2 = L7_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = A0_2.area
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = 0
  L12_2 = -L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.scrollPos = L10_2
end

L10_1.scroll_to_current_chest = L11_1
return L10_1
