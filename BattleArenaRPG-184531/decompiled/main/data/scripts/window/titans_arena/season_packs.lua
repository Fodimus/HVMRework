local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.iap"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.unit_utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.titan_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.rewards_info_popup"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.rewards_fill"
L17_1 = L17_1(L18_1)
L18_1 = L1_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L18_1.name = "titans_arena_packs_window"

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/titans_arena/packs_window.layout"
  L2_2 = {}
  A0_2._units = L2_2
  L2_2 = {}
  A0_2._legend_units = L2_2
  L2_2 = {}
  A0_2._units_data = L2_2
  L2_2 = {}
  A0_2._legend_units_data = L2_2
  L2_2 = {}
  A0_2._item_animation = L2_2
  L2_2 = {}
  A0_2.animation = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_data
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_season_units
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L14_1.is_premium
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._legend_units
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._units
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  A0_2._idx = 1
  if A1_2 then
    L4_2 = L1_1.ifind
    L5_2 = A0_2._units
    
    function L6_2(A0_3)
      local L1_3
      L1_3 = A1_2
      L1_3 = A0_3 == L1_3
      return L1_3
    end
    
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L6_2 = L1_1.ifind
      L7_2 = A0_2._legend_units
      
      function L8_2(A0_3)
        local L1_3
        L1_3 = A1_2
        L1_3 = A0_3 == L1_3
        return L1_3
      end
      
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L5_2 = L7_2
      L4_2 = L6_2
    end
    L6_2 = L4_2 or L6_2
    if not L4_2 then
      L6_2 = A0_2._idx
    end
    A0_2._idx = L6_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_data
  L4_2(L5_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "titans_arena"
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.end_at
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 - L2_2
  A0_2._timer = L5_2
end

L18_1.set_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._units_data
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = {}
    L1_2 = L2_2
    L2_2 = A0_2._units
    L3_2 = A0_2._idx
    L2_2 = L2_2[L3_2]
    L3_2 = A0_2._legend_units
    L4_2 = A0_2._idx
    L3_2 = L3_2[L4_2]
    L4_2 = L0_1.units
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L2_2]
    L5_2 = L0_1.units
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L3_2]
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = {}
    L8_2.unit_id = L2_2
    L9_2 = L4_2.soul_stone_id
    L8_2.stone_id = L9_2
    L8_2.unit_def = L4_2
    L6_2(L7_2, L8_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = {}
    L8_2.unit_id = L3_2
    L9_2 = L5_2.soul_stone_id
    L8_2.stone_id = L9_2
    L8_2.unit_def = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2._units_data
    L7_2 = A0_2._idx
    L6_2[L7_2] = L1_2
  end
  A0_2.data = L1_2
end

L18_1.update_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = "none"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_units
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_pointer
  L1_2(L2_2)
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pack_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.fill_season_bonus_caption
  L4_2 = "titans_arena_pack.descr"
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L3_2
end

L18_1.setup_header = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.data
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "unit_container_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.fill_element
      L9_2 = L5_2
      L10_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.update_element
      L10_2 = L6_2
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.elements
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
end

L18_1.setup_units = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_pack_def
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.donate
  L6_2 = {}
  L7_2 = L5_2.id
  L6_2.id = L7_2
  L6_2.def = L5_2
  L7_2 = L8_1
  L8_2 = L7_2
  L7_2 = L7_2.get_localized_price
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.localized_price = L7_2
  L7_2 = L5_2.sale
  L6_2.is_hot = L7_2
  L7_2 = L5_2.vip_points
  if not L7_2 then
    L7_2 = L5_2.gems
  end
  L6_2.vip_points = L7_2
  L3_2.donate = L6_2
  L6_2 = {}
  L3_2.rewards = L6_2
  L6_2 = L4_2.stone
  if L6_2 then
    L6_2 = L4_2.stone
    if 0 < L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L3_2.rewards
      L8_2 = {}
      L9_2 = L12_1.reward_type
      L9_2 = L9_2.item
      L8_2.type = L9_2
      L9_2 = A1_2.stone_id
      L8_2.id = L9_2
      L9_2 = L4_2.stone
      L8_2.amount = L9_2
      L6_2(L7_2, L8_2)
      L6_2 = A1_2.unit_def
      L3_2.unit = L6_2
    end
  end
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_vip_bonus_gems
  L8_2 = L5_2.gems
  if not L8_2 then
    L8_2 = 0
  end
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L3_2.rewards
  L9_2 = {}
  L10_2 = L12_1.reward_type
  L10_2 = L10_2.gems
  L9_2.type = L10_2
  L9_2.amount = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "bg_panel_"
  L10_2 = A2_2
  L9_2 = L9_2 .. L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_2.unit
  if L8_2 then
    L8_2 = L14_1.is_premium
    L9_2 = L3_2.unit
    L9_2 = L9_2.id
    L8_2 = L8_2(L9_2)
  end
  if A2_2 == 2 then
    L9_2 = "_mirror"
    if L9_2 then
      goto lbl_82
    end
  end
  L9_2 = ""
  ::lbl_82::
  if L8_2 then
    L10_2 = "bg_panel_prem"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    if L10_2 then
      goto lbl_92
    end
  end
  L10_2 = "bg_panel_normal"
  L11_2 = L9_2
  L10_2 = L10_2 .. L11_2
  ::lbl_92::
  L12_2 = L7_2
  L11_2 = L7_2.changeWidgetSkin
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  return L3_2
end

L18_1.fill_element = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
    L5_2 = L1_1.format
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
  L5_2 = L1_1.format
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
  L5_2 = A0_2._timer
  if L5_2 then
    L5_2 = A0_2._timer
    if 0 < L5_2 then
      L4_2.visible = true
      L5_2 = A2_2.donate
      L5_2 = L5_2.localized_price
      L4_2.caption = L5_2
  end
  else
    L4_2.visible = false
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "completed"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_rewards
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L6_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A2_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.getUserString
  L7_2 = "Mirror"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 == "true"
  L6_2 = A2_2.unit
  if L6_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "descr"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L14_1.is_premium
    L9_2 = L6_2.id
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L5_1.get_legend_hero_color
      L9_2 = L9_2()
      if L9_2 then
        goto lbl_97
      end
    end
    L9_2 = ""
    ::lbl_97::
    if L8_2 then
      L10_2 = TRSTR
      L10_2 = L10_2["titan_pack.legend.name"]
      if L10_2 then
        goto lbl_105
      end
    end
    L10_2 = TRSTR
    L10_2 = L10_2["titan_pack.common.name"]
    ::lbl_105::
    L12_2 = A0_2
    L11_2 = A0_2.load_unit
    L13_2 = A1_2
    L14_2 = L6_2
    L15_2 = L5_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "unit_name"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L5_1.get_titan_name
    L13_2 = L6_2.id
    L12_2 = L12_2(L13_2)
    L11_2.caption = L12_2
    L11_2 = L9_2
    L12_2 = L10_2
    L11_2 = L11_2 .. L12_2
    L7_2.caption = L11_2
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "legend_skill"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = L8_2
    if L8_2 then
      L13_2 = A0_2
      L12_2 = A0_2.fill_legend_skill
      L14_2 = L11_2
      L15_2 = L6_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

L18_1.update_element = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A2_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/treasure/reward_empty.layout"
    L13_2 = ""
    L14_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    L11_2 = L17_1.prepear_reward_data
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L12_2 = L17_1.fill_event_reward
    L13_2 = L10_2
    L14_2 = L11_2
    L15_2 = {}
    L15_2.is_small = true
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L13_2 = L12_2.height
      L4_2 = L4_2 + L13_2
      L13_2 = L6_1.setup_button_click
      L14_2 = L10_2
      
      function L15_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = L16_1.get_reward_info
        L1_3 = L11_2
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
            L3_3 = L10_2
            L1_3(L2_3, L3_3)
          end
        end
      end
      
      L13_2(L14_2, L15_2)
    end
  end
end

L18_1.fill_rewards = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L14_1.is_premium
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
      L8_2 = L6_1.create_legend_animation
      L9_2 = A1_2
      L10_2 = A0_2.thread
      L11_2 = {}
      L11_2.scale = 0.8
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L8_2 = L6_1.create_delayed_container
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
  L14_2 = L4_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = L5_2
  L15_2.shared = true
  L16_2 = L0_1
  L17_2 = L16_2
  L16_2 = L16_2.get_animations_info
  L18_2 = L5_2
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.scale
  L16_2 = L16_2 * 0.9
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

L18_1.load_unit = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "skill_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = assert
  L5_2 = L0_1.skill_slots
  L5_2 = L5_2.by_id
  L6_2 = A2_2.id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.groups
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2.by_skill_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.skills
    L10_2 = L10_2.by_id
    L11_2 = L9_2.skill_id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2.active_type
    L12_2 = L12_1.skill_active_type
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

L18_1.fill_legend_skill = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L2_2 = L2_2[A1_2]
    L3_2 = L0_1.units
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

L18_1.on_unit_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = L0_1.titans_arena_packs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.packs
  L2_2 = L2_2[1]
  return L2_2
end

L18_1.get_pack_def = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "titans_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L4_2 = L14_1.is_premium
  L5_2 = A1_2.unit
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = 2
    if L4_2 then
      goto lbl_27
    end
  end
  L4_2 = 1
  ::lbl_27::
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    A0_2.lock_close = true
    L0_3 = L10_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = A1_2.unit
    L1_3 = L1_3.id
    L2_3 = {}
    L2_3.action = "titans_arena"
    L2_3.pack_id = L1_3
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.exec_sync_command
    L5_3 = L11_1.action_set_pack
    L6_3 = L2_3
    L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L5_3(L6_3)
    L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L6_3 = L0_3
    L5_3 = L0_3.close
    L5_3(L6_3)
    if L3_3 and L4_3 then
      L5_3 = A1_2.donate
      L5_3 = L5_3.def
      L6_3 = A0_2.root
      L7_3 = L6_3
      L6_3 = L6_3.findWidget
      L8_3 = "unit_container_"
      L9_3 = L4_2
      L8_3 = L8_3 .. L9_3
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L9_1.purchas_item_select
      L8_3 = L5_3
      L9_3 = A0_2
      L10_3 = L6_3
      L11_3 = true
      L7_3(L8_3, L9_3, L10_3, L11_3)
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.update_element
      L9_3 = L6_3
      L10_3 = A1_2
      L7_3(L8_3, L9_3, L10_3)
    end
    A0_2.lock_close = false
  end
  
  L5_2(L6_2, L7_2)
end

L18_1.on_purchase_click = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L9_1.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L6_1.drop_rewards
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L18_1.drop_rewards = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L2_2 = A0_2._units
    L1_2 = #L2_2
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_units
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L18_1.on_prev_button_MouseButtonClick = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._units
  L2_2 = #L2_2
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_units
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L18_1.on_nex_button_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pointer_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.createWidget
  L8_2 = "MaskImageWidget"
  L9_2 = "titan_cell_icon_35"
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = A1_2
  L12_2 = 0
  L13_2 = 30
  L14_2 = 30
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L12_2 = "Center"
  L11_2 = L11_2(L12_2)
  L12_2 = "hero_icon"
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A0_2._idx
  L7_2 = A4_2 ~= L7_2
  L8_2 = L15_1.fill_layout
  L9_2 = L6_2
  L10_2 = {}
  L10_2.id = A2_2
  L10_2.rank = 1
  L11_2 = {}
  L11_2.disabled = L7_2
  L11_2.mirror = A3_2
  L8_2(L9_2, L10_2, L11_2)
  L6_2.inheritsPick = false
  L6_2.needMouse = true
  if A3_2 then
    L9_2 = L6_2
    L8_2 = L6_2.findSkinWidget
    L10_2 = "hero_frame"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_1.get_legend_hero_color
    L9_2 = L9_2()
    L8_2.colour = L9_2
  end
  L8_2 = L6_1.setup_button_click
  L9_2 = L6_2
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.go_to_hero
    L2_3 = A2_2
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
  return L6_2
end

L18_1.create_titan_widget = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._units
  L1_2 = #L1_2
  L2_2 = A0_2._pointers
  if not L2_2 then
    L2_2 = {}
    A0_2._pointers = L2_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "pointer_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = 0
    L4_2 = 0
    L5_2 = 32
    L6_2 = 1
    L7_2 = L1_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L4_2 = L4_2 + 1
      L11_2 = A0_2
      L10_2 = A0_2.create_titan_widget
      L12_2 = L3_2
      L13_2 = A0_2._units
      L13_2 = L13_2[L9_2]
      L14_2 = false
      L15_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L11_2 = A0_2._pointers
      L11_2[L4_2] = L10_2
      L3_2 = L3_2 + L5_2
      L4_2 = L4_2 + 1
      L12_2 = A0_2
      L11_2 = A0_2.create_titan_widget
      L13_2 = L3_2
      L14_2 = A0_2._legend_units
      L14_2 = L14_2[L9_2]
      L15_2 = true
      L16_2 = L9_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      L10_2 = L11_2
      L11_2 = A0_2._pointers
      L11_2[L4_2] = L10_2
      L3_2 = L3_2 + L5_2
    end
    L6_2 = L3_2 - 2
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = L6_2
    L9_2 = L2_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L2_2.size = L7_2
    L7_2 = 480 - L6_2
    L7_2 = L7_2 / 2
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L7_2
    L10_2 = L2_2.top
    L8_2 = L8_2(L9_2, L10_2)
    L2_2.position = L8_2
  else
    L2_2 = 1
    L3_2 = L1_2 * 2
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = A0_2._pointers
      L6_2 = L6_2[L5_2]
      L7_2 = math
      L7_2 = L7_2.modf
      L8_2 = L5_2 * 0.5
      L8_2 = L8_2 - 0.5
      L7_2, L8_2 = L7_2(L8_2)
      L9_2 = L1_1.iif
      L10_2 = L7_2 + 1
      L11_2 = A0_2._idx
      L10_2 = L10_2 == L11_2
      L11_2 = "#ffffff"
      L12_2 = "#808080"
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L6_2.colour = L9_2
      if 0 < L8_2 then
        L11_2 = L6_2
        L10_2 = L6_2.findSkinWidget
        L12_2 = "hero_frame"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L5_1.get_legend_hero_color
        L11_2 = L11_2()
        L10_2.colour = L11_2
      end
    end
  end
end

L18_1.set_pointer = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.ifind
  L3_2 = A0_2._units
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A1_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = L1_1.ifind
    L5_2 = A0_2._legend_units
    
    function L6_2(A0_3)
      local L1_3
      L1_3 = A1_2
      L1_3 = A0_3 == L1_3
      return L1_3
    end
    
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L3_2 = L5_2
    L2_2 = L4_2
  end
  if L2_2 then
    L4_2 = A0_2._idx
    if L4_2 ~= L2_2 then
      L4_2 = A0_2._units
      L4_2 = L4_2[L2_2]
      if L4_2 then
        A0_2.lock_close = true
        A0_2._idx = L2_2
        L5_2 = A0_2
        L4_2 = A0_2.update_data
        L4_2(L5_2)
        L5_2 = A0_2
        L4_2 = A0_2.setup_units
        L4_2(L5_2)
        L5_2 = A0_2
        L4_2 = A0_2.set_pointer
        L4_2(L5_2)
        A0_2.lock_close = nil
      end
    end
  end
end

L18_1.go_to_hero = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L18_1.on_close = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    A0_2.need_close = true
  end
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L18_1.update = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "titans_arena"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - L1_2
  A0_2._timer = L3_2
end

L18_1.on_show_modal = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.popup
  if not L4_2 then
    L4_2 = L7_1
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

L18_1.show_popup = L19_1
return L18_1
