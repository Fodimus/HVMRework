local L0_286837 = require, "utils.common"
local L0_286837, L1_286838 = L0_286837("utils.common"), "utils.common"
L1_286838 = require
local L1_286838, L2_286839 = L1_286838("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_286839 = require
local L2_286839, L3_286840 = L2_286839("client.utils"), "client.utils"
L3_286840 = require
local L3_286840, L4_286841 = L3_286840("ui.relic_cell"), "ui.relic_cell"
L4_286841 = require
L4_286841 = L4_286841("window.shop.shop_purchase_relic_modal")
local L5_286842 = L0_286837.class, L1_286838
local L5_286842, L6_286843 = L5_286842(L1_286838), L1_286838
L5_286842._layout = "relic_cell"

function L6_286843(A0_286844, A1_286845, A2_286846)
  local L5_286848 = L5_286842.baseclass._init, A0_286844, A1_286845, A2_286846
  L5_286848(A0_286844, A1_286845, A2_286846)
  local L6_286849 = A0_286844
  L6_286849 = A2_286846
  L5_286848 = A2_286846.get_def
  L5_286848 = L5_286848(L6_286849)
  A0_286844.def = L5_286848
end

L5_286842._init = L6_286843

function L6_286843(A0_286850)
  return 1
end

L5_286842.get_group = L6_286843

function L6_286843(A0_286851)
  local L1_286852
  L1_286852 = A0_286851.def
  L1_286852 = L1_286852.quality
  L1_286852 = L1_286852 or 0
  L1_286852 = L1_286852 * 1000000
  L1_286852 = L1_286852 + (A0_286851.def.level or 0) * 20
  local L2_286853 = L5_286842.baseclass.get_group_priority, A0_286851
  local L2_286853, L3_286854 = L2_286853(A0_286851), A0_286851
  L1_286852 = L1_286852 + L2_286853
  return L1_286852
end

L5_286842.get_group_priority = L6_286843

function L6_286843(A0_286855, A1_286856)
  local L2_286857 = L5_286842.baseclass.fill_layout, A0_286855
  local L3_286858 = A0_286855, A1_286856
  L2_286857(L3_286858, A1_286856)
  local L4_286859 = A1_286856
  L2_286857 = A0_286855.layout
  L3_286858 = A0_286855.item
  L4_286859 = true
  A0_286855.disable_buy = nil
  L4_286859 = not L3_286858:is_out_of_stock()
  L2_286857:findWidget("name").caption = L2_286839.get_relic_name(L3_286858:get_id())
  L2_286857.enabled = L4_286859
  local L9_286864 = L3_286840.fill_layout, L2_286857:findWidget("item_container"), {
    id = L3_286858:get_id(),
    amount = L3_286858:get_amount_per_purchase(),
    tag = L3_286858:get_tag()
  }, L3_286858:get_tag()
  L9_286864(L2_286857:findWidget("item_container"), {
    id = L3_286858:get_id(),
    amount = L3_286858:get_amount_per_purchase(),
    tag = L3_286858:get_tag()
  }, not L4_286859)
  L9_286864 = L2_286857.findWidget
  L9_286864 = L9_286864(L2_286857, "price")
  L9_286864.visible = L4_286859
  L9_286864 = L2_286857.findWidget
  L9_286864 = L9_286864(L2_286857, "line_strike")
  L9_286864.visible = L4_286859
  L9_286864 = L2_286857.findWidget
  L9_286864 = L9_286864(L2_286857, "problem_label")
  L9_286864.visible = not L4_286859
  if L4_286859 then
    L9_286864 = A0_286855.fill_price
    local L6_286861 = A0_286855, L2_286857
    local L7_286862 = L2_286857, L3_286858
    L9_286864(L6_286861, L7_286862, L3_286858)
    local L8_286863 = L3_286858
  end
end

L5_286842.fill_layout = L6_286843

function L6_286843(A0_286865, A1_286866)
  local L2_286867, L3_286868
  L2_286867 = L4_286841
  L3_286868 = A0_286865.item
  local L4_286869, L5_286870 = A1_286866:get_model()
  return L2_286867(L3_286868, L4_286869, L5_286870)
end

L5_286842.create_purchase_window = L6_286843

function L6_286843(A0_286871, A1_286872)
  if A0_286871:check_item_locked() then
    return
  end
  local L2_286873 = A0_286871.create_purchase_window, A0_286871, A1_286872
  L2_286873 = L2_286873(A0_286871, A1_286872)
  L2_286873:show()
  L2_286873:wait_close()
  local L3_286874, L4_286875 = L2_286873.wait_close, L2_286873
  L3_286874 = L2_286873.purchased
  return L3_286874
end

L5_286842.on_click = L6_286843

function L6_286843(A0_286876, A1_286877)
  local L2_286878 = A0_286876.item:get_unlock_level()
  if L2_286878 then
    local L3_286879, L4_286880 = A1_286877.level_disable_check, A1_286877, L2_286878
    local L3_286879, L5_286881 = L3_286879(L4_286880, L2_286878), L2_286878
    if L3_286879 then
      A0_286876.disable_buy = L3_286879
    end
  end
end

L5_286842.level_disable_check = L6_286843
return L5_286842
