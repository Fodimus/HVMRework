local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_info_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.actions.special_actions"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "titan_packs"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/titans/titan_packs_window.layout"
  L1_2 = {}
  A0_2.elements = L1_2
  A0_2.action_name = "titan_packs"
  A0_2.time = 0
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.action_name
  L1_2 = L13_1[L1_2]
  L3_2 = L1_2
  L2_2 = L1_2.get
  L2_2 = L2_2(L3_2)
  A0_2.action = L2_2
  L2_2 = A0_2.action
  L2_2 = L2_2.active
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.action
  L2_2 = L2_2.pack_idx
  A0_2._pack_idx = L2_2
  L2_2 = {}
  A0_2.animation = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = L11_1
  L3_2 = A0_2.root
  L4_2 = "none"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.reward_popup = L2_2
end

L16_1.on_show = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.action_name
  L3_2 = L13_1[L3_2]
  L5_2 = L3_2
  L4_2 = L3_2.get
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A0_2._pack_idx
    L6_2 = L4_2.pack_idx
    if L5_2 == L6_2 then
      goto lbl_29
    end
  end
  L5_2 = log
  L5_2 = L5_2.error
  L6_2 = "action not active"
  L7_2 = A0_2.action_name
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.close
  L5_2(L6_2)
  do return end
  ::lbl_29::
  L5_2 = A0_2.root
  if L5_2 then
    L5_2 = ipairs
    L6_2 = A0_2.elements
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "unit_container_"
      L13_2 = L8_2
      L12_2 = L12_2 .. L13_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L12_2 = A0_2
        L11_2 = A0_2.update_element
        L13_2 = L10_2
        L14_2 = L9_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = A0_2.action
  if L1_2 then
    L2_2 = L1_2.sale_def
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = ipairs
  L3_2 = L1_2.sale_def
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "unit_container_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.fill_element
      L10_2 = L6_2
      L11_2 = L5_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = A0_2
      L9_2 = A0_2.update_element
      L11_2 = L7_2
      L12_2 = L8_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.elements
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L16_1.fill_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = A1_2.sale
  L4_2 = L4_2.donate
  L5_2 = {}
  L6_2 = L4_2.id
  L5_2.id = L6_2
  L5_2.def = L4_2
  L6_2 = L6_1
  L7_2 = L6_2
  L6_2 = L6_2.get_localized_price
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.localized_price = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_pack_benefit
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_hot = L6_2
  L6_2 = L4_2.vip_points
  if not L6_2 then
    L6_2 = L4_2.gems
  end
  L5_2.vip_points = L6_2
  L3_2.donate = L5_2
  L5_2 = {}
  L3_2.rewards = L5_2
  L5_2 = ipairs
  L6_2 = A1_2.sale
  L6_2 = L6_2.variants
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.type
    L11_2 = L7_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L10_2 = L3_1
      L11_2 = L10_2
      L10_2 = L10_2.get_titan_with_stone
      L12_2 = A1_2.item_id
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L3_2.unit = L10_2
      end
    end
  end
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_vip_bonus_gems
  L7_2 = L4_2.gems
  if not L7_2 then
    L7_2 = 0
  end
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L3_2.rewards
  L8_2 = {}
  L9_2 = L7_1.reward_type
  L9_2 = L9_2.gems
  L8_2.type = L9_2
  L8_2.amount = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "bg_panel_"
  L9_2 = A2_2
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2.unit
  if L7_2 then
    L7_2 = L15_1.is_premium
    L8_2 = L3_2.unit
    L8_2 = L8_2.id
    L7_2 = L7_2(L8_2)
  end
  if A2_2 == 2 then
    L8_2 = "_mirror"
    if L8_2 then
      goto lbl_89
    end
  end
  L8_2 = ""
  ::lbl_89::
  if L7_2 then
    L9_2 = "bg_panel_prem"
    L10_2 = L8_2
    L9_2 = L9_2 .. L10_2
    if L9_2 then
      goto lbl_99
    end
  end
  L9_2 = "bg_panel_normal"
  L10_2 = L8_2
  L9_2 = L9_2 .. L10_2
  ::lbl_99::
  L11_2 = L6_2
  L10_2 = L6_2.changeWidgetSkin
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  return L3_2
end

L16_1.fill_element = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hot"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.donate
  L4_2 = L4_2.is_hot
  if L4_2 then
    L3_2.visible = true
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "hot_count"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = "x"
    L6_2 = A2_2.donate
    L6_2 = L6_2.is_hot
    L5_2 = L5_2 .. L6_2
    L4_2.caption = L5_2
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "hot_descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["newbie_offer.benefit"]
    L8_2 = A2_2.donate
    L8_2 = L8_2.is_hot
    L8_2 = L8_2 * 100
    L6_2.count = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L3_2.visible = false
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "vip_points_tb"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["vip_shop.base_gems_format"]
  L8_2 = A2_2.donate
  L8_2 = L8_2.def
  L8_2 = L8_2.vip_points
  L6_2.points = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "price_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.action
  L6_2 = L5_2.active
  if not L6_2 then
    L4_2.visible = false
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "completed"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
  else
    L4_2.visible = true
    L6_2 = A2_2.donate
    L6_2 = L6_2.localized_price
    L4_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_rewards
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L4_1.setup_button_click
  L7_2 = L4_2
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_item
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.getUserString
  L8_2 = "Mirror"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2 == "true"
  L7_2 = A2_2.unit
  if L7_2 then
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "descr"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L15_1.is_premium
    L10_2 = L7_2.id
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = L5_1.get_legend_hero_color
      L10_2 = L10_2()
      if L10_2 then
        goto lbl_95
      end
    end
    L10_2 = ""
    ::lbl_95::
    if L9_2 then
      L11_2 = TRSTR
      L11_2 = L11_2["titan_pack.legend.name"]
      if L11_2 then
        goto lbl_103
      end
    end
    L11_2 = TRSTR
    L11_2 = L11_2["titan_pack.common.name"]
    ::lbl_103::
    L13_2 = A0_2
    L12_2 = A0_2.load_unit
    L14_2 = A1_2
    L15_2 = L7_2
    L16_2 = L6_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "unit_name"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L5_1.get_titan_name
    L14_2 = L7_2.id
    L13_2 = L13_2(L14_2)
    L12_2.caption = L13_2
    L12_2 = L10_2
    L13_2 = L11_2
    L12_2 = L12_2 .. L13_2
    L8_2.caption = L12_2
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "legend_skill"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = L9_2
    if L9_2 then
      L14_2 = A0_2
      L13_2 = A0_2.fill_legend_skill
      L15_2 = L12_2
      L16_2 = L7_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

L16_1.update_element = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "skill_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = assert
  L5_2 = L3_1.skill_slots
  L5_2 = L5_2.by_id
  L6_2 = A2_2.id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.groups
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2.by_skill_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L3_1.skills
    L10_2 = L10_2.by_id
    L11_2 = L9_2.skill_id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2.active_type
    L12_2 = L7_1.skill_active_type
    L12_2 = L12_2.connection
    if L11_2 == L12_2 then
      L11_2 = {}
      L12_2 = L10_2.id
      L11_2.id = L12_2
      L12_2 = L9_2.icon
      L11_2.icon = L12_2
      L12_2 = L5_1.get_skill_icon
      L13_2 = L11_2.icon
      L12_2 = L12_2(L13_2)
      L3_2.image = L12_2
      L13_2 = A1_2
      L12_2 = A1_2.eventMouseButtonClick
      
      function L14_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L1_3 = TRSTR
        L2_3 = "skill."
        L3_3 = L11_2.id
        L4_3 = ".name"
        L2_3 = L2_3 .. L3_3 .. L4_3
        L1_3 = L1_3[L2_3]
        L2_3 = TRSTR
        L3_3 = "skill."
        L4_3 = L11_2.id
        L5_3 = ".descr"
        L3_3 = L3_3 .. L4_3 .. L5_3
        L2_3 = L2_3[L3_3]
        L3_3 = "\n"
        L4_3 = TRSTR
        L4_3 = L4_3["titans.connection_skill.descr"]
        L2_3 = L2_3 .. L3_3 .. L4_3
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = A0_3
        L6_3 = L1_3
        L7_3 = L2_3
        L3_3(L4_3, L5_3, L6_3, L7_3)
      end
      
      L12_2(L13_2, L14_2)
      break
    end
  end
end

L16_1.fill_legend_skill = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "unit_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.skelet
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "tap_unit"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_unit_click
    L2_3 = A2_2.id
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L15_1.is_premium
  L7_2 = A2_2.id
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "item_animation"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = L6_2
  if L6_2 then
    L8_2 = L7_2.object
    if not L8_2 then
      L8_2 = L4_1.create_legend_animation
      L9_2 = A1_2
      L10_2 = A0_2.thread
      L11_2 = {}
      L11_2.scale = 0.8
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L8_2 = L4_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 0
  L12_2 = -50
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = L5_1.get_skelet_fly_tr
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L11_2 = L5_1.get_skelet_action_offset
  L12_2 = L5_2
  L11_2 = L11_2(L12_2)
  L12_2 = L4_2.height
  L12_2 = L10_2 * L12_2
  L13_2 = L4_2.width
  L13_2 = L11_2 * L13_2
  L14_2 = Sandbox
  L14_2 = L14_2.Vector2f
  L15_2 = L4_2.width
  L15_2 = L15_2 * 0.5
  L15_2 = L15_2 + L13_2
  L16_2 = L4_2.height
  L16_2 = L16_2 * 0.9
  L16_2 = L16_2 + L12_2
  L14_2 = L14_2(L15_2, L16_2)
  L9_2.Translate = L14_2
  L14_2 = L9_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = L5_2
  L15_2.shared = true
  L16_2 = L3_1
  L17_2 = L16_2
  L16_2 = L16_2.get_animations_info
  L18_2 = L5_2
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.scale
  L15_2.scale = L16_2
  L14_2 = L14_2(L15_2)
  if A3_2 then
    L15_2 = L9_2.ScaleX
    L15_2 = -L15_2
    L9_2.ScaleX = L15_2
  end
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = L14_2.controller
  L16_2 = L15_2
  L15_2 = L15_2.StartAnimation
  L17_2 = "Idle"
  L18_2 = 0
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = A0_2.animation
  L16_2 = A2_2.id
  L15_2[L16_2] = L14_2
  L4_2.object = L8_2
  L16_2 = L8_2
  L15_2 = L8_2.AddObject
  L17_2 = L14_2.container
  L15_2(L16_2, L17_2)
end

L16_1.load_unit = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L2_2 = L2_2[A1_2]
    L3_2 = L3_1.units
    L3_2 = L3_2.by_id
    L3_2 = L3_2[A1_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "Cheer"
        if L4_2 then
          goto lbl_20
        end
      end
      L4_2 = L3_2.tap_preview_anim
      ::lbl_20::
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.StartAnimation
      L7_2 = L4_2
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.AddAnimation
      L7_2 = "Idle"
      L8_2 = 0
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L16_1.on_unit_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if L3_2 then
      L3_2 = A0_2.action
      L3_2 = L3_2.end_at
      L3_2 = L3_2 - L2_2
      if L3_2 then
        goto lbl_28
      end
    end
    L3_2 = 0
    ::lbl_28::
    if L3_2 < 0 then
      L3_2 = 0
      A0_2._need_close = true
    end
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2._lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L16_1.update = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.action_name
  L5_2 = L13_1[L5_2]
  L7_2 = L5_2
  L6_2 = L5_2.get
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.active
  if L7_2 then
    L7_2 = A0_2._pack_idx
    L8_2 = L6_2.pack_idx
    if L7_2 == L8_2 then
      goto lbl_24
    end
  end
  L7_2 = log
  L7_2 = L7_2.error
  L8_2 = "action not active"
  L9_2 = A0_2.action_name
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.close
  L7_2(L8_2)
  do return end
  ::lbl_24::
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    A0_2._lock_close = true
    L0_3 = L8_1.purchas_item_select
    L1_3 = A2_2.donate
    L1_3 = L1_3.def
    L2_3 = A0_2
    L3_3 = A1_2
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_element
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    A0_2._lock_close = false
  end
  
  L7_2(L8_2, L9_2)
end

L16_1.on_purchase_item = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A5_2.chests
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.show_chest_open
    L9_2 = L6_2
    L10_2 = A2_2
    L11_2 = A5_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L7_2 = L4_1.drop_rewards
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.free
  L7_2(L8_2)
end

L16_1.drop_rewards = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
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

L16_1.show_chest_open = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.sale
  return L2_2
end

L16_1.get_pack_benefit = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = 0
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = MyGUI
    L11_2 = L11_2.LayoutManager
    L11_2 = L11_2.getInstancePtr
    L11_2 = L11_2()
    L12_2 = L11_2
    L11_2 = L11_2.loadLayout
    L13_2 = "ui/treasure/reward_empty.layout"
    L14_2 = ""
    L15_2 = L3_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = L11_2[1]
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = L5_2
    L14_2 = L4_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L12_2 = L10_1.prepear_reward_data
    L13_2 = L10_2
    L12_2 = L12_2(L13_2)
    L13_2 = L10_1.fill_event_reward
    L14_2 = L11_2
    L15_2 = L12_2
    L16_2 = {}
    L16_2.is_small = true
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    if L13_2 then
      L14_2 = L13_2.width
      L5_2 = L5_2 + L14_2
      if L9_2 == 2 then
        L14_2 = L13_2.height
        L4_2 = L4_2 + L14_2
        L5_2 = 0
      end
      L14_2 = L4_1.setup_button_click
      L15_2 = L11_2
      
      function L16_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = L12_1.get_reward_info
        L1_3 = L12_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L1_3 = L0_3.title
          if L1_3 then
            L1_3 = A0_2.reward_popup
            L2_3 = L1_3
            L1_3 = L1_3.update_info
            L3_3 = L0_3
            L1_3(L2_3, L3_3)
            L1_3 = A0_2.reward_popup
            L1_3 = L1_3.root
            L2_3 = L1_3
            L1_3 = L1_3.show_on_widget
            L3_3 = L11_2
            L1_3(L2_3, L3_3)
          end
        end
      end
      
      L14_2(L15_2, L16_2)
    end
  end
end

L16_1.fill_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.popup
  if not L4_2 then
    L4_2 = L14_1
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/common/notification_popup2.layout"
    L8_2 = ""
    L9_2 = A0_2.root
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L6_2 = {}
    L6_2.resizable = true
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.popup = L4_2
  end
  L4_2 = A0_2.popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget_vert
  L6_2 = A1_2
  L7_2 = {}
  L7_2.name = A2_2
  L7_2.description = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L16_1.show_popup = L17_1
return L16_1
