local L0_305145, L5_305150 = require, "model.defs"
L0_305145 = L0_305145(L5_305150)
L5_305150 = require
local L5_305150, L2_305147 = L5_305150("utils.common"), "utils.common"
L2_305147 = require
local L2_305147, L3_305148 = L2_305147("model.constants"), "model.constants"
L3_305148 = require
local L3_305148, L4_305149 = L3_305148("ui.string"), "ui.string"
L4_305149 = L5_305150.class
local L6_305151 = require("window.vip.vip_cell")
L4_305149 = L4_305149(L6_305151, require("window.vip.vip_cell"))

function L6_305151(A0_305152)
  local L1_305153 = "donate_", A0_305152.id
  local L1_305153, L2_305154 = L1_305153 .. A0_305152.id, A0_305152.id
  return L1_305153
end

L4_305149.get_id = L6_305151

function L6_305151(A0_305155, A1_305156, A2_305157)
  local L3_305158, L4_305159
  L3_305158 = L4_305149.baseclass
  L3_305158 = L3_305158._init
  L4_305159 = A0_305155
  local L6_305160 = L4_305149.get_id(A1_305156)
  L3_305158(L4_305159, L6_305160, L4_305149.get_id(A1_305156))
  A0_305155.state = A2_305157
  A0_305155.def = A1_305156
  A0_305155.layout = "ui/vip_shop/donate_item_cell.layout"
end

L4_305149._init = L6_305151

function L6_305151(A0_305161, A1_305162, A2_305163)
  local L3_305164
  L3_305164 = A1_305162.model
  L3_305164 = L3_305164.donate
  L3_305164 = L3_305164[A0_305161.def.id]
  A0_305161.state, A0_305161.days_left = L3_305164:state(A2_305163)
  A0_305161.gems_all = L3_305164:gems_all(A2_305163)
  local L6_305167 = A0_305161.update_donate_bonus, A0_305161, A1_305162, A2_305163
  L6_305167(A0_305161, A1_305162, A2_305163)
  local L7_305168 = A0_305161
  L7_305168 = A0_305161
  L6_305167 = A0_305161.update_localized_price
  L6_305167(L7_305168)
end

L4_305149.update_data = L6_305151

function L6_305151(A0_305169, A1_305170, A2_305171)
  local L3_305172, L4_305173
  L3_305172 = A0_305169.def
  L3_305172 = L3_305172.donate_bonus_stages_def
  if L3_305172 then
    L3_305172 = A1_305170.model
    L3_305172 = L3_305172.donate_bonuses
    L4_305173 = A0_305169.def
    L4_305173 = L4_305173.donate_bonus_stages_def
    L4_305173 = L4_305173.id
    L3_305172 = L3_305172[L4_305173]
    L4_305173 = 0
    if L3_305172 and A0_305169.def.type ~= L2_305147.donate_type.onetime then
      local L7_305175 = L3_305172.get_actual_stage, L3_305172, A0_305169.def, A1_305170
      local L8_305176 = L3_305172, A0_305169.def, A1_305170, A2_305171
      local L7_305175, L9_305177 = L7_305175(L8_305176, A0_305169.def, A1_305170, A2_305171), A0_305169.def
      A0_305169.donate_bonus = L7_305175
      L8_305176 = L3_305172
      L7_305175 = L3_305172.get_stage
      L7_305175 = L7_305175(L8_305176)
      L4_305173 = L7_305175
    end
    A0_305169.prev_donate_bonus = L4_305173
  end
end

L4_305149.update_donate_bonus = L6_305151

function L6_305151(A0_305178)
  local L1_305179
  L1_305179 = A0_305178.def
  L1_305179 = L1_305179.type
  return L1_305179
end

L4_305149.get_donate_type = L6_305151

function L6_305151(A0_305180)
  local L1_305181
  L1_305181 = A0_305180.def
  L1_305181 = L1_305181.gems
  return L1_305181
end

L4_305149.get_gems = L6_305151

function L6_305151(A0_305182)
  local L1_305183, L2_305184 = A0_305182:get_donate_type(), A0_305182
  L2_305184 = L2_305147.donate_type
  L2_305184 = L2_305184.onetime
  if L1_305183 == L2_305184 then
    L2_305184 = L2_305147.donate_type
    L1_305183 = L2_305184.pack
  end
  return L1_305183
end

L4_305149.get_grouping_type = L6_305151

function L6_305151(A0_305185)
  if A0_305185:update_localized_price() then
    return true
  end
  local L1_305186 = L4_305149.baseclass.update, A0_305185
  return L1_305186(A0_305185)
end

L4_305149.update = L6_305151

function L6_305151(A0_305187)
  local L1_305188
  L1_305188 = TRSTR
  L1_305188 = L1_305188.icon_gems
  return L1_305188
end

L4_305149.get_resource_icon = L6_305151

function L6_305151(A0_305189)
  local L1_305190
  L1_305190 = A0_305189.def
  L1_305190 = L1_305190.sale
  if A0_305189.donate_bonus and A0_305189.donate_bonus ~= 1 then
    L1_305190 = A0_305189.donate_bonus
  end
  A0_305189:update_hot(L1_305190)
  local L2_305191 = A0_305189.root.findWidget, A0_305189.root, "price_tb"
  L2_305191 = L2_305191(A0_305189.root, "price_tb")
  local L3_305192 = A0_305189.root.findWidget, A0_305189.root, "element_bg"
  L3_305192 = L3_305192(A0_305189.root, "element_bg")
  local L4_305193 = A0_305189.root.findWidget, A0_305189.root, "element_best_buy_bg"
  L4_305193 = L4_305193(A0_305189.root, "element_best_buy_bg")
  A0_305189.root:findWidget("element_name_tb").caption = TRSTR["purchase." .. A0_305189.def.id .. ".name"]
  A0_305189.root:findWidget("gems_all_tb").caption = L3_305148.int_to_string(A0_305189.gems_all) .. A0_305189:get_resource_icon()
  A0_305189.root:findWidget("vip_points_tb").caption = L1_305146.format({
    TRSTR["vip_shop.base_gems_format"],
    points = A0_305189.def.vip_points or A0_305189.def.gems
  })
  local L5_305194 = A0_305189.root.findWidget, A0_305189.root, "best_buy_icon"
  L5_305194 = L5_305194(A0_305189.root, "best_buy_icon")
  local L6_305195 = A0_305189.root.findWidget, A0_305189.root, "hit_caption"
  L6_305195 = L6_305195(A0_305189.root, "hit_caption")
  if L1_305146.is_element_in_table(L0_305145.settings.top_sale_subs_crystalls, A0_305189.def.id) and L5_305194 then
    if application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi") then
      L5_305194.object = L1_305146.new({
        Sandbox.Sprite(),
        Image = application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi")
      })
      local L10_305199 = application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi"), L5_305194.Transform, application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi").Height / application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi").Width
      L5_305194.Transform.Scale = application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi").Height / application.resources:GetDelayedImage("gamedata/art/vip/icon_vip_best_buy.nxi").Width
    end
    if L6_305195 then
      L6_305195.caption = TRSTR["sale_badge.hit"]
    end
  end
  L10_305199 = A0_305189.state
  if L10_305199 == L2_305147.donate_state.active then
    L3_305192.selected = true
    L2_305191.visible = false
    if L4_305193 then
      L4_305193.visible = false
      if L5_305194 then
        L5_305194.visible = false
      end
      if L6_305195 then
        L6_305195.visible = false
      end
    end
    L3_305192.visible = true
  else
    L3_305192.selected = false
    L10_305199 = L1_305146.is_element_in_table
    local L8_305197 = L0_305145.settings.top_sale_subs_crystalls, A0_305189.def
    local L10_305199, L9_305198 = L10_305199(L8_305197, A0_305189.def.id), A0_305189.def.id
    if L10_305199 and L4_305193 then
      L3_305192.visible = false
      L4_305193.visible = true
      if L5_305194 then
        L5_305194.visible = true
      end
      if L6_305195 then
        L6_305195.visible = true
      end
    end
    L2_305191.visible = true
    L10_305199 = A0_305189.localized_price
    L2_305191.caption = L10_305199
  end
end

L4_305149.fill_common_info = L6_305151

function L6_305151(A0_305200)
  local L1_305201
  L1_305201 = A0_305200.donate_bonus
  if L1_305201 then
    L1_305201 = A0_305200.donate_bonus
    L1_305201 = L1_305201 ~= 1
  end
  A0_305200.root:findWidget("onetime_panel").visible = A0_305200.def.type == L2_305147.donate_type.onetime or L1_305201
  A0_305200.root:findWidget("onetime_text").visible = A0_305200.def.type == L2_305147.donate_type.onetime or L1_305201
  local L2_305202 = A0_305200.root.findWidget, A0_305200.root, "heap_icon"
  L2_305202 = L2_305202(A0_305200.root, "heap_icon")
  A0_305200:fill_common_info()
  if A0_305200.donate_bonus then
    A0_305200.root:findWidget("notification").visible = A0_305200.donate_bonus > A0_305200.prev_donate_bonus
  end
  L2_305202.visible = true
  local L3_305203, L4_305204 = application.resources.GetDelayedImage, application.resources, "gamedata/art/purchase_icons/"
  local L6_305206 = "gamedata/art/purchase_icons/", A0_305200.def.icon, ".nxi"
  local L6_305206, L7_305207 = L6_305206 .. A0_305200.def.icon .. ".nxi", A0_305200.def.icon
  L3_305203 = L3_305203(L4_305204, L6_305206)
  L2_305202.image = L3_305203
end

L4_305149.fill_layout = L6_305151

function L6_305151(A0_305208, A1_305209)
  if A0_305208.state == L2_305147.donate_state.available then
    local L4_305210 = A1_305209.on_purchase_item, A1_305209, A0_305208.def, A0_305208.root
    L4_305210(A1_305209, A0_305208.def, A0_305208.root)
    local L5_305211 = A1_305209
  end
end

L4_305149.on_mouse_clicked = L6_305151
return L4_305149
