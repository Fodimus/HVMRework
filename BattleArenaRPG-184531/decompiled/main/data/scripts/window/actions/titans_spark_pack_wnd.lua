local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.iap"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.actions.titans_rune_pack_wnd"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L7_1
L9_1 = L9_1(L10_1)
L9_1.name = "titans_spark_pack_window"

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.action_name = "titans_spark_pack"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.titans_spark_pack.title"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["titans_rune_pack.descr"]
  L1_2.caption = L2_2
end

L9_1.on_show = L10_1
L10_1 = {}
L11_1 = "rune_pack_ornament_blue"
L12_1 = "rune_pack_ornament_purple"
L13_1 = "rune_pack_ornament_orange"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L11_1 = {}
L12_1 = "rune_pack_glow_bl"
L13_1 = "rune_pack_glow_purple"
L14_1 = "rune_pack_glow_orange"
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/actions/rune_pack/pack_spark.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "cell_root"
  L5_2 = L5_2(L6_2, L7_2)
  if A3_2 == 2 then
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = "nx_action_bg_purple"
    L6_2(L7_2, L8_2)
  elseif A3_2 == 3 then
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = "nx_action_bg_orange"
    L6_2(L7_2, L8_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "ornament"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/actions/"
  L10_2 = L10_1[A3_2]
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "benefit_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "x_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.donate
  L9_2 = L9_2.sale
  L10_2 = "x"
  L11_2 = L9_2
  L10_2 = L10_2 .. L11_2
  L8_2.caption = L10_2
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "benefit"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["newbie_offer.benefit"]
  L14_2 = L9_2 * 100
  L12_2.count = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "runes_container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = {}
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = A2_2.sale
  L14_2 = L14_2.variants
  L14_2 = L14_2.by_n_sorted
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.type
    L19_2 = L4_1.reward_type
    L19_2 = L19_2.item
    if L18_2 == L19_2 then
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L11_2
      L20_2 = {}
      L21_2 = L17_2.type
      L20_2.type = L21_2
      L21_2 = L17_2.amount
      L20_2.amount = L21_2
      L21_2 = L17_2.id
      L20_2.id = L21_2
      L18_2(L19_2, L20_2)
    else
      L18_2 = L17_2.type
      L19_2 = L4_1.reward_type
      L19_2 = L19_2.gems
      if L18_2 == L19_2 then
        L18_2 = L1_1.instance
        L18_2 = L18_2.model
        L18_2 = L18_2.user
        L19_2 = L18_2
        L18_2 = L18_2.get_vip_bonus_gems
        L20_2 = L17_2.amount
        L18_2 = L18_2(L19_2, L20_2)
        L12_2 = L18_2
      end
    end
  end
  L14_2 = L4_2
  L13_2 = L4_2.findWidget
  L15_2 = "pack_title"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L6_1.int_to_string
  L15_2 = L12_2
  L14_2 = L14_2(L15_2)
  L15_2 = TRSTR
  L15_2 = L15_2.icon_gems
  L14_2 = L14_2 .. L15_2
  L13_2.caption = L14_2
  L13_2 = nil
  L14_2 = #L11_2
  if L14_2 == 2 then
    L14_2 = {}
    L15_2 = {}
    L16_2 = 40
    L17_2 = 5
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L16_2 = {}
    L17_2 = 40
    L18_2 = 65
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2 = L14_2
  else
    L14_2 = #L11_2
    if L14_2 == 3 then
      L14_2 = {}
      L15_2 = {}
      L16_2 = 40
      L17_2 = 10
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L16_2 = {}
      L17_2 = 10
      L18_2 = 60
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L17_2 = {}
      L18_2 = 67
      L19_2 = 60
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L14_2[3] = L17_2
      L13_2 = L14_2
    else
      L14_2 = #L11_2
      if L14_2 == 4 then
        L14_2 = {}
        L15_2 = {}
        L16_2 = 9
        L17_2 = 15
        L15_2[1] = L16_2
        L15_2[2] = L17_2
        L16_2 = {}
        L17_2 = 68
        L18_2 = 15
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L17_2 = {}
        L18_2 = 9
        L19_2 = 65
        L17_2[1] = L18_2
        L17_2[2] = L19_2
        L18_2 = {}
        L19_2 = 68
        L20_2 = 65
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L14_2[3] = L17_2
        L14_2[4] = L18_2
        L13_2 = L14_2
      else
        L14_2 = #L11_2
        if L14_2 == 5 then
          L14_2 = {}
          L15_2 = {}
          L16_2 = 38
          L17_2 = 0
          L15_2[1] = L16_2
          L15_2[2] = L17_2
          L16_2 = {}
          L17_2 = 1
          L18_2 = 36
          L16_2[1] = L17_2
          L16_2[2] = L18_2
          L17_2 = {}
          L18_2 = 77
          L19_2 = 36
          L17_2[1] = L18_2
          L17_2[2] = L19_2
          L18_2 = {}
          L19_2 = 10
          L20_2 = 80
          L18_2[1] = L19_2
          L18_2[2] = L20_2
          L19_2 = {}
          L20_2 = 67
          L21_2 = 80
          L19_2[1] = L20_2
          L19_2[2] = L21_2
          L14_2[1] = L15_2
          L14_2[2] = L16_2
          L14_2[3] = L17_2
          L14_2[4] = L18_2
          L14_2[5] = L19_2
          L13_2 = L14_2
        end
      end
    end
  end
  L14_2 = next
  L15_2 = L11_2
  L14_2 = L14_2(L15_2)
  if L14_2 then
    L14_2 = ipairs
    L15_2 = L11_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = {}
      L20_2 = L13_2 or L20_2
      if L13_2 then
        L20_2 = L13_2[L17_2]
        if not L20_2 then
          L20_2 = {}
        end
        L20_2 = L20_2[1]
      end
      L19_2.x = L20_2
      L20_2 = L13_2 or L20_2
      if L13_2 then
        L20_2 = L13_2[L17_2]
        if not L20_2 then
          L20_2 = {}
        end
        L20_2 = L20_2[2]
      end
      L19_2.y = L20_2
      L20_2 = L5_1.fill_titans_spark
      L21_2 = L10_2
      L22_2 = L18_2
      L23_2 = {}
      L24_2 = A0_2.popup
      L23_2.popup = L24_2
      L24_2 = L19_2.x
      L23_2.x = L24_2
      L24_2 = L19_2.y
      L23_2.y = L24_2
      L20_2(L21_2, L22_2, L23_2)
    end
  end
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "buy_bnt"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L14_2
  L15_2 = L14_2.eventMouseButtonClick
  
  function L17_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A3_2
    L0_3(L1_3, L2_3)
  end
  
  L15_2(L16_2, L17_2)
  L15_2 = L3_1
  L16_2 = L15_2
  L15_2 = L15_2.get_localized_price
  L17_2 = A2_2.donate
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.caption = L15_2
  L17_2 = L4_2
  L16_2 = L4_2.findWidget
  L18_2 = "vip_points"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L0_1.format
  L18_2 = {}
  L19_2 = TRSTR
  L19_2 = L19_2["vip_shop.base_gems_format"]
  L20_2 = A2_2.donate
  L20_2 = L20_2.vip_points
  if not L20_2 then
    L20_2 = A2_2.donate
    L20_2 = L20_2.gems
  end
  L18_2.points = L20_2
  L18_2[1] = L19_2
  L17_2 = L17_2(L18_2)
  L16_2.caption = L17_2
  L18_2 = A0_2
  L17_2 = A0_2.update_pack_widget
  L19_2 = A3_2
  L17_2(L18_2, L19_2)
end

L9_1.load_pack_widget = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.get_locker
    L8_2 = "gems"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.get_locker
      L8_2 = "gems"
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = A1_2
      L7_2 = A1_2.findWidget
      L9_2 = "gems_container"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = {}
        L9_2 = L7_2.absolutePosition
        L9_2 = L9_2.left
        L10_2 = L7_2.size
        L10_2 = L10_2.width
        L10_2 = L10_2 / 3
        L9_2 = L9_2 + L10_2
        L10_2 = L7_2.absolutePosition
        L10_2 = L10_2.top
        L11_2 = L7_2.size
        L11_2 = L11_2.height
        L11_2 = L11_2 / 2
        L10_2 = L10_2 + L11_2
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L9_2 = A0_2.scene
        L10_2 = L9_2
        L9_2 = L9_2.drop_resource
        L11_2 = {}
        L11_2.locker = L6_2
        L12_2 = L6_2._diff
        L11_2.count = L12_2
        L11_2.start_pos = L8_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = L6_2
        L8_2 = L6_2.free
        L8_2(L9_2)
      end
    end
  end
  L6_2 = L2_1.drop_rewards
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "runes_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

L9_1.drop_rewards = L12_1
return L9_1
