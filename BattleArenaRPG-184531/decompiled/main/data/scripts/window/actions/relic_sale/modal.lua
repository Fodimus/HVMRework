local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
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
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.time"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.relic_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.string"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.actions.relic_sale.pick_tag_popup"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.season_battle.reward_popup"
L16_1 = L16_1(L17_1)
L17_1 = L1_1.class
L18_1 = L2_1
L17_1 = L17_1(L18_1)
L17_1.name = "relic_sale_wnd"
L18_1 = 3
L19_1 = {}
L20_1 = "elf"
L21_1 = "robot"
L22_1 = "unholy"
L23_1 = "dwarf"
L24_1 = "ordu"
L25_1 = "sea_guards"
L26_1 = "beast"
L27_1 = "hunter"
L28_1 = "light"
L29_1 = "fly"
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1
L19_1[5] = L24_1
L19_1[6] = L25_1
L19_1[7] = L26_1
L19_1[8] = L27_1
L19_1[9] = L28_1
L19_1[10] = L29_1
L20_1 = nil
L21_1 = {}
L21_1.defoult = "cell_gold_frame_w_sh_purp"
L22_1 = {}
L22_1.defoult = "defoult"
L23_1 = {}
L23_1.defoult = "defoult"
L24_1 = {}
L24_1.defoult = "defoult"

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/relic_sale/window.layout"
  L1_2 = {}
  A0_2._item_widgets = L1_2
  A0_2._time = 1
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
end

L17_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.relic_sale
  L4_2 = A0_2
  L3_2 = A0_2.get_packs_data
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._all_packs = L3_2
  L3_2 = {}
  A0_2._packs = L3_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2._all_packs
  L4_2 = #L4_2
  L5_2 = L18_1
  L4_2 = L4_2 / L5_2
  L3_2 = L3_2(L4_2)
  A0_2._lists = L3_2
  A0_2._idx = 1
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.postfix
  A0_2.postfix = L4_2
  L4_2 = L3_2.def
  L4_2 = L4_2.skin
  A0_2.skin = L4_2
  A0_2.action = L3_2
end

L17_1.set_data = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.relic_sale
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.def
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2.packs_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L0_1.relic_sale_packs
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L12_2 = nil
    L13_2 = nil
    L14_2 = ipairs
    L15_2 = L11_2.variants
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.type
      L20_2 = L10_1.reward_type
      L20_2 = L20_2.relic
      if L19_2 == L20_2 then
        L12_2 = "relic"
        L13_2 = L19_1[1]
        break
      end
    end
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = {}
    L16_2.type = L12_2
    L16_2.def = L11_2
    L16_2.tag = L13_2
    L14_2(L15_2, L16_2)
  end
  return L5_2
end

L17_1.get_packs_data = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = A0_2._all_packs
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.type
  if L4_2 == "relic" then
    L4_2 = L3_2.type
    L2_2.type = L4_2
    L4_2 = L3_2.def
    L2_2.def = L4_2
    L4_2 = L3_2.tag
    L2_2.tag = L4_2
    L4_2 = ipairs
    L5_2 = L3_2.def
    L5_2 = L5_2.variants
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.type
      L10_2 = L10_1.reward_type
      L10_2 = L10_2.relic
      if L9_2 == L10_2 then
        L9_2 = L0_1.relics
        L9_2 = L9_2.by_id
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L2_2.relic_def = L9_2
      end
    end
  end
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "relic_sale"
  L6_2 = L2_2.type
  L7_2 = L2_2.def
  L4_2(L5_2, L6_2, L7_2)
  return L2_2
end

L17_1.fill_pack_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._packs
  L2_2 = A0_2._idx
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = {}
    L1_2 = L2_2
    L2_2 = A0_2._idx
    L2_2 = L2_2 - 1
    L3_2 = L18_1
    L2_2 = L2_2 * L3_2
    L2_2 = L2_2 + 1
    L3_2 = A0_2._idx
    L4_2 = L18_1
    L3_2 = L3_2 * L4_2
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L1_2
      L9_2 = A0_2
      L8_2 = A0_2.fill_pack_data
      L10_2 = L5_2
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L2_2 = A0_2._packs
    L3_2 = A0_2._idx
    L2_2[L3_2] = L1_2
  end
  A0_2.data = L1_2
end

L17_1.update_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "action_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "relic_sale.title_"
  L4_2 = A0_2.postfix
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.skin
  L2_2 = L22_1[L2_2]
  if not L2_2 then
    L2_2 = ""
  end
  L3_2 = "shared/gamedata/art/actions/bg/relic_sale_"
  L4_2 = L2_2
  L3_2 = L3_2 .. L4_2
  L4_2 = application
  L4_2 = L4_2.background_file
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L1_2.background = L4_2
  L4_2 = A0_2.skin
  L4_2 = L23_1[L4_2]
  if not L4_2 then
    L4_2 = ""
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "tape"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/actions/relic_sale_tape_"
  L9_2 = L4_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = L16_1
  L6_2 = A0_2.root
  L7_2 = "relic_sale"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.relic_popup = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_packs
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_pointer
  L5_2(L6_2)
end

L17_1.on_show = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L18_1
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2._item_widgets
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L5_2 = MyGUI
      L5_2 = L5_2.Gui
      L5_2 = L5_2.getInstancePtr
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.destroyWidget
      L7_2 = A0_2._item_widgets
      L7_2 = L7_2[L4_2]
      L5_2(L6_2, L7_2)
      L5_2 = A0_2._item_widgets
      L5_2[L4_2] = nil
    end
  end
  L1_2 = 1
  L2_2 = L18_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.data
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "pack_"
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = MyGUI
      L7_2 = L7_2.LayoutManager
      L7_2 = L7_2.getInstancePtr
      L7_2 = L7_2()
      L8_2 = L7_2
      L7_2 = L7_2.loadLayout
      L9_2 = "ui/actions/relic_sale/"
      L10_2 = L5_2.type
      L11_2 = "_pack.layout"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = ""
      L11_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L7_2[1]
      L8_2 = A0_2._item_widgets
      L8_2[L4_2] = L7_2
      L8_2 = "fill_pack_type_"
      L9_2 = L5_2.type
      L8_2 = L8_2 .. L9_2
      L8_2 = A0_2[L8_2]
      L9_2 = A0_2
      L10_2 = L4_2
      L11_2 = L5_2
      L12_2 = L7_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L17_1.setup_packs = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2.skin
  L4_2 = L21_1[L4_2]
  if L4_2 then
    L6_2 = A3_2
    L5_2 = A3_2.findWidget
    L7_2 = "pack_frame"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.changeWidgetSkin
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
  L5_2 = A0_2.skin
  L5_2 = L24_1[L5_2]
  if not L5_2 then
    L5_2 = ""
  end
  L7_2 = A3_2
  L6_2 = A3_2.findWidget
  L8_2 = "glow"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/actions/relic_sale_glow_"
  L10_2 = L5_2
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L7_2 = A3_2
  L6_2 = A3_2.findWidget
  L8_2 = "relic_name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.get_relic_name
  L8_2 = A2_2.relic_def
  L8_2 = L8_2.id
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = L4_1.quality_to_color
  L7_2 = A2_2.relic_def
  L7_2 = L7_2.quality
  L6_2 = L6_2(L7_2)
  L8_2 = A3_2
  L7_2 = A3_2.findWidget
  L9_2 = "hot"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.def
  L8_2 = L8_2.donate
  L8_2 = L8_2.sale
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "hot_count"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "x"
  L11_2 = L8_2
  L10_2 = L10_2 .. L11_2
  L9_2.caption = L10_2
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "hot_descr"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L1_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["newbie_offer.benefit"]
  L13_2 = L8_2 * 100
  L11_2.count = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L10_2 = A3_2
  L9_2 = A3_2.findWidget
  L11_2 = "buy"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = true
  L10_2 = L6_1
  L11_2 = L10_2
  L10_2 = L10_2.get_localized_price
  L12_2 = A2_2.def
  L12_2 = L12_2.donate
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.caption = L10_2
  L11_2 = A3_2
  L10_2 = A3_2.findWidget
  L12_2 = "vip_points"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L1_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["vip_shop.base_gems_format"]
  L14_2 = A2_2.def
  L14_2 = L14_2.donate
  L14_2 = L14_2.vip_points
  L12_2.points = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L10_2 = L5_1.setup_button_click
  L11_2 = L9_2
  
  function L12_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = A3_2
  L10_2 = A3_2.findWidget
  L12_2 = "pack_base"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L5_1.setup_button_click
  L12_2 = L10_2
  
  function L13_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = A3_2
  L11_2 = A3_2.findWidget
  L13_2 = "tag_bg"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = application
  L12_2 = L12_2.resources
  L13_2 = L12_2
  L12_2 = L12_2.GetDelayedImage
  L14_2 = "gamedata/art/relic_sale/relic_sale_bg_tags.nxi"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.image = L12_2
  L12_2 = A3_2
  L11_2 = A3_2.findWidget
  L13_2 = "tag_swap"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = application
  L12_2 = L12_2.resources
  L13_2 = L12_2
  L12_2 = L12_2.GetDelayedImage
  L14_2 = "gamedata/art/relic_sale/relic_sale_icon_change.nxi"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.image = L12_2
  L11_2 = L5_1.setup_button_click
  L13_2 = A3_2
  L12_2 = A3_2.findWidget
  L14_2 = "tag_cell"
  L12_2 = L12_2(L13_2, L14_2)
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_pick_tag_popup
    L2_3 = A1_2
    L3_3 = A2_2
    L4_3 = A3_2
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.update_pack_type_relic
  L13_2 = A1_2
  L14_2 = A2_2
  L15_2 = A3_2
  L11_2(L12_2, L13_2, L14_2, L15_2)
end

L17_1.fill_pack_type_relic = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L15_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.tag
    if L1_3 then
      L1_3 = L0_3.tag
      A2_2.tag = L1_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_pack_type_relic
      L3_3 = A1_2
      L4_3 = A2_2
      L5_3 = A3_2
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L17_1.show_pick_tag_popup = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.relic_sale
  L5_2 = ipairs
  L6_2 = A2_2.def
  L6_2 = L6_2.variants
  L6_2 = L6_2.by_n_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L10_1.reward_type
    L11_2 = L11_2.relic
    if L10_2 == L11_2 then
      L10_2 = MyGUI
      L10_2 = L10_2.LayoutManager
      L10_2 = L10_2.getInstancePtr
      L10_2 = L10_2()
      L11_2 = L10_2
      L10_2 = L10_2.loadLayout
      L12_2 = "ui/chests/big_relic_cell.layout"
      L13_2 = ""
      L15_2 = A3_2
      L14_2 = A3_2.findWidget
      L16_2 = "relic_cell"
      L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      L10_2 = L10_2[1]
      L11_2 = L13_1.fill_layout
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = A2_2.relic_def
      L14_2 = L14_2.id
      L13_2.id = L14_2
      L14_2 = A2_2.tag
      L13_2.tag = L14_2
      L11_2(L12_2, L13_2)
      L12_2 = A3_2
      L11_2 = A3_2.findWidget
      L13_2 = "tag_image"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = images
      L12_2 = L12_2.icons
      L12_2 = L12_2.tags
      L13_2 = A2_2.tag
      L12_2 = L12_2[L13_2]
      L11_2.image = L12_2
      L11_2 = L5_1.setup_button_click
      L12_2 = L10_2
      
      function L13_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = {}
        L1_3 = L4_1.get_relic_name
        L2_3 = A2_2.relic_def
        L2_3 = L2_3.id
        L1_3 = L1_3(L2_3)
        L0_3.title = L1_3
        L0_3.color = "#efd955"
        L1_3 = L4_1.get_relic_descr
        L2_3 = A2_2.relic_def
        L2_3 = L2_3.id
        L3_3 = nil
        L1_3 = L1_3(L2_3, L3_3)
        L0_3.description = L1_3
        L1_3 = A0_2.relic_popup
        L2_3 = L1_3
        L1_3 = L1_3.update_info
        L3_3 = L0_3
        L1_3(L2_3, L3_3)
        L1_3 = A0_2.relic_popup
        L1_3 = L1_3.root
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = L10_2
        L1_3(L2_3, L3_3)
      end
      
      L11_2(L12_2, L13_2)
    else
      L10_2 = L9_2.type
      L11_2 = L10_1.reward_type
      L11_2 = L11_2.gems
      if L10_2 == L11_2 then
        L11_2 = L4_2
        L10_2 = L4_2.get_vip_bonus_gems
        L12_2 = L9_2.amount
        L10_2 = L10_2(L11_2, L12_2)
        L12_2 = A3_2
        L11_2 = A3_2.findWidget
        L13_2 = "gems_all_tb"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L14_1.int_to_string
        L13_2 = L10_2
        L12_2 = L12_2(L13_2)
        L13_2 = TRSTR
        L13_2 = L13_2.icon_gems
        L12_2 = L12_2 .. L13_2
        L11_2.caption = L12_2
      end
    end
  end
end

L17_1.update_pack_type_relic = L25_1

function L25_1(A0_2, A1_2)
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
  L5_2 = "relic_sale"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.data
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    A0_2.lock_close = true
    L0_3 = L8_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L2_3 = L4_2.def
    L2_3 = L2_3.id
    L1_3.pack_id = L2_3
    L2_3 = L4_2.tag
    L1_3.tag = L2_3
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L9_1.relic_sale_rewards_set
    L5_3 = L1_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    if L2_3 and L3_3 then
      L4_3 = L4_2.def
      L4_3 = L4_3.donate
      L5_3 = A0_2._item_widgets
      L6_3 = A1_2
      L5_3 = L5_3[L6_3]
      L6_3 = L7_1.purchas_item_select
      L7_3 = L4_3
      L8_3 = A0_2
      L9_3 = L5_3
      L10_3 = true
      L6_3(L7_3, L8_3, L9_3, L10_3)
      L6_3 = "update_pack_type_"
      L7_3 = L4_2.type
      L6_3 = L6_3 .. L7_3
      L6_3 = A0_2[L6_3]
      L7_3 = A0_2
      L8_3 = A1_2
      L9_3 = L4_2
      L10_3 = L5_3
      L6_3(L7_3, L8_3, L9_3, L10_3)
    end
    A0_2.lock_close = false
  end
  
  L5_2(L6_2, L7_2)
end

L17_1.on_purchase_click = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "relic_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.drop_rewards
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "gems_all_tb"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A2_2
    L6_2 = A2_2.get_locker
    L8_2 = "gems"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = {}
      L8_2 = L5_2.absolutePosition
      L8_2 = L8_2.left
      L9_2 = L5_2.size
      L9_2 = L9_2.width
      L9_2 = L9_2 / 2
      L8_2 = L8_2 + L9_2
      L9_2 = L5_2.absolutePosition
      L9_2 = L9_2.top
      L10_2 = L5_2.size
      L10_2 = L10_2.height
      L10_2 = L10_2 / 2
      L9_2 = L9_2 + L10_2
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L8_2 = {}
      L8_2.locker = L6_2
      L8_2.start_pos = L7_2
      L10_2 = L6_2
      L9_2 = L6_2.get_diff
      L9_2 = L9_2(L10_2)
      L8_2.count = L9_2
      L9_2 = A0_2.scene
      L10_2 = L9_2
      L9_2 = L9_2.drop_resource
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L9_2 = ui_event_sound
      L10_2 = "purchase_crystall"
      L9_2(L10_2)
      L10_2 = A2_2
      L9_2 = A2_2.remove_locker
      L11_2 = L6_2
      L9_2(L10_2, L11_2)
    end
  end
end

L17_1.drop_rewards = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    L1_2 = A0_2._lists
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_packs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L17_1.on_prev_button_MouseButtonClick = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.lock_close
  if L1_2 then
    return
  end
  A0_2.lock_close = true
  L1_2 = A0_2._idx
  L1_2 = L1_2 + 1
  L2_2 = A0_2._lists
  if L1_2 > L2_2 then
    L1_2 = 1
  end
  A0_2._idx = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_packs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  A0_2.lock_close = nil
end

L17_1.on_nex_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._pointers
  if not L1_2 then
    L1_2 = {}
    A0_2._pointers = L1_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "pointer_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = 0
    L3_2 = 18
    L4_2 = 1
    L5_2 = A0_2._lists
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = L1_2
      L8_2 = L1_2.createWidget
      L10_2 = "MultistateWidget"
      L11_2 = "nx_hero_select_pointers"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = L7_2 - 1
      L13_2 = L13_2 * L3_2
      L13_2 = L2_2 + L13_2
      L14_2 = 0
      L15_2 = 8
      L16_2 = 8
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = "Center"
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = A0_2._idx
      if L7_2 == L9_2 then
        L9_2 = 0
        if L9_2 then
          goto lbl_41
        end
      end
      L9_2 = 1
      ::lbl_41::
      L8_2.multistate = L9_2
      L9_2 = A0_2._pointers
      L9_2[L7_2] = L8_2
    end
    L4_2 = A0_2._lists
    L4_2 = L3_2 * L4_2
    L4_2 = L4_2 - 10
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2
    L7_2 = L1_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L1_2.size = L5_2
    L5_2 = 480 - L4_2
    L5_2 = L5_2 / 2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L1_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.position = L6_2
  else
    L1_2 = 1
    L2_2 = A0_2._lists
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2._pointers
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2._idx
      if L4_2 == L6_2 then
        L6_2 = 0
        if L6_2 then
          goto lbl_76
        end
      end
      L6_2 = 1
      ::lbl_76::
      L5_2.multistate = L6_2
    end
  end
end

L17_1.set_pointer = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.relic_popup
  if L1_2 then
    L1_2 = A0_2.relic_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L17_1.on_close = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L17_1.on_close_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    if L4_2 < 0 then
      A0_2._need_close = true
      L4_2 = 0
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L12_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L17_1.update = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L17_1.baseclass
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
  L4_2 = "relic_sale"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
end

L17_1.on_show_modal = L25_1
return L17_1
