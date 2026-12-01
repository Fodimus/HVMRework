local L0_286783 = require, "utils.common"
local L0_286783, L1_286784 = L0_286783("utils.common"), "utils.common"
L1_286784 = require
local L1_286784, L2_286785 = L1_286784("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_286785 = require
local L2_286785, L3_286786 = L2_286785("client.utils"), "client.utils"
L3_286786 = require
local L3_286786, L4_286787 = L3_286786("client.context"), "client.context"
L4_286787 = require
local L4_286787, L5_286788 = L4_286787("ui.item_cell"), "ui.item_cell"
L5_286788 = require
L5_286788 = L5_286788("window.shop.shop_purchase_modal")
local L6_286789 = L0_286783.class, L1_286784
local L6_286789, L7_286790 = L6_286789(L1_286784), L1_286784
L6_286789._layout = "item_cell"

function L7_286790(A0_286791, A1_286792, A2_286793)
  local L5_286795 = L6_286789.baseclass._init, A0_286791, A1_286792, A2_286793
  L5_286795(A0_286791, A1_286792, A2_286793)
  local L6_286796 = A0_286791
  L6_286796 = A2_286793
  L5_286795 = A2_286793.get_def
  L5_286795 = L5_286795(L6_286796)
  A0_286791.def = L5_286795
end

L6_286789._init = L7_286790

function L7_286790(A0_286797)
  return 10
end

L6_286789.get_group = L7_286790

function L7_286790(A0_286798)
  local L1_286799
  L1_286799 = A0_286798.def
  L1_286799 = L1_286799.quality
  L1_286799 = L1_286799 or 0
  L1_286799 = L1_286799 * 1000000
  L1_286799 = L1_286799 + (A0_286798.def.level or 0) * 20
  local L2_286800 = L6_286789.baseclass.get_group_priority, A0_286798
  local L2_286800, L3_286801 = L2_286800(A0_286798), A0_286798
  L1_286799 = L1_286799 + L2_286800
  return L1_286799
end

L6_286789.get_group_priority = L7_286790

function L7_286790(A0_286802, A1_286803)
  local L2_286804 = L6_286789.baseclass.fill_layout, A0_286802
  local L3_286805 = A0_286802, A1_286803
  L2_286804(L3_286805, A1_286803)
  local L4_286806 = A1_286803
  L2_286804 = A0_286802.layout
  L3_286805 = A0_286802.item
  L4_286806 = true
  A0_286802.disable_buy = nil
  A0_286802:level_disable_check(A1_286803)
  if L3_286805:is_multi_buy() then
    if L2_286804:findWidget("reamans_count") then
      L2_286804:findWidget("reamans_count").caption = L0_286783.format({
        TRSTR["shop.remain_count"],
        count = L3_286805:get_remaining_buy_count()
      })
    end
    if L3_286805:is_out_of_stock() then
      A0_286802.disable_buy = "sold"
    end
    L4_286806 = not A0_286802.disable_buy
  else
    L4_286806 = not A0_286802.disable_buy and not L3_286805:is_out_of_stock()
  end
  L2_286804:findWidget("name").caption = L2_286785.get_item_name(L3_286805:get_id())
  L2_286804.enabled = L4_286806
  local L5_286807, L6_286808 = A0_286802.is_item_usable, A0_286802, L3_286805
  L5_286807 = L4_286806 and L5_286807(L6_286808, L3_286805)
  L6_286808 = L4_286806 and A1_286803.action
  L4_286787.fill_layout(L2_286804:findWidget("item_container"), {
    id = L3_286805:get_id(),
    amount = L3_286805:get_amount_per_purchase(),
    notification = L5_286807,
    action_notification = L6_286808
  }, not L4_286806)
  L2_286804:findWidget("price").visible = L4_286806
  L2_286804:findWidget("line_strike").visible = L4_286806
  L2_286804:findWidget("problem_label").visible = false
  if L3_286805:is_multi_buy() then
    L2_286804:findWidget("button").enabled = L4_286806
    L2_286804:findWidget("reamans_count").visible = L4_286806
  end
  if A0_286802.disable_buy then
    local L11_286813 = L0_286783.format, {
      TRSTR["shop." .. A0_286802.disable_buy],
      level = L3_286805:get_unlock_level()
    }, TRSTR["shop." .. A0_286802.disable_buy], L3_286805:get_unlock_level()
    L11_286813 = L11_286813({
      TRSTR["shop." .. A0_286802.disable_buy],
      level = L3_286805:get_unlock_level()
    })
    log.debug("shop item disabled by", L11_286813)
    L2_286804:findWidget("problem_label").visible = true
    L2_286804:findWidget("problem_label").caption = L11_286813
  end
  if L4_286806 then
    L11_286813 = A0_286802.fill_price
    local L8_286810 = A0_286802, L2_286804
    local L9_286811 = L2_286804, L3_286805
    L11_286813(L8_286810, L9_286811, L3_286805)
    local L10_286812 = L3_286805
  end
end

L6_286789.fill_layout = L7_286790

function L7_286790(A0_286814, A1_286815)
  local L2_286816, L3_286817
  L2_286816 = L5_286788
  L3_286817 = A0_286814.item
  local L4_286818, L5_286819 = A1_286815:get_model()
  return L2_286816(L3_286817, L4_286818, L5_286819)
end

L6_286789.create_purchase_window = L7_286790

function L7_286790(A0_286820, A1_286821)
  if A0_286820:check_item_locked() then
    return
  end
  local L2_286822 = A0_286820.create_purchase_window, A0_286820, A1_286821
  L2_286822 = L2_286822(A0_286820, A1_286821)
  L2_286822:show()
  L2_286822:wait_close()
  local L3_286823, L4_286824 = L2_286822.wait_close, L2_286822
  L3_286823 = L2_286822.purchased
  return L3_286823
end

L6_286789.on_click = L7_286790

function L7_286790(A0_286825)
  local L1_286826, L2_286827 = L3_286786.instance.available.is_reward_will_usable, L3_286786.instance.available, {
    id = A0_286825.def.id
  }
  local L5_286830 = {
    id = A0_286825.def.id
  }, A0_286825.item:get_amount_per_purchase()
  L5_286830.amount = A0_286825.item:get_amount_per_purchase()
  return L1_286826(L2_286827, L5_286830)
end

L6_286789.is_item_usable = L7_286790

function L7_286790(A0_286831, A1_286832)
  local L2_286833, L3_286834 = A0_286831.item:get_unlock_level(), A0_286831.item
  if L2_286833 then
    L3_286834 = A1_286832
    L2_286833 = A1_286832.level_disable_check
    local L4_286835, L5_286836 = A0_286831.item:get_unlock_level()
    L2_286833 = L2_286833(L3_286834, L4_286835, L5_286836)
    if L2_286833 then
      A0_286831.disable_buy = L2_286833
    end
  end
end

L6_286789.level_disable_check = L7_286790
return L6_286789
