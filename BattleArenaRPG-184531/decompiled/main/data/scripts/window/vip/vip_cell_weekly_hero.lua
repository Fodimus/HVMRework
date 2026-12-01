local L0_305509, L9_305518 = require, "utils.common"
L0_305509 = L0_305509(L9_305518)
L9_305518 = require
local L9_305518, L2_305511 = L9_305518("model.constants"), "model.constants"
L2_305511 = require
local L2_305511, L3_305512 = L2_305511("model.defs"), "model.defs"
L3_305512 = require
local L3_305512, L4_305513 = L3_305512("ui.string"), "ui.string"
L4_305513 = require
local L4_305513, L5_305514 = L4_305513("ui.utils"), "ui.utils"
L5_305514 = require
local L5_305514, L6_305515 = L5_305514("ui.item_cell"), "ui.item_cell"
L6_305515 = require
local L6_305515, L7_305516 = L6_305515("model.weekly_hero"), "model.weekly_hero"
L7_305516 = require
local L7_305516, L8_305517 = L7_305516("client.context"), "client.context"
L8_305517 = L0_305509.class
local L10_305519 = require("window.vip.vip_cell")
L8_305517 = L8_305517(L10_305519, require("window.vip.vip_cell"))

function L10_305519(A0_305520)
  local L1_305521 = "weekly_hero_", A0_305520.id
  local L1_305521, L2_305522 = L1_305521 .. A0_305520.id, A0_305520.id
  return L1_305521
end

L8_305517.get_id = L10_305519

function L10_305519(A0_305523, A1_305524)
  local L2_305525, L3_305526
  L2_305525 = L8_305517.baseclass
  L2_305525 = L2_305525._init
  L3_305526 = A0_305523
  local L5_305527 = L8_305517.get_id(A1_305524)
  L2_305525(L3_305526, L5_305527, L8_305517.get_id(A1_305524))
  A0_305523.def = A1_305524
  L2_305525 = A1_305524.product
  A0_305523.product_def = L2_305525
  A0_305523.height = 150
  A0_305523.layout = "ui/vip_shop/weekly_hero_item_cell.layout"
  L2_305525 = A1_305524.product_id
  L2_305525 = L2_305525 == 0
  A0_305523.free = L2_305525
end

L8_305517._init = L10_305519

function L10_305519(A0_305528, A1_305529, A2_305530)
  local L3_305531
  L3_305531 = A1_305529.model
  L3_305531 = L3_305531.pair_chests
  L3_305531 = L3_305531[A0_305528.def.id]
  L6_305515 = A1_305529.model.user.weekly_hero
  A0_305528.available, A0_305528.disabled_reason = L3_305531:is_available_to_get_now(A2_305530)
  A0_305528.curr_taken = L3_305531:get_curr_week_taken(A2_305530)
  local L4_305532, L5_305533 = A1_305529.model.user.pvp_arena.get_current_league_level, A1_305529.model.user.pvp_arena, A2_305530
  local L4_305532, L5_305533, L6_305534 = L4_305532(L5_305533, A2_305530)
  A0_305528.chect_level = L5_305533
  L6_305534 = A0_305528.product_def
  if L6_305534 then
    L6_305534 = A1_305529.model
    L6_305534 = L6_305534.donate
    L6_305534 = L6_305534[A0_305528.product_def.id]
    A0_305528.gems_all = L6_305534:gems_all()
    local L7_305535, L8_305536 = A0_305528.update_localized_price, A0_305528, A0_305528.product_def
    L7_305535(L8_305536, A0_305528.product_def)
    local L9_305537 = A0_305528.product_def
  end
end

L8_305517.update_data = L10_305519

function L10_305519(A0_305538)
  local L1_305539
  L1_305539 = L1_305510.donate_type
  L1_305539 = L1_305539.weekly_hero
  return L1_305539
end

L8_305517.get_donate_type = L10_305519

function L10_305519(A0_305540)
  local L1_305541
  L1_305541 = A0_305540.product_def
  if L1_305541 then
    L1_305541 = A0_305540.product_def
    L1_305541 = L1_305541.gems
    if L1_305541 then
      goto lbl_9
    end
  end
  L1_305541 = 0
  ::lbl_9::
  return L1_305541
end

L8_305517.get_gems = L10_305519

function L10_305519(A0_305542, A1_305543, A2_305544)
  local L3_305545
  L3_305545 = false
  if A0_305542.product_def and A0_305542:update_localized_price(A0_305542.product_def) then
    L3_305545 = true
  end
  local L4_305546, L5_305547 = A1_305543.model.pair_chests[A0_305542.def.id].is_available_to_get_now, A1_305543.model.pair_chests[A0_305542.def.id], A2_305544
  L4_305546, L5_305547 = L4_305546(L5_305547, A2_305544)
  if L4_305546 ~= A0_305542.available or L5_305547 ~= A0_305542.disabled_reason then
    A0_305542.available = L4_305546
    A0_305542.disabled_reason = L5_305547
    L3_305545 = true
  end
  local L6_305548 = L8_305517.baseclass.update, A0_305542
  local L6_305548, L7_305549 = L3_305545 or L6_305548(A0_305542), A0_305542
  return L6_305548
end

L8_305517.update = L10_305519

function L10_305519(A0_305550)
  local L1_305551, L2_305552, L3_305553
  L1_305551 = 0
  while true do
    L2_305552 = L2_305511.vip_levels
    L2_305552 = L2_305552.by_level
    L2_305552 = L2_305552[L1_305551]
    if not L2_305552 then
      break
    end
    L3_305553 = L2_305552.free_pair_chest
    if L3_305553 then
      return L1_305551
    end
    L1_305551 = L1_305551 + 1
  end
  return L1_305551
end

L8_305517.get_free_chest_vip_level = L10_305519

function L10_305519(A0_305554)
  local L1_305555 = A0_305554.update_hot, A0_305554, A0_305554.product_def
  L1_305555(A0_305554, A0_305554.product_def and A0_305554.product_def.sale)
  L1_305555 = A0_305554.root
  local L2_305556 = L1_305555.findWidget, L1_305555, "price_tb"
  L2_305556 = L2_305556(L1_305555, "price_tb")
  local L3_305557 = L1_305555.findWidget, L1_305555, "element_bg"
  L3_305557 = L3_305557(L1_305555, "element_bg")
  local L4_305558 = L1_305555.findWidget, L1_305555, "purchase_left"
  L4_305558 = L4_305558(L1_305555, "purchase_left")
  local L5_305559 = L1_305555.findWidget, L1_305555, "chest_panel"
  L5_305559 = L5_305559(L1_305555, "chest_panel")
  L5_305559.visible = true
  L2_305556.visible = true
  L3_305557.multistate = 0
  L1_305555:findWidget("completed").visible = false
  A0_305554.root:findWidget("element_name_tb").caption = TRSTR["pair_chest." .. A0_305554.def.id .. ".name"]
  A0_305554.root:findWidget("free_tb").caption = ""
  A0_305554.root:findWidget("chest_icon").image = application.resources:GetDelayedImage("gamedata/art/purchase_icons/ng_icon_chest.nxi")
  local L6_305560 = A0_305554.root.findWidget, A0_305554.root, "item_container"
  L6_305560 = L6_305560(A0_305554.root, "item_container")
  local L9_305563 = L5_305514.fill_layout, L6_305560, L2_305511.units.by_id[L6_305515.hero_id].soul_stone, false
  L9_305563(L6_305560, L2_305511.units.by_id[L6_305515.hero_id].soul_stone, false)
  local L10_305564 = L6_305560
  L9_305563 = L7_305516.instance
  L9_305563 = L9_305563.ds
  L9_305563 = L9_305563.pair_chests
  L10_305564 = A0_305554.def
  L10_305564 = L10_305564.id
  L9_305563 = L9_305563[L10_305564]
  L10_305564 = L9_305563
  L9_305563 = L9_305563.get_quantums_configuration
  L9_305563, L10_305564 = L9_305563(L10_305564)
  A0_305554.root:findWidget("stones_count").caption = "x" .. L10_305564 * (L9_305563 - (L9_305563(L10_305564) or 0))
  A0_305554.root:findWidget("hero_count").caption = "x" .. L10_305564 * (L9_305563(L10_305564) or 0)
  if A0_305554.free then
    L1_305555:findWidget("gems_all_tb").caption = ""
    L1_305555:findWidget("vip_points_tb").caption = ""
    L2_305556.caption = TRSTR["pair_chest.free"]
    L1_305555:findWidget("free_tb").caption = L0_305509.format({
      TRSTR["weekly_hero.only_N_time"],
      count = A0_305554.def.month_count
    })
  else
    L1_305555:findWidget("gems_all_tb").caption = L3_305512.int_to_string(A0_305554.gems_all) .. TRSTR.icon_gems
    L1_305555:findWidget("vip_points_tb").caption = L0_305509.format({
      TRSTR["vip_shop.base_gems_format"],
      points = A0_305554.product_def.gems
    })
    L2_305556.caption = A0_305554.localized_price
  end
  if A0_305554.available then
    L2_305556.enabled = true
    L2_305556.visible = true
    L3_305557.multistate = A0_305554.free and 1 or 2
    L4_305558.caption = L0_305509.format({
      TRSTR["action.hero_packs.purchase_count"],
      available = A0_305554.def.month_count - A0_305554.curr_taken,
      purchased = A0_305554.curr_taken,
      total = A0_305554.def.month_count
    })
    if A0_305554.free then
      L1_305555:findWidget("notification").visible = true
    end
  else
    if A0_305554.disabled_reason == "previous_not_opened" then
      L2_305556.enabled = false
    elseif A0_305554.disabled_reason == "vip" then
      L2_305556.enabled = false
      local L15_305569, L16_305570 = L9_305563(L10_305564)
      repeat
        L4_305558.caption = L0_305509.format({
          TRSTR["chest_info.need_vip"],
          vip_level = L4_305513.format_vip(A0_305554:get_free_chest_vip_level())
        })
        do break end -- pseudo-goto
        if A0_305554.disabled_reason == "count" then
          L2_305556.visible = false
          L1_305555:findWidget("completed").visible = true
          L4_305558.caption = TRSTR["pair_chest.bought"]
        elseif A0_305554.disabled_reason == "time" then
          L2_305556.visible = false
        end
      until true
    end
    local L13_305567 = L1_305555:findWidget("notification")
    L13_305567.visible = false
  end
  L3_305557.selected = false
end

L8_305517.fill_layout = L10_305519

function L10_305519(A0_305571, A1_305572)
  if not A0_305571.available then
    if A0_305571.disabled_reason == "count" then
      A1_305572:show_card_popup(A0_305571.root, TRSTR["vip_shop.weekly_hero_purchased"])
    elseif A0_305571.disabled_reason == "vip" then
      local L7_305578 = A1_305572.show_card_popup, A1_305572, A0_305571.root, L0_305509.format, {
        TRSTR["vip_shop.month_vip"],
        vip = L4_305513.format_vip(A0_305571:get_free_chest_vip_level())
      }, TRSTR["vip_shop.month_vip"], L4_305513.format_vip
      local L9_305580, L10_305581 = A1_305572, A0_305571.root
      L7_305578(L9_305580, L10_305581, L0_305509.format({
        TRSTR["vip_shop.month_vip"],
        vip = L4_305513.format_vip(A0_305571:get_free_chest_vip_level())
      }))
    end
    return
  end
  L7_305578 = A0_305571.free
  if L7_305578 then
    L9_305580 = A1_305572
    L7_305578 = A1_305572.get_free_chest
    L10_305581 = A0_305571.def
    L10_305581 = L10_305581.id
    L7_305578(L9_305580, L10_305581, A0_305571.root)
  else
    L9_305580 = A1_305572
    L7_305578 = A1_305572.on_purchase_item
    L10_305581 = A0_305571.product_def
    L7_305578(L9_305580, L10_305581, A0_305571.root)
    local L5_305576 = A0_305571.root
  end
end

L8_305517.on_mouse_clicked = L10_305519
return L8_305517
