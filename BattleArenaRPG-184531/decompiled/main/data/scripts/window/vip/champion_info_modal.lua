local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "champion_info_modal"
L7_1.parent_visible = true

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/vip_shop/champion_info_window.layout"
  A0_2._time = 1
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.champion_privileges
  L4_2 = L2_2
  L3_2 = L2_2.get_current_level
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.current_level = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L3_2 = A0_2.container
  if L3_2 then
    L3_2 = A0_2.current_level
    if 1 < L3_2 then
      L3_2 = A0_2.container
      L4_2 = L3_2
      L3_2 = L3_2.moveToPage
      L5_2 = math
      L5_2 = L5_2.max
      L6_2 = 0
      L7_2 = A0_2.current_level
      L7_2 = L7_2 - 1
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L7_1.on_show_modal = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.champion_privileges
    L3_2 = L3_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.get_end_at
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2 - L3_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "champion_timer_panel"
    L6_2 = L6_2(L7_2, L8_2)
    if L5_2 < 0 then
      L6_2.visible = false
      L8_2 = L2_2
      L7_2 = L2_2.get_current_level
      L9_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A0_2.current_level
      if L7_2 ~= L8_2 then
        A0_2.current_level = L7_2
        L9_2 = A0_2
        L8_2 = A0_2.fill_data
        L8_2(L9_2)
      end
    else
      L6_2.visible = true
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "champion_timer"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L6_1.timediff_tostring
      L9_2 = L5_2
      L8_2 = L8_2(L9_2)
      L7_2.caption = L8_2
    end
  end
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.champion_privileges
  L5_2 = L3_2
  L4_2 = L3_2.get_current_level
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L5_2.arena_keys = 0
  L5_2.market_refresh = 0
  L5_2.arena_schield = 0
  L5_2.arena_refresh = 0
  L5_2.spaceport_refresh = 0
  L5_2.relic_refresh = 0
  L5_2.arena_chest = 0
  L6_2 = ipairs
  L7_2 = L2_1.champion_privilege_levels
  L7_2 = L7_2.by_level_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = 0
    L12_2 = pairs
    L13_2 = L5_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L10_2[L15_2]
      if L16_2 < L17_2 then
        L17_2 = L10_2[L15_2]
        L5_2[L15_2] = L17_2
        L11_2 = L10_2[L15_2]
        break
      end
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L1_2
    L14_2 = {}
    L15_2 = L10_2.level
    L14_2.level = L15_2
    L14_2.current_level = L4_2
    L14_2.count = L11_2
    L12_2(L13_2, L14_2)
  end
  return L1_2
end

L7_1.prepare_items = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.prepare_items
  L2_2 = L2_2(L3_2)
  L1_2.items = L2_2
  L1_2.window = A0_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/vip_shop/champion_info_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "icon"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.is_stone = false
    L5_3 = application
    L5_3 = L5_3.resources
    L6_3 = L5_3
    L5_3 = L5_3.GetImage
    L7_3 = "gamedata/art/vip/champion_perk_"
    L8_3 = A2_3.level
    L9_3 = ".nxi"
    L7_3 = L7_3 .. L8_3 .. L9_3
    L5_3 = L5_3(L6_3, L7_3)
    L4_3.image = L5_3
    L5_3 = A2_3.current_level
    L6_3 = A2_3.level
    if L5_3 >= L6_3 then
      L5_3 = "#91ff1c"
      if L5_3 then
        goto lbl_26
      end
    end
    L5_3 = "#ffffff"
    ::lbl_26::
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "level_txt"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = L5_3
    L8_3 = L0_1.format
    L9_3 = {}
    L10_3 = TRSTR
    L10_3 = L10_3["champion_privilege.level_text"]
    L11_3 = A2_3.level
    L9_3.level = L11_3
    L9_3[1] = L10_3
    L8_3 = L8_3(L9_3)
    L7_3 = L7_3 .. L8_3
    L6_3.caption = L7_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "description"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = L0_1.format
    L8_3 = {}
    L9_3 = TRSTR
    L10_3 = "champion_privilege.perk_descr_"
    L11_3 = A2_3.level
    L10_3 = L10_3 .. L11_3
    L9_3 = L9_3[L10_3]
    L10_3 = A2_3.count
    L8_3.count = L10_3
    L8_3[1] = L9_3
    L7_3 = L7_3(L8_3)
    L6_3.caption = L7_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "bg"
    L6_3 = L6_3(L7_3, L8_3)
    L8_3 = A1_3
    L7_3 = A1_3.findWidget
    L9_3 = "status"
    L7_3 = L7_3(L8_3, L9_3)
    L6_3.colour = "#969696"
    L7_3.visible = true
    L8_3 = A2_3.current_level
    L9_3 = A2_3.level
    if L8_3 == L9_3 then
      L8_3 = "#ffea70"
      L9_3 = TRSTR
      L9_3 = L9_3["champion_privilege.you_level"]
      L8_3 = L8_3 .. L9_3
      L7_3.caption = L8_3
    else
      L8_3 = A2_3.current_level
      L9_3 = A2_3.level
      if L8_3 > L9_3 then
        L8_3 = "#91ff1c"
        L9_3 = TRSTR
        L9_3 = L9_3["champion_privilege.perk_received"]
        L8_3 = L8_3 .. L9_3
        L7_3.caption = L8_3
      else
        L7_3.visible = false
        L6_3.colour = "#ffffff"
      end
    end
    L9_3 = A1_3
    L8_3 = A1_3.findWidget
    L10_3 = "bg_frame"
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = A2_3.current_level
    L10_3 = A2_3.level
    L9_3 = L9_3 == L10_3
    L8_3.visible = L9_3
  end
  
  L1_2.updateWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
  end
  
  L1_2.onItemClick = L2_2
  A0_2.info_delegate = L1_2
  L2_2 = A0_2.container
  L3_2 = A0_2.info_delegate
  L2_2.delegate = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_footer
  L2_2(L3_2)
end

L7_1.fill_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.champion_privileges
  L4_2 = L2_2
  L3_2 = L2_2.get_current_level
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_level_count
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_available_buys
  L7_2 = L1_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_1.donate
  L7_2 = L7_2.by_id
  L8_2 = L5_2.donate_id
  L7_2 = L7_2[L8_2]
  L8_2 = TRSTR
  L8_2 = L8_2["champion_privilege.you_get_descr"]
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.donate
  L10_2 = L7_2.id
  L9_2 = L9_2[L10_2]
  L10_2 = L9_2
  L9_2 = L9_2.gems_all
  L9_2 = L9_2(L10_2)
  L10_2 = L8_2
  L11_2 = " +"
  L12_2 = L4_1.int_to_string
  L13_2 = L9_2
  L12_2 = L12_2(L13_2)
  L13_2 = TRSTR
  L13_2 = L13_2.icon_gems
  L8_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  L10_2 = L8_2
  L11_2 = " #ffea70"
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["vip_shop.base_gems_format"]
  L15_2 = L4_1.int_to_string
  L16_2 = L7_2.vip_points
  L15_2 = L15_2(L16_2)
  L13_2.points = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L8_2 = L10_2 .. L11_2 .. L12_2
  L10_2 = L8_2
  L11_2 = " #ffffff+"
  L12_2 = L4_1.get_plural_with_number
  L13_2 = TRSTR
  L13_2 = L13_2["champion_privilege.days_bonus"]
  L14_2 = {}
  L15_2 = L5_2.days
  L14_2.days = L15_2
  L12_2 = L12_2(L13_2, L14_2)
  L8_2 = L10_2 .. L11_2 .. L12_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "rewards_text"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.caption = L8_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "champion_upgrade"
  L10_2 = L10_2(L11_2, L12_2)
  if L3_2 == L4_2 then
    L11_2 = TRSTR
    L11_2 = L11_2["champion_privilege.btn_prolong"]
    L10_2.caption = L11_2
  elseif 0 < L3_2 then
    L11_2 = TRSTR
    L11_2 = L11_2["champion_privilege.btn_upgrade"]
    L10_2.caption = L11_2
  else
    L11_2 = TRSTR
    L11_2 = L11_2["champion_privilege.btn_get"]
    L10_2.caption = L11_2
  end
end

L7_1.update_footer = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.vip.buy_privilege_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L7_1.on_champion_upgrade_MouseButtonClick = L8_1
return L7_1
