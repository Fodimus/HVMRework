local L0_305269, L8_305277 = require, "utils.common"
L0_305269 = L0_305269(L8_305277)
L8_305277 = require
local L8_305277, L2_305271 = L8_305277("model.constants"), "model.constants"
L2_305271 = require
local L2_305271, L3_305272 = L2_305271("model.defs"), "model.defs"
L3_305272 = require
local L3_305272, L4_305273 = L3_305272("ui.string"), "ui.string"
L4_305273 = require
local L4_305273, L5_305274 = L4_305273("ui.utils"), "ui.utils"
L5_305274 = require
local L5_305274, L6_305275 = L5_305274("client.context"), "client.context"
L6_305275 = require
local L6_305275, L7_305276 = L6_305275("ui.anim.money_get"), "ui.anim.money_get"
L7_305276 = L0_305269.class
local L9_305278 = require("window.vip.vip_cell")
L7_305276 = L7_305276(L9_305278, require("window.vip.vip_cell"))

function L9_305278(A0_305279)
  local L1_305280 = "month_", A0_305279.id
  local L1_305280, L2_305281 = L1_305280 .. A0_305279.id, A0_305279.id
  return L1_305280
end

L7_305276.get_id = L9_305278

function L9_305278(A0_305282, A1_305283)
  local L2_305284, L3_305285
  L2_305284 = L7_305276.baseclass
  L2_305284 = L2_305284._init
  L3_305285 = A0_305282
  local L5_305286 = L7_305276.get_id(A1_305283)
  L2_305284(L3_305285, L5_305286, L7_305276.get_id(A1_305283))
  A0_305282.def = A1_305283
  L2_305284 = A1_305283.product
  A0_305282.product_def = L2_305284
  A0_305282.height = 150
  A0_305282.layout = "ui/vip_shop/month_item_cell.layout"
  L2_305284 = A1_305283.product_id
  L2_305284 = L2_305284 == 0
  A0_305282.free = L2_305284
end

L7_305276._init = L9_305278

function L9_305278(A0_305287, A1_305288, A2_305289)
  local L3_305290
  L3_305290 = A1_305288.model
  L3_305290 = L3_305290.pair_chests
  L3_305290 = L3_305290[A0_305287.def.id]
  A0_305287.available, A0_305287.disabled_reason = L3_305290:is_available_to_get_now(A2_305289)
  A0_305287.curr_taken = L3_305290:get_curr_month_taken(A2_305289)
  local L4_305291, L5_305292 = A1_305288.model.user.pvp_arena.get_current_league_level, A1_305288.model.user.pvp_arena, A2_305289
  local L4_305291, L5_305292, L6_305293 = L4_305291(L5_305292, A2_305289)
  A0_305287.chect_level = L5_305292
  L6_305293 = A0_305287.product_def
  if L6_305293 then
    L6_305293 = A1_305288.model
    L6_305293 = L6_305293.donate
    L6_305293 = L6_305293[A0_305287.product_def.id]
    A0_305287.gems_all = L6_305293:gems_all()
    local L7_305294, L8_305295 = A0_305287.update_localized_price, A0_305287, A0_305287.product_def
    L7_305294(L8_305295, A0_305287.product_def)
    local L9_305296 = A0_305287.product_def
  end
end

L7_305276.update_data = L9_305278

function L9_305278(A0_305297)
  local L1_305298
  L1_305298 = L1_305270.donate_type
  L1_305298 = L1_305298.month
  return L1_305298
end

L7_305276.get_donate_type = L9_305278

function L9_305278(A0_305299)
  local L1_305300
  L1_305300 = A0_305299.product_def
  if L1_305300 then
    L1_305300 = A0_305299.product_def
    L1_305300 = L1_305300.gems
    if L1_305300 then
      goto lbl_9
    end
  end
  L1_305300 = 0
  ::lbl_9::
  return L1_305300
end

L7_305276.get_gems = L9_305278

function L9_305278(A0_305301, A1_305302, A2_305303)
  local L3_305304
  L3_305304 = false
  if not A0_305301._lock_update then
    if A0_305301.product_def and A0_305301:update_localized_price(A0_305301.product_def) then
      L3_305304 = true
    end
    local L6_305307 = A1_305302.model.pair_chests[A0_305301.def.id]:is_available_to_get_now(A2_305303)
    if A1_305302.model.pair_chests[A0_305301.def.id]:is_available_to_get_now(A2_305303) ~= A0_305301.available or A1_305302.model.pair_chests[A0_305301.def.id]:is_available_to_get_now(A2_305303) ~= A0_305301.disabled_reason then
      A0_305301.disabled_reason, A0_305301.available = A1_305302.model.pair_chests[A0_305301.def.id]:is_available_to_get_now(A2_305303)
      L3_305304 = true
    end
  end
  L6_305307 = L7_305276.baseclass
  L6_305307 = L6_305307.update
  local L6_305307, L5_305306 = L3_305304 or L6_305307(A0_305301), A0_305301
  return L6_305307
end

L7_305276.update = L9_305278

function L9_305278(A0_305308)
  local L1_305309, L2_305310, L3_305311
  L1_305309 = 0
  while true do
    L2_305310 = L2_305271.vip_levels
    L2_305310 = L2_305310.by_level
    L2_305310 = L2_305310[L1_305309]
    if not L2_305310 then
      break
    end
    L3_305311 = L2_305310.free_pair_chest
    if L3_305311 then
      return L1_305309
    end
    L1_305309 = L1_305309 + 1
  end
  return L1_305309
end

L7_305276.get_free_chest_vip_level = L9_305278

function L9_305278(A0_305312)
  local L1_305313 = A0_305312.update_hot, A0_305312, A0_305312.product_def
  L1_305313(A0_305312, A0_305312.product_def and A0_305312.product_def.sale)
  L1_305313 = A0_305312.root
  local L2_305314 = L1_305313.findWidget, L1_305313, "price_tb"
  L2_305314 = L2_305314(L1_305313, "price_tb")
  local L3_305315 = L1_305313.findWidget, L1_305313, "element_bg"
  L3_305315 = L3_305315(L1_305313, "element_bg")
  local L4_305316 = L1_305313.findWidget, L1_305313, "purchase_left"
  L4_305316 = L4_305316(L1_305313, "purchase_left")
  local L5_305317 = L1_305313.findWidget, L1_305313, "free_purchase_left"
  L5_305317 = L5_305317(L1_305313, "free_purchase_left")
  local L6_305318 = L1_305313.findWidget, L1_305313, "chest_panel"
  L6_305318 = L6_305318(L1_305313, "chest_panel")
  L6_305318.visible = true
  L2_305314.visible = true
  L3_305315.multistate = 0
  A0_305312.root:findWidget("element_name_tb").caption = TRSTR["pair_chest." .. A0_305312.def.id .. ".name"]
  A0_305312.root:findWidget("free_tb").caption = ""
  local L9_305321 = A0_305312.root:findWidget("chest_icon"), application.resources.GetDelayedImage, application.resources, "gamedata/art/purchase_icons/ng_icon_chest.nxi"
  L9_305321.image = application.resources:GetDelayedImage("gamedata/art/purchase_icons/ng_icon_chest.nxi")
  L9_305321 = L5_305274.instance
  L9_305321 = L9_305321.ds
  L9_305321 = L9_305321.pair_chests
  L9_305321 = L9_305321[A0_305312.def.id]
  L9_305321 = L9_305321.get_quantums_configuration
  local L9_305321, L8_305320 = L9_305321(L9_305321)
  A0_305312.root:findWidget("stones_count").caption = "x" .. L8_305320 * L9_305321
  A0_305312.root:findWidget("pairs_count").caption = "x" .. L9_305321
  if A0_305312.free then
    L1_305313:findWidget("gems_all_tb").caption = ""
    L1_305313:findWidget("vip_points_tb").caption = ""
    L2_305314.caption = TRSTR["pair_chest.free"]
    L1_305313:findWidget("free_tb").caption = L0_305269.format({
      TRSTR["pair_chest.only_N_time"],
      count = A0_305312.def.month_count
    })
  else
    L1_305313:findWidget("icon_key").image = application.resources:GetDelayedImage("gamedata/art/purchase_icons/ng_icon_key_" .. A0_305312.def.product_id .. ".nxi")
    L1_305313:findWidget("gems_all_tb").caption = L3_305272.int_to_string(A0_305312.gems_all) .. TRSTR.icon_gems
    L1_305313:findWidget("vip_points_tb").caption = L0_305269.format({
      TRSTR["vip_shop.base_gems_format"],
      points = A0_305312.product_def.vip_points or A0_305312.product_def.gems
    })
    L2_305314.caption = A0_305312.localized_price
  end
  L4_305316.visible = not A0_305312.free
  L5_305317.visible = A0_305312.free
  if A0_305312.available then
    L2_305314.enabled = true
    L2_305314.visible = true
    L3_305315.multistate = A0_305312.free and 1 or 2
    L1_305313:findWidget("key_count").caption = "x" .. A0_305312.def.month_count - A0_305312.curr_taken
    L1_305313:findWidget("key_count").visible = not A0_305312.free
    if A0_305312.free then
      L1_305313:findWidget("notification").visible = true
      L5_305317.caption = L0_305269.format({
        TRSTR["action.hero_packs.purchase_count"],
        available = A0_305312.def.month_count - A0_305312.curr_taken,
        purchased = A0_305312.curr_taken,
        total = A0_305312.def.month_count
      })
    end
  else
    if A0_305312.disabled_reason == "previous_not_opened" then
      L2_305314.enabled = false
    elseif A0_305312.disabled_reason == "vip" then
      L2_305314.enabled = false
      local L14_305326, L15_305327 = L9_305321(L9_305321)
      repeat
        L15_305327 = L15_305327({
          TRSTR["chest_info.need_vip"],
          vip_level = L4_305273.format_vip(A0_305312:get_free_chest_vip_level())
        })
        L5_305317.caption = L15_305327
        do break end -- pseudo-goto
        L15_305327 = A0_305312.disabled_reason
        if L15_305327 == "count" then
          L2_305314.visible = false
          L15_305327 = L1_305313.findWidget
          L15_305327 = L15_305327(L1_305313, "completed")
          L15_305327.visible = true
          L15_305327 = L1_305313.findWidget
          L15_305327 = L15_305327(L1_305313, "key_count")
          L15_305327.visible = false
          L15_305327 = TRSTR
          L15_305327 = L15_305327["pair_chest.bought"]
          L5_305317.caption = L15_305327
          L15_305327 = TRSTR
          L15_305327 = L15_305327["pair_chest.bought"]
          L4_305316.caption = L15_305327
        else
          L15_305327 = A0_305312.disabled_reason
          if L15_305327 == "time" then
            L2_305314.visible = false
          end
        end
      until true
    end
    L15_305327 = L1_305313.findWidget
    local L15_305327, L12_305324 = L15_305327(L1_305313, "notification"), L1_305313
    L15_305327.visible = false
  end
  L3_305315.selected = false
end

L7_305276.fill_layout = L9_305278

function L9_305278(A0_305328, A1_305329)
  if not A0_305328.available then
    if A0_305328.disabled_reason == "count" then
      A1_305329:show_card_popup(A0_305328.root, TRSTR["vip_shop.month_purchased"])
    elseif A0_305328.disabled_reason == "vip" then
      local L7_305335 = A1_305329.show_card_popup, A1_305329, A0_305328.root, L0_305269.format, {
        TRSTR["vip_shop.month_vip"],
        vip = L4_305273.format_vip(A0_305328:get_free_chest_vip_level())
      }, TRSTR["vip_shop.month_vip"], L4_305273.format_vip
      local L9_305337, L10_305338 = A1_305329, A0_305328.root
      L7_305335(L9_305337, L10_305338, L0_305269.format({
        TRSTR["vip_shop.month_vip"],
        vip = L4_305273.format_vip(A0_305328:get_free_chest_vip_level())
      }))
    end
    return
  end
  L7_305335 = A0_305328.free
  if L7_305335 then
    L9_305337 = A1_305329
    L7_305335 = A1_305329.get_free_chest
    L10_305338 = A0_305328.def
    L10_305338 = L10_305338.id
    L7_305335(L9_305337, L10_305338, A0_305328.root)
  else
    L7_305335 = A1_305329.bonus_cell_month
    if L7_305335 then
      L7_305335 = A1_305329.bonus_cell_month
      L9_305337 = L7_305335
      L7_305335 = L7_305335.start_key
      L7_305335(L9_305337)
      L7_305335 = A0_305328.root
      L7_305335.needMouse = false
    end
    A0_305328._lock_update = true
    L9_305337 = A1_305329
    L7_305335 = A1_305329.on_purchase_item
    L10_305338 = A0_305328.def
    L10_305338 = L10_305338.product
    L7_305335(L9_305337, L10_305338, A0_305328.root)
    local L5_305333 = A0_305328.root
  end
end

L7_305276.on_mouse_clicked = L9_305278

function L9_305278(A0_305339, A1_305340)
  if A0_305339.free then
    A0_305339._lock_update = nil
  else
    local L2_305341, L3_305342 = A0_305339.drop_key, A0_305339, A1_305340
    L2_305341(L3_305342, A1_305340)
    local L4_305343 = A1_305340
  end
  L2_305341 = A0_305339.root
  L2_305341.needMouse = true
end

L7_305276.drop_rewards = L9_305278

function L9_305278(A0_305344, A1_305345)
  local L2_305346, L3_305347
  L2_305346 = A0_305344.def
  local L3_305347, L10_305354 = A0_305344.root, nil
  L10_305354 = A1_305345.bonus_cell_month
  if L10_305354 then
    L10_305354 = A1_305345.bonus_cell_month
    L10_305354 = L10_305354.get_widget_by_month_id
    L10_305354 = L10_305354(L10_305354, L2_305346.product_id)
    if L10_305354 then
      goto lbl_15
    end
  end
  L10_305354 = L3_305347.findWidget
  L10_305354 = L10_305354(L3_305347, "price_tb")
  ::lbl_15::
  if not L10_305354 then
    A0_305344._lock_update = nil
    return
  end
  local L5_305349 = "gamedata/art/purchase_icons/ng_icon_key_", L2_305346.product_id
  L5_305349 = L5_305349 .. L2_305346.product_id .. ".nxi"
  local L6_305350 = application.resources.GetImage, application.resources, L5_305349
  L6_305350 = L6_305350(application.resources, L5_305349, false)
  local L7_305351, L8_305352 = L3_305347.findWidget, L3_305347, "icon_key"
  local L7_305351, L9_305353 = L7_305351(L8_305352, "icon_key"), "icon_key"
  L7_305351 = L7_305351.absolutePosition
  L8_305352 = L10_305354.absolutePosition
  L9_305353 = 0.8
  local L12_305356 = L6_305275.play, {
    modal = A1_305345,
    icon = L6_305350,
    start_pos = {
      L7_305351.left,
      L7_305351.top
    },
    end_pos = {
      L8_305352.left,
      L8_305352.top
    },
    time = L9_305353,
    hide_time = 0.05,
    start_scale = 0.3,
    end_scale = 0.3
  }, {0, -100}, 0
  local L13_305357 = {
    modal = A1_305345,
    icon = L6_305350,
    start_pos = {
      L7_305351.left,
      L7_305351.top
    },
    end_pos = {
      L8_305352.left,
      L8_305352.top
    },
    time = L9_305353,
    hide_time = 0.05,
    start_scale = 0.3,
    end_scale = 0.3
  }, {0, -100}, 0, -100
  local L14_305358 = {0, -100}
  L13_305357.delta = L14_305358
  
  function L14_305358()
    if A1_305345.bonus_cell_month then
      local L0_305359, L1_305360 = A1_305345.bonus_cell_month.update_month_key, A1_305345.bonus_cell_month, L2_305346.product_id
      L0_305359(L1_305360, L2_305346.product_id, true)
      local L3_305361 = L2_305346.product_id
    end
  end
  
  L13_305357.on_end = L14_305358
  L12_305356(L13_305357)
  L12_305356 = L0_305269.pause
  L13_305357 = L9_305353
  L12_305356(L13_305357)
  A0_305344._lock_update = nil
end

L7_305276.drop_key = L9_305278

function L9_305278(A0_305362)
  local L1_305363
  A0_305362._lock_update = nil
  L1_305363 = A0_305362.root
  L1_305363.needMouse = true
end

L7_305276.failed_purchase = L9_305278
return L7_305276
