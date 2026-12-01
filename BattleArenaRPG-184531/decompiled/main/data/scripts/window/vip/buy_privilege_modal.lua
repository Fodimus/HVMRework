local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "buy_privilege_modal"

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/vip_shop/champion_buy_window.layout"
  A0_2._time = 0
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.champion_privileges
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.on_show
  L4_2 = A0_2
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_available_buys
  L5_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  A0_2._base_pack = L3_2
  A0_2._advanced_pack = L4_2
  L5_2 = L2_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.has_champion_privileges_sale
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.set_user_profile_data
    L7_2 = "champion_privileges"
    L9_2 = L2_2
    L8_2 = L2_2.get_end_at
    L8_2, L9_2 = L8_2(L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_data
  L7_2 = true
  L5_2(L6_2, L7_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L2_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.champion_privileges
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.get_available_buys
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2.donate_id
    L7_2 = A0_2._base_pack
    L7_2 = L7_2.donate_id
    if L6_2 == L7_2 then
      L6_2 = L5_2.donate_id
      L7_2 = A0_2._advanced_pack
      L7_2 = L7_2.donate_id
      if L6_2 == L7_2 then
        goto lbl_31
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.fill_data
    L6_2(L7_2)
  end
  ::lbl_31::
end

L9_1.update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "common_pass"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.champion_privileges
  L7_2 = L5_2
  L6_2 = L5_2.get_current_level
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_level_count
  L7_2 = L7_2(L8_2)
  if L6_2 == L7_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "header"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["champion_privilege.name"]
    L8_2 = "!"
    L7_2 = L7_2 .. L8_2
    L6_2.caption = L7_2
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "header"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["champion_privilege.buy_wnd.header"]
    L8_2 = "!"
    L7_2 = L7_2 .. L8_2
    L6_2.caption = L7_2
  end
  L6_2 = A0_2._advanced_pack
  L6_2 = L6_2.donate_id
  if L6_2 == -1 then
    L3_2.visible = false
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "vs_text"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = {}
    L7_2 = 177
    L8_2 = L2_2.position
    L8_2 = L8_2.top
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L2_2.position = L6_2
  else
    L3_2.visible = true
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "vs_text"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L6_2 = {}
    L7_2 = 95
    L8_2 = L2_2.position
    L8_2 = L8_2.top
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L2_2.position = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_pack
  L8_2 = L2_2
  L9_2 = A0_2._base_pack
  L10_2 = L5_2
  L11_2 = A1_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_pack
  L8_2 = L3_2
  L9_2 = A0_2._advanced_pack
  L10_2 = L5_2
  L11_2 = A1_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L9_1.fill_data = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L5_2 = A2_2.donate_id
  if L5_2 == -1 then
    return
  end
  L5_2 = A2_2.donate_id
  L7_2 = A3_2
  L6_2 = A3_2.get_base_donate_id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 == L6_2
  L6_2 = L3_1.donate
  L6_2 = L6_2.by_id
  L7_2 = A2_2.donate_id
  L6_2 = L6_2[L7_2]
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "title"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "level_text"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "vip_text"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["vip_shop.base_gems_format"]
  L14_2 = L8_1.int_to_string
  L15_2 = L6_2.vip_points
  L14_2 = L14_2(L15_2)
  L12_2.points = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L11_2 = A2_2.level
  L9_2.caption = L11_2
  L11_2 = TRSTR
  L11_2 = L11_2["champion_privilege.name"]
  L12_2 = "#ffffff"
  L13_2 = A2_2.level
  L15_2 = A3_2
  L14_2 = A3_2.get_level_count
  L14_2 = L14_2(L15_2)
  if L13_2 == L14_2 then
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetDelayedImage
    L15_2 = "gamedata/art/vip/champion_star_advanced.nxi"
    L13_2 = L13_2(L14_2, L15_2)
    L7_2.image = L13_2
    L13_2 = L11_2
    L14_2 = "\n"
    L15_2 = TRSTR
    L15_2 = L15_2["champion_privilege.max_level"]
    L13_2 = L13_2 .. L14_2 .. L15_2
    L8_2.caption = L13_2
    L12_2 = "#ffea70"
  else
    L13_2 = application
    L13_2 = L13_2.resources
    L14_2 = L13_2
    L13_2 = L13_2.GetDelayedImage
    L15_2 = "gamedata/art/vip/champion_star_common.nxi"
    L13_2 = L13_2(L14_2, L15_2)
    L7_2.image = L13_2
    L13_2 = L11_2
    L14_2 = "\n"
    L15_2 = "#ffea70"
    L16_2 = L0_1.format
    L17_2 = {}
    L18_2 = TRSTR
    L18_2 = L18_2["champion_privilege.level_text"]
    L19_2 = A2_2.level
    L17_2.level = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    L8_2.caption = L13_2
  end
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "rewards_text"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L2_1.instance
  L14_2 = L14_2.model
  L14_2 = L14_2.donate
  L15_2 = L6_2.id
  L14_2 = L14_2[L15_2]
  L15_2 = L14_2
  L14_2 = L14_2.gems_all
  L14_2 = L14_2(L15_2)
  L15_2 = L12_2
  L16_2 = " +"
  L17_2 = L8_1.int_to_string
  L18_2 = L14_2
  L17_2 = L17_2(L18_2)
  L18_2 = "#ffffff"
  L19_2 = TRSTR
  L19_2 = L19_2.icon_gems
  L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2
  L16_2 = L15_2
  L17_2 = L12_2
  L18_2 = " +"
  L19_2 = L8_1.get_plural_with_number
  L20_2 = TRSTR
  L20_2 = L20_2["champion_privilege.days_bonus"]
  L21_2 = {}
  L22_2 = A2_2.days
  L21_2.days = L22_2
  L19_2 = L19_2(L20_2, L21_2)
  L15_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
  L13_2.caption = L15_2
  L17_2 = A1_2
  L16_2 = A1_2.findWidget
  L18_2 = "activate"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = A1_2
  L17_2 = A1_2.findWidget
  L19_2 = "sale_icon"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = A1_2
  L18_2 = A1_2.findWidget
  L20_2 = "red_line"
  L18_2 = L18_2(L19_2, L20_2)
  if L5_2 then
    if L17_2 then
      L17_2.visible = true
    end
    if L18_2 then
      L18_2.visible = true
    end
    L20_2 = L16_2
    L19_2 = L16_2.changeWidgetSkin
    L21_2 = "nx_sale_gold_button"
    L19_2(L20_2, L21_2)
    L20_2 = L16_2
    L19_2 = L16_2.findSkinWidget
    L21_2 = "price"
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = L4_1
    L21_2 = L20_2
    L20_2 = L20_2.get_localized_price
    L22_2 = L6_2
    L20_2 = L20_2(L21_2, L22_2)
    L19_2.caption = L20_2
    L19_2 = L3_1.champion_privilege_levels
    L19_2 = L19_2.by_level
    L19_2 = L19_2[1]
    L21_2 = L16_2
    L20_2 = L16_2.findSkinWidget
    L22_2 = "old_price"
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = L4_1
    L22_2 = L21_2
    L21_2 = L21_2.get_localized_price
    L23_2 = L19_2.donate
    L21_2 = L21_2(L22_2, L23_2)
    L20_2.caption = L21_2
    L21_2 = L20_2.textSize
    L21_2 = L21_2.width
    L21_2 = L21_2 + 10
    L18_2.visible = true
    L22_2 = {}
    L23_2 = L21_2
    L24_2 = L18_2.size
    L24_2 = L24_2.height
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L18_2.size = L22_2
    L22_2 = {}
    L23_2 = L16_2.size
    L23_2 = L23_2.width
    L24_2 = L18_2.size
    L24_2 = L24_2.width
    L23_2 = L23_2 - L24_2
    L23_2 = L23_2 / 2
    L24_2 = L18_2.position
    L24_2 = L24_2.top
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L18_2.position = L22_2
  else
    if L17_2 then
      L17_2.visible = false
    end
    if L18_2 then
      L18_2.visible = false
    end
    L20_2 = L16_2
    L19_2 = L16_2.changeWidgetSkin
    L21_2 = "nx_common_gold_button"
    L19_2(L20_2, L21_2)
    L19_2 = L4_1
    L20_2 = L19_2
    L19_2 = L19_2.get_localized_price
    L21_2 = L6_2
    L19_2 = L19_2(L20_2, L21_2)
    L16_2.caption = L19_2
  end
  if A4_2 then
    L19_2 = L6_1.setup_button_click
    L20_2 = L16_2
    
    function L21_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.buy_pack
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L19_2(L20_2, L21_2)
  end
end

L9_1.fill_pack = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.donate_id
  if L3_2 == -1 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L3_1.donate
    L0_3 = L0_3.by_id
    L1_3 = A2_2.donate_id
    L0_3 = L0_3[L1_3]
    L1_3 = L7_1.purchas_item_select
    L2_3 = L0_3
    L3_3 = A0_2
    L4_3 = A1_2
    L5_3 = true
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    if L1_3 then
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L9_1.buy_pack = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = "gems"
  L7_2[1] = L8_2
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L14_2 = A2_2
      L13_2 = A2_2.get_locker
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L14_2 = {}
        L14_2.locker = L13_2
        L15_2 = L6_1.absolute_center
        L16_2 = L6_2
        L15_2 = L15_2(L16_2)
        L14_2.start_pos = L15_2
        L16_2 = L13_2
        L15_2 = L13_2.get_diff
        L15_2 = L15_2(L16_2)
        L14_2.count = L15_2
        L15_2 = A0_2.scene
        L16_2 = L15_2
        L15_2 = L15_2.drop_resource
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
        L16_2 = A2_2
        L15_2 = A2_2.remove_locker
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  L9_2 = A2_2
  L8_2 = A2_2.free
  L8_2(L9_2)
end

L9_1.drop_rewards = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L9_1.on_close_MouseButtonClick = L10_1
return L9_1
