local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "window.guild.events.base"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.name = "expedition_shop"

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2._layout = "ui/guild/expedition_shop_event.layout"
  A0_2._shop_id = A2_2
  A0_2._parent = A3_2
  L4_2 = L7_1.name
  L5_2 = A2_2
  L4_2 = L4_2 .. L5_2
  A0_2.name = L4_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L4_1.instance
  L3_2 = L3_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.is_my_guild
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L4_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.foreach_shop
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L3_1.get_shop
    L10_2 = L3_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2.category
    if L10_2 == "expedition" then
      L11_2 = L9_2
      L10_2 = L9_2.is_exist
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.need_remove
        L12_2 = L4_2
        L10_2 = L10_2(L11_2, L12_2)
        if not L10_2 then
          L11_2 = L9_2
          L10_2 = L9_2.get_id
          L10_2 = L10_2(L11_2)
          L11_2 = L7_1.name
          L12_2 = L10_2
          L11_2 = L11_2 .. L12_2
          L13_2 = A1_2
          L12_2 = A1_2.has_cell
          L14_2 = L11_2
          L12_2 = L12_2(L13_2, L14_2)
          if not L12_2 then
            L12_2 = L10_2
            L13_2 = true
            return L12_2, L13_2
          end
        end
      end
    end
  end
  L5_2 = false
  return L5_2
end

L7_1.need_create = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "events_list"
  return L2_2(L3_2, L4_2)
end

L7_1.get_container = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.load_ui
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = require
    L1_3 = "window.shop.shop_base_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3.get_market_modal
    L1_3 = "expedition"
    L2_3 = A0_2._shop_id
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2._shop_id
    L2_3 = A2_2.model
    L2_3 = L2_3.expedition
    L2_3 = L2_3.info
    L2_3 = L2_3.last_id
    if L1_3 == L2_3 then
      L1_3 = L6_1
      L2_3 = L1_3
      L1_3 = L1_3.present
      L3_3 = "GuildExpeditionScene"
      L1_3(L2_3, L3_3)
    else
      L1_3 = A0_2._parent
      if L1_3 then
        L1_3 = A0_2._parent
        L1_3 = L1_3.popup
        if L1_3 then
          L1_3 = A0_2._parent
          L1_3 = L1_3.popup
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = A0_3
          L4_3 = TRSTR
          L4_3 = L4_3["guild_expedition.shop_event.raid_expired"]
          L1_3(L2_3, L3_3, L4_3)
        end
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L7_1.load_ui = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.shop_expedition
  L4_2 = A0_2._shop_id
  L3_2 = L3_2[L4_2]
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.lost_time
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 <= 0 then
    L6_2 = false
    return L6_2
  end
  L6_2 = L5_1.fill_layout
  L7_2 = A0_2._layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_best_item
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "header"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["guild_expedition.shop_event.header"]
  L10_2 = tostring
  L11_2 = L3_2.config
  L11_2 = L11_2.level
  L10_2 = L10_2(L11_2)
  L8_2.level = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "button"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._shop_id
  L8_2 = A1_2.model
  L8_2 = L8_2.expedition
  L8_2 = L8_2.info
  L8_2 = L8_2.last_id
  L7_2 = L7_2 == L8_2
  L6_2.visible = L7_2
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timeout"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L7_2 = L7_2["shop.lost_time"]
  L8_2 = L1_1.timediff_tostring
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "shop"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "notification"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.need_refresh
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = L7_2
  L6_2 = true
  return L6_2
end

L7_1.update_data = L8_1
return L7_1
