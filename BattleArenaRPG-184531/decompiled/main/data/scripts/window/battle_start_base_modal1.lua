local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.alpha_fade"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.hero_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.item_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.actions"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.campaign.stage_multi_raid_reward_modal"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "battle_start"

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.data = A1_2
  L2_2 = A1_2.search_item
  A0_2.search_item = L2_2
  A0_2.raid_count = nil
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  A0_2.enemies = L1_2
  L1_2 = {}
  A0_2.loot = L1_2
  L1_2 = L5_1.fill_stage_enemies
  L2_2 = A0_2.data
  L2_2 = L2_2.stage_id
  L3_2 = A0_2.type
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.power
  A0_2.enemy_power = L2_2
  L2_2 = L1_2.enemies
  A0_2.enemies = L2_2
  L2_2 = L5_1.fill_stage_loot
  L3_2 = A0_2.data
  L3_2 = L3_2.stage_id
  L4_2 = A0_2.type
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.loot = L2_2
  L2_2 = {}
  L3_2 = L0_1.filter
  L4_2 = A0_2.loot
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.id
    L1_3 = L2_2[L1_3]
    L1_3 = rawset
    L2_3 = L2_2
    L3_3 = A0_3.id
    L4_3 = true
    L1_3 = not L1_3 and L1_3
    return L1_3
  end
  
  L3_2(L4_2, L5_2)
end

L16_1.fill_data = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "loot_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = 3
  L5_2 = L16_1.fill_loot_container
  L6_2 = L2_2
  L7_2 = {}
  L7_2.spacing = L4_2
  L8_2 = A0_2.loot
  L7_2.items = L8_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.width
    L3_2 = L2_3
    L3_3 = A0_3
    L2_3 = A0_3.eventMouseButtonPressed
    
    function L4_3(A0_4, A1_4, A2_4, A3_4)
      local L4_4, L5_4, L6_4, L7_4, L8_4
      L4_4 = A0_2
      L5_4 = L4_4
      L4_4 = L4_4.show_baloon_popup
      L6_4 = A0_4
      L7_4 = L5_1.get_item_full_descr
      L8_4 = A1_3.id
      L7_4, L8_4 = L7_4(L8_4)
      L4_4(L5_4, L6_4, L7_4, L8_4)
    end
    
    L2_3(L3_3, L4_3)
  end
  
  L7_2.setup_popup = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = L2_2.width
  L8_2 = L3_2 + L4_2
  L9_2 = A0_2.loot
  L9_2 = #L9_2
  L8_2 = L8_2 * L9_2
  L8_2 = L8_2 - L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2.size
  L7_2 = L7_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L2_2.canvasSize = L5_2
  L5_2 = L2_2.width
  L6_2 = L2_2.canvasSize
  L6_2 = L6_2.width
  if L5_2 < L6_2 then
    L6_2 = L2_2
    L5_2 = L2_2.scrollBegin
    
    function L7_2()
      local L0_3, L1_3
      L0_3 = A0_2.item_popup
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
    end
    
    L5_2(L6_2, L7_2)
    L2_2.manualScroll = true
  else
    L2_2.manualScroll = false
  end
end

L16_1.fill_loot = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.fill_captions = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.fill_stage_loot
  L2_2 = stage_id
  L3_2 = A0_2.type
  return L1_2(L2_2, L3_2)
end

L16_1.get_loot = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.stage_def
  L1_2 = L1_2.id
  L3_2 = A0_2
  L2_2 = A0_2.get_stage_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_stars
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.on_update_vip
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_raid_info
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_chances
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_raid
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_captions
  L3_2(L4_2)
  L3_2 = A0_2.enemies
  if L3_2 then
    L3_2 = A0_2.enemies
    L3_2 = #L3_2
    if L3_2 == 1 then
      L4_2 = A0_2
      L3_2 = A0_2.only_boss
      L3_2(L4_2)
    end
  end
end

L16_1.fill_info = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.only_boss = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.update_raid_info = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L16_1.get_attempts_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chances_val"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "chances_label"
  L2_2 = L2_2(L3_2, L4_2)
  if not L1_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_attempts_info
  L3_2, L4_2 = L3_2(L4_2)
  if not L4_2 or L4_2 == 0 then
    if L2_2 then
      L2_2.visible = false
    end
    L1_2.visible = false
  else
    L5_2 = L6_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L6_2 = L4_2 - L3_2
    L7_2 = tostring
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = "/"
    L9_2 = tostring
    L10_2 = L4_2
    L9_2 = L9_2(L10_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L1_2.caption = L7_2
  end
end

L16_1.update_chances = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.update_raid = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_raid_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_chances
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_raid
  L1_2(L2_2)
end

L16_1.on_update_vip = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.msg_popup = L1_2
end

L16_1.create_popups = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L16_1.hide_popups = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.msg_popup
  if L3_2 then
    L3_2 = A0_2.msg_popup
    L4_2 = L3_2
    L3_2 = L3_2.hide
    L3_2(L4_2)
  end
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_baloon_popup = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  if L3_2 then
    L3_2 = A0_2.item_popup
    L4_2 = L3_2
    L3_2 = L3_2.hide
    L3_2(L4_2)
  end
  L3_2 = A0_2.msg_popup
  if L3_2 then
    L3_2 = A0_2.msg_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L16_1.show_msg_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_popups
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_enemies
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_loot
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_info
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.stars
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "star_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2 <= L2_2
    L7_2.enabled = L8_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "collect_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.stars
  L4_2 = L4_2 ~= 3
  L3_2.visible = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "raid_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.stars
  L4_2 = L4_2 == 3
  L3_2.visible = L4_2
end

L16_1.fill_stars = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.enemies
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enemies_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 26
  L4_2 = 5
  L5_2 = L0_1.ifind
  L6_2 = L1_2
  
  function L7_2(A0_3)
    local L1_3
    L1_3 = A0_3.boss
    return L1_3
  end
  
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L4_2 = L4_2 + 1
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L1_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.boss
    L3_3 = A1_3.boss
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.boss
      return L2_3
    end
    L2_3 = A0_3.wave
    L3_3 = A1_3.wave
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = {}
  L8_2 = 1
  L9_2 = L4_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L4_2 - L11_2
    L12_2 = L12_2 + 1
    L13_2 = L1_2[L12_2]
    if L13_2 == L6_2 then
      L6_2 = nil
    end
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L7_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L1_2 = L7_2
  if L6_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = 0
  L9_2 = ipairs
  L10_2 = L1_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = nil
    L15_2 = {}
    L16_2 = L8_2
    L17_2 = 0
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L16_2 = L13_2.boss
    if L16_2 then
      L16_2 = MyGUI
      L16_2 = L16_2.LayoutManager
      L16_2 = L16_2.getInstancePtr
      L16_2 = L16_2()
      L17_2 = L16_2
      L16_2 = L16_2.loadLayout
      L18_2 = "ui/battle_start/boss_enemy_cell.layout"
      L19_2 = ""
      L20_2 = L2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L14_2 = L16_2[1]
    else
      L16_2 = MyGUI
      L16_2 = L16_2.LayoutManager
      L16_2 = L16_2.getInstancePtr
      L16_2 = L16_2()
      L17_2 = L16_2
      L16_2 = L16_2.loadLayout
      L18_2 = "ui/battle_start/common_enemy_cell.layout"
      L19_2 = ""
      L20_2 = L2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L14_2 = L16_2[1]
      L15_2[2] = 19
    end
    L14_2.position = L15_2
    L16_2 = L14_2.width
    L8_2 = L8_2 + L16_2
    L16_2 = L10_1.fill_layout
    L18_2 = L14_2
    L17_2 = L14_2.findWidget
    L19_2 = "hero_cell"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L13_2
    L16_2(L17_2, L18_2)
    L17_2 = L14_2
    L16_2 = L14_2.eventMouseButtonPressed
    
    function L18_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.show_baloon_popup
      L6_3 = A0_3
      L7_3 = L5_1.get_hero_name
      L8_3 = L13_2.id
      L7_3, L8_3 = L7_3(L8_3)
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    
    L16_2(L17_2, L18_2)
  end
end

L16_1.fill_enemies = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.size
  L4_2 = A0_2
  L3_2 = A0_2.resize_height
  L5_2 = L2_2.height
  L6_2 = A1_2.height
  L5_2 = L5_2 - L6_2
  L3_2(L4_2, L5_2)
end

L16_1.realign_controls = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.position
  L3_2 = L2_2.top
  L3_2 = L3_2 + A1_2
  L2_2.top = L3_2
  A0_2.position = L2_2
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  if not A1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = A1_2.spacing
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A1_2.cell_layout
  if not L3_2 then
    L3_2 = "ui/items/item_medium.layout"
  end
  L4_2 = A1_2.items
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = A1_2.setup_popup
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L4_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = assert
    L3_3 = L3_1.items
    L3_3 = L3_3.by_id
    L4_3 = A0_3.id
    L3_3 = L3_3[L4_3]
    L2_3 = L2_3(L3_3)
    L3_3 = assert
    L4_3 = L3_1.items
    L4_3 = L4_3.by_id
    L5_3 = A1_3.id
    L4_3 = L4_3[L5_3]
    L3_3 = L3_3(L4_3)
    L4_3 = L2_3.category
    L5_3 = L3_3.category
    if L4_3 ~= L5_3 then
      L4_3 = L2_3.category
      L5_3 = L4_1.item_category_types
      L5_3 = L5_3.soul_stone
      if L4_3 == L5_3 then
        L4_3 = true
        return L4_3
      else
        L4_3 = L3_3.category
        L5_3 = L4_1.item_category_types
        L5_3 = L5_3.soul_stone
        if L4_3 == L5_3 then
          L4_3 = false
          return L4_3
        end
      end
    end
    L4_3 = L2_3.quality
    L5_3 = L3_3.quality
    L4_3 = L4_3 > L5_3
    return L4_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = L3_2
    L15_2 = ""
    L16_2 = A0_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L13_2 = L11_1.fill_layout
    L14_2 = L12_2
    L15_2 = L11_2
    L16_2 = false
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = L6_2
    L15_2 = A0_2.size
    L15_2 = L15_2.height
    L16_2 = L12_2.size
    L16_2 = L16_2.height
    L15_2 = L15_2 - L16_2
    L15_2 = L15_2 / 2
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.position = L13_2
    if L5_2 then
      L12_2.inheritsPick = false
      L13_2 = L5_2
      L14_2 = L12_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    else
      L12_2.inheritsPick = true
    end
    L13_2 = L12_2.width
    L13_2 = L6_2 + L13_2
    L6_2 = L13_2 + L2_2
  end
end

L16_1.fill_loot_container = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2 / 4
  A0_2.extra_space = L2_2
  L2_2 = L17_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "enemies_cont"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.extra_space
  L4_2 = L4_2 * 1
  L2_2(L3_2, L4_2)
  L2_2 = L17_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot_cont"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.extra_space
  L4_2 = L4_2 * 2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "raid_cont"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L17_1
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "raid_cont"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.extra_space
    L4_2 = L4_2 * 3
    L2_2(L3_2, L4_2)
  end
end

L16_1.resize_height = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_window_close_pressed = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.raid_multiple
  if not L2_2 then
    L2_2 = L13_1.need_vip_level
    L3_2 = {}
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["battle.start.unlock_on_vip_level_format"]
    L7_2 = L5_1.get_vip_unlock_level
    L8_2 = "raid_multiple"
    L7_2 = L7_2(L8_2)
    L5_2.level = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.text = L4_2
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_update_vip
      L0_3(L1_3)
    end
    
    L3_2.wait_callback = L4_2
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.raid_count
  L2_2 = L2_2 + 1
  A0_2.raid_count = L2_2
  L2_2 = A0_2.raid_count
  L3_2 = A0_2.max_raid
  if L2_2 > L3_2 then
    L2_2 = A0_2.max_raid
    A0_2.raid_count = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_raid
  L2_2(L3_2)
end

L16_1.on_inc_raid_MouseButtonClick = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.raid_multiple
  if not L2_2 then
    L2_2 = L13_1.need_vip_level
    L3_2 = {}
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["battle.start.unlock_on_vip_level_format"]
    L7_2 = L5_1.get_vip_unlock_level
    L8_2 = "raid_multiple"
    L7_2 = L7_2(L8_2)
    L5_2.level = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.text = L4_2
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_update_vip
      L0_3(L1_3)
    end
    
    L3_2.wait_callback = L4_2
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.raid_count
  L2_2 = L2_2 - 1
  A0_2.raid_count = L2_2
  L2_2 = A0_2.raid_count
  if L2_2 < 1 then
    A0_2.raid_count = 1
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_raid
  L2_2(L3_2)
end

L16_1.on_dec_raid_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.do_raid
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_raid_button_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.do_raid
  L4_2 = A0_2.raid_count
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_raid_number_button_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.go_next
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.on_next_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L6_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_vip_level_settings
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2.name
  if L5_2 == "raid_number_button" then
    L5_2 = L4_2.raid_multiple
    if not L5_2 then
      L5_2 = L13_1.need_vip_level
      L6_2 = {}
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["battle.start.unlock_on_vip_level_format"]
      L10_2 = L5_1.get_vip_unlock_level
      L11_2 = "raid_multiple"
      L10_2 = L10_2(L11_2)
      L8_2.level = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L6_2.text = L7_2
      
      function L7_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_update_vip
        L0_3(L1_3)
      end
      
      L6_2.wait_callback = L7_2
      L5_2(L6_2)
      L5_2 = false
      return L5_2
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_chances
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    if A2_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_msg_popup
      L7_2 = A2_2
      L8_2 = TRSTR
      L8_2 = L8_2["stagedetail.need_more_chaces_for_raid"]
      L5_2(L6_2, L7_2, L8_2)
    end
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L16_1.check_raid = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = 1
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_attempts_info
  L3_2, L4_2 = L3_2(L4_2)
  if not L4_2 or L4_2 == 0 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L4_2 - L3_2
  L6_2 = L2_2 <= L5_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L16_1.check_chances = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.stat_mechanics
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "send_raid_stat not configured"
    L2_2(L3_2)
    return
  end
  L2_2 = L0_1.copy
  L3_2 = A0_2.stat_mechanics
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.mechanics
  L4_2 = "_raid"
  L3_2 = L3_2 .. L4_2
  L2_2.mechanics = L3_2
  L3_2 = A1_2.spent_energy
  if L3_2 then
    L3_2 = A1_2.spent_energy
    if 0 < L3_2 then
      L3_2 = application
      L3_2 = L3_2.stat
      L4_2 = L3_2
      L3_2 = L3_2.spent
      L5_2 = {}
      L5_2.currency = "energy"
      L6_2 = A1_2.spent_energy
      L5_2.amount = L6_2
      L5_2.mechanics = L2_2
      L6_2 = L6_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.user
      L6_2 = L6_2.resources
      L6_2 = L6_2.energy
      L5_2.value = L6_2
      L3_2(L4_2, L5_2)
    end
  end
end

L16_1.send_raid_stat = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L15_1
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2.search_item
  L7_2 = {}
  L8_2 = A0_2.type
  L7_2.type = L8_2
  L8_2 = A0_2.stage_def
  L7_2.stage_def = L8_2
  L8_2 = A0_2.stat_mechanics
  L7_2.stat_mechanics = L8_2
  return L3_2(L4_2, L5_2, L6_2, L7_2)
end

L16_1.get_raid_rewards_modal = L18_1

function L18_1(A0_2)
  local L1_2
end

L16_1.on_raid_complete = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.check_raid
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 1
  end
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    return
  end
  L4_2 = A0_2.raid_cmd
  L4_2 = L2_1[L4_2]
  L5_2 = {}
  L6_2 = A0_2.stage_def
  L6_2 = L6_2.id
  L5_2.stage_id = L6_2
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 1
  end
  L5_2.amount = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.send_raid_stat
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
    L6_2 = L4_2.stat
    L8_2 = A0_2
    L7_2 = A0_2.get_raid_rewards_modal
    L9_2 = L6_2
    L10_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
    L8_2 = application
    L8_2 = L8_2.thread
    L9_2 = L8_2
    L8_2 = L8_2.AddThread
    
    function L10_2()
      local L0_3, L1_3
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_info
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_raid_complete
      L0_3(L1_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L16_1.do_raid = L18_1
return L16_1
