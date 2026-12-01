local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "ui.modal_base"
L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
L12_1.name = "rune_pack_window"

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.items
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L2_1.quality_to_color
  L3_2 = L1_2.quality
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.quality_to_name
  L4_2 = L1_2.quality
  L3_2 = L3_2(L4_2)
  L4_2 = "#ffffff"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.rune_spark_quality
  L4_2.quality = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = "\n"
  L5_2 = TRSTR
  L5_2 = L5_2["rune_spark.descr"]
  L3_2 = L3_2 .. L4_2 .. L5_2
  return L3_2
end

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/rune_pack/rune_pack_window.layout"
  A0_2.action_name = "rune_pack"
  A0_2.time = 0
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.action_info = L2_2
  L2_2 = A0_2.action_info
  L2_2 = L2_2.active
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_time
  L2_2(L3_2)
  L2_2 = L3_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/baloon_title.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.popup = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.set_user_profile_data
  L4_2 = "rune_pack_view"
  L5_2 = A0_2.action_info
  L5_2 = L5_2.def
  L5_2 = L5_2.id
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
end

L12_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = A0_2.action_info
  L4_2 = L4_2.end_at
  if L4_2 then
    L4_2 = A0_2.action_info
    L4_2 = L4_2.end_at
    L5_2 = L1_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L3_2 = L4_2 - L5_2
  end
  if L3_2 <= 0 then
    L3_2 = 0
    A0_2.need_close = true
  end
  L4_2 = L5_1.timediff_tostring
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
end

L12_1.update_time = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.action_info = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_time
  L2_2(L3_2)
end

L12_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2.packs = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.action_info
  L2_2 = L2_2.def
  L2_2 = L2_2.packs
  L2_2 = L2_2.by_num_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.donate
    if L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2.packs
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
end

L12_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = A0_2.packs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "pack_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.load_pack_widget
      L9_2 = L6_2
      L10_2 = L5_2
      L11_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L12_1.setup_window = L14_1
L14_1 = {}
L15_1 = "rune_pack_ornament_blue"
L16_1 = "rune_pack_ornament_purple"
L17_1 = "rune_pack_ornament_orange"
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1
L15_1 = {}
L16_1 = "rune_pack_glow_bl"
L17_1 = "rune_pack_glow_purple"
L18_1 = "rune_pack_glow_orange"
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/actions/rune_pack/pack.layout"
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
  L10_2 = L14_1[A3_2]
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
  L12_2 = {}
  L13_2 = 0
  L14_2 = ipairs
  L15_2 = A2_2.sale
  L15_2 = L15_2.variants
  L15_2 = L15_2.by_n_sorted
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.type
    L20_2 = L7_1.extra_reward_type
    L20_2 = L20_2.rune_rnd
    if L19_2 == L20_2 then
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L11_2
      L21_2 = {}
      L22_2 = L18_2.type
      L21_2.type = L22_2
      L22_2 = L18_2.amount
      L21_2.amount = L22_2
      L22_2 = tonumber
      L23_2 = L18_2.tag
      L22_2 = L22_2(L23_2)
      L21_2.quality = L22_2
      L19_2(L20_2, L21_2)
    else
      L19_2 = L18_2.type
      L20_2 = L7_1.reward_type
      L20_2 = L20_2.item
      if L19_2 == L20_2 then
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L12_2
        L21_2 = {}
        L22_2 = L18_2.type
        L21_2.type = L22_2
        L22_2 = L18_2.amount
        L21_2.amount = L22_2
        L22_2 = L18_2.id
        L21_2.id = L22_2
        L19_2(L20_2, L21_2)
      else
        L19_2 = L18_2.type
        L20_2 = L7_1.reward_type
        L20_2 = L20_2.gems
        if L19_2 == L20_2 then
          L19_2 = L1_1.instance
          L19_2 = L19_2.model
          L19_2 = L19_2.user
          L20_2 = L19_2
          L19_2 = L19_2.get_vip_bonus_gems
          L21_2 = L18_2.amount
          L19_2 = L19_2(L20_2, L21_2)
          L13_2 = L19_2
        end
      end
    end
  end
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "pack_title"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L11_1.int_to_string
  L16_2 = L13_2
  L15_2 = L15_2(L16_2)
  L16_2 = TRSTR
  L16_2 = L16_2.icon_gems
  L15_2 = L15_2 .. L16_2
  L14_2.caption = L15_2
  L14_2 = nil
  L15_2 = nil
  L16_2 = #L11_2
  if L16_2 == 1 then
    L16_2 = {}
    L17_2 = {}
    L18_2 = 29
    L19_2 = 29
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L16_2[1] = L17_2
    L14_2 = L16_2
    L15_2 = 1.25
  else
    L16_2 = #L11_2
    if L16_2 == 2 then
      L16_2 = {}
      L17_2 = {}
      L18_2 = 35
      L19_2 = 0
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L18_2 = {}
      L19_2 = 35
      L20_2 = 50
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L14_2 = L16_2
    else
      L16_2 = #L11_2
      if L16_2 == 3 then
        L16_2 = {}
        L17_2 = {}
        L18_2 = 35
        L19_2 = 0
        L17_2[1] = L18_2
        L17_2[2] = L19_2
        L18_2 = {}
        L19_2 = 5
        L20_2 = 50
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        L19_2 = {}
        L20_2 = 65
        L21_2 = 50
        L19_2[1] = L20_2
        L19_2[2] = L21_2
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L16_2[3] = L19_2
        L14_2 = L16_2
      else
        L16_2 = #L11_2
        if L16_2 == 4 then
          L16_2 = {}
          L17_2 = {}
          L18_2 = 5
          L19_2 = 0
          L17_2[1] = L18_2
          L17_2[2] = L19_2
          L18_2 = {}
          L19_2 = 65
          L20_2 = 0
          L18_2[1] = L19_2
          L18_2[2] = L20_2
          L19_2 = {}
          L20_2 = 5
          L21_2 = 50
          L19_2[1] = L20_2
          L19_2[2] = L21_2
          L20_2 = {}
          L21_2 = 65
          L22_2 = 50
          L20_2[1] = L21_2
          L20_2[2] = L22_2
          L16_2[1] = L17_2
          L16_2[2] = L18_2
          L16_2[3] = L19_2
          L16_2[4] = L20_2
          L14_2 = L16_2
        end
      end
    end
  end
  L16_2 = ipairs
  L17_2 = L11_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = {}
    if L14_2 then
      L22_2 = L14_2[L19_2]
      if L22_2 then
        goto lbl_216
      end
    end
    L22_2 = {}
    L23_2 = 0
    L24_2 = 0
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    ::lbl_216::
    L22_2 = L22_2[1]
    L21_2.x = L22_2
    if L14_2 then
      L22_2 = L14_2[L19_2]
      if L22_2 then
        goto lbl_227
      end
    end
    L22_2 = {}
    L23_2 = 0
    L24_2 = 0
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    ::lbl_227::
    L22_2 = L22_2[2]
    L21_2.y = L22_2
    if A3_2 == 3 then
      L22_2 = {}
      L22_2.w = 62
      L22_2.h = 62
      if L22_2 then
        goto lbl_239
      end
    end
    L22_2 = {}
    L22_2.w = 138
    L22_2.h = 96
    ::lbl_239::
    L23_2 = L8_1.create_image_widget
    L24_2 = L5_2
    L25_2 = L22_2
    L23_2 = L23_2(L24_2, L25_2)
    if A3_2 == 3 then
      L24_2 = MyGUI
      L24_2 = L24_2.IntPoint
      L25_2 = L21_2.x
      L26_2 = L21_2.y
      L26_2 = L26_2 + 38
      L24_2 = L24_2(L25_2, L26_2)
      if L24_2 then
        goto lbl_259
      end
    end
    L24_2 = MyGUI
    L24_2 = L24_2.IntPoint
    L25_2 = L21_2.x
    L25_2 = L25_2 - 38
    L26_2 = L21_2.y
    L24_2 = L24_2(L25_2, L26_2)
    ::lbl_259::
    L23_2.position = L24_2
    L24_2 = application
    L24_2 = L24_2.resources
    L25_2 = L24_2
    L24_2 = L24_2.GetDelayedImage
    L26_2 = "gamedata/art/actions/"
    L27_2 = L15_1[A3_2]
    L28_2 = ".nxi"
    L26_2 = L26_2 .. L27_2 .. L28_2
    L24_2 = L24_2(L25_2, L26_2)
    L23_2.image = L24_2
    L24_2 = L8_1.fill_rune_rnd
    L25_2 = L10_2
    L26_2 = L20_2
    L27_2 = {}
    L28_2 = A0_2.popup
    L27_2.popup = L28_2
    L28_2 = L21_2.x
    L27_2.x = L28_2
    L28_2 = L21_2.y
    L27_2.y = L28_2
    L27_2.glare = true
    L27_2.scale = L15_2
    L24_2(L25_2, L26_2, L27_2)
  end
  L17_2 = L4_2
  L16_2 = L4_2.findWidget
  L18_2 = "items_container"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L16_2.width
  L18_2 = 30
  L19_2 = math
  L19_2 = L19_2.ceil
  L20_2 = #L12_2
  L20_2 = L20_2 * L18_2
  L20_2 = L17_2 - L20_2
  L20_2 = L20_2 / 2
  L19_2 = L19_2(L20_2)
  L20_2 = next
  L21_2 = L12_2
  L20_2 = L20_2(L21_2)
  if L20_2 then
    L20_2 = L8_1.fill_mixed
    L21_2 = L16_2
    L22_2 = L12_2
    L23_2 = {}
    L24_2 = A0_2.popup
    L23_2.popup = L24_2
    L23_2.x = L19_2
    L23_2.step = L18_2
    L23_2.dnt_destroy = true
    L24_2 = L13_1
    L23_2.get_popup_text = L24_2
    L20_2(L21_2, L22_2, L23_2)
  end
  L21_2 = L4_2
  L20_2 = L4_2.findWidget
  L22_2 = "buy_bnt"
  L20_2 = L20_2(L21_2, L22_2)
  L22_2 = L20_2
  L21_2 = L20_2.eventMouseButtonClick
  
  function L23_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A3_2
    L0_3(L1_3, L2_3)
  end
  
  L21_2(L22_2, L23_2)
  L21_2 = L6_1
  L22_2 = L21_2
  L21_2 = L21_2.get_localized_price
  L23_2 = A2_2.donate
  L21_2 = L21_2(L22_2, L23_2)
  L20_2.caption = L21_2
  L23_2 = L4_2
  L22_2 = L4_2.findWidget
  L24_2 = "vip_points"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = L0_1.format
  L24_2 = {}
  L25_2 = TRSTR
  L25_2 = L25_2["vip_shop.base_gems_format"]
  L26_2 = A2_2.donate
  L26_2 = L26_2.vip_points
  if not L26_2 then
    L26_2 = A2_2.donate
    L26_2 = L26_2.gems
  end
  L24_2.points = L26_2
  L24_2[1] = L25_2
  L23_2 = L23_2(L24_2)
  L22_2.caption = L23_2
  L24_2 = A0_2
  L23_2 = A0_2.update_pack_widget
  L25_2 = A3_2
  L23_2(L24_2, L25_2)
end

L12_1.load_pack_widget = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.packs
  L2_2 = L2_2[A1_2]
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pack_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "cell_root"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "buy_bnt"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "buyed"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_2.model
  L9_2 = L9_2.actions
  L9_2 = L9_2.rune_pack
  L10_2 = L9_2
  L9_2 = L9_2.pack_is_available
  L11_2 = L2_2.donate
  L11_2 = L11_2.id
  L12_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L7_2.visible = L9_2
  L10_2 = L7_2.visible
  L10_2 = not L10_2
  L8_2.visible = L10_2
end

L12_1.update_pack_widget = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 <= L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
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

L12_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.packs
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    return
  end
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = A0_2.action_name
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    return
  end
  L6_2 = L2_2.donate
  L6_2 = L6_2.id
  L7_2 = L3_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.rune_pack
  L8_2 = L7_2
  L7_2 = L7_2.pack_is_available
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2.lock_close = true
    L0_3 = L2_2.donate
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "pack_"
    L4_3 = A1_2
    L3_3 = L3_3 .. L4_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L9_1.purchas_item_select
    L3_3 = L0_3
    L4_3 = A0_2
    L5_3 = L1_3
    L6_3 = true
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_pack_widget
    L4_3 = A1_2
    L2_3(L3_3, L4_3)
    A0_2.lock_close = false
  end
  
  L7_2(L8_2, L9_2)
end

L12_1.on_purchase_click = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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
  L6_2 = L4_1.drop_rewards
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "items_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
  L6_2 = require
  L7_2 = "window.rune.random_rune_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L8_2 = A5_2.drop_rune_rnd
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
end

L12_1.drop_rewards = L16_1
return L12_1
