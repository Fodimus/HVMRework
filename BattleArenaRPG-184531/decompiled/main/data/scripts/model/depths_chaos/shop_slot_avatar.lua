local L0_144890 = require, "utils.common"
local L0_144890, L1_144891 = L0_144890("utils.common"), "utils.common"
L1_144891 = require
local L1_144891, L2_144892 = L1_144891("model.depths_chaos.shop_slot_item"), "model.depths_chaos.shop_slot_item"
L2_144892 = require
L2_144892 = L2_144892("model.constants")
local L3_144893 = L0_144890.class, L1_144891
local L3_144893, L4_144894 = L3_144893(L1_144891), L1_144891

function L4_144894(A0_144895)
  return A0_144895:get_slot_def()
end

L3_144893.get_def = L4_144894

function L4_144894(A0_144896)
  if L3_144893.baseclass.is_out_of_stock(A0_144896) then
    return true
  end
  local L1_144897, L2_144898 = A0_144896.root.inventory.has_avatar, A0_144896.root.inventory, A0_144896.tag
  local L1_144897, L3_144899 = L1_144897(L2_144898, A0_144896.tag), A0_144896.tag
  if L1_144897 then
    L1_144897 = true
    L2_144898 = "in_inventory"
    return L1_144897, L2_144898
  end
  L1_144897 = false
  return L1_144897
end

L3_144893.is_out_of_stock = L4_144894

function L4_144894(A0_144900, A1_144901)
  local L2_144902 = A0_144900:get_context()
  local L3_144903 = A0_144900:get_price()
  local L4_144904, L5_144905 = A0_144900:get_currency()
  local L6_144906 = A0_144900.root:get_command_exec_time()
  local L7_144907 = A0_144900:need_pass()
  if L7_144907 then
    local L8_144908 = A0_144900.root.depths_chaos.has_pass, A0_144900.root.depths_chaos, L6_144906
    L8_144908 = L8_144908(A0_144900.root.depths_chaos, L6_144906, L7_144907)
    if not L8_144908 then
    end
  end
  L8_144908 = A0_144900.root
  L8_144908 = L8_144908.user
  L8_144908["spend_" .. L5_144905](L8_144908, L3_144903, A1_144901)
  A1_144901:add_item(L2_144902, {
    type = L2_144892.reward_type.avatar,
    tag = A0_144900.tag
  })
  local L9_144909, L10_144910 = L2_144902.ds.inbox.add_mail, L2_144902.ds.inbox, {
    sender_id = L2_144902.user_id,
    title = "new_avatar.mail.title",
    type = L2_144892.mail_type.default,
    text = "new_avatar.mail.text",
    created_at = L2_144902.exec_time,
    remove_at = L2_144902.exec_time + 604800,
    accept_action = "view_settings",
    text_params = {
      avatar_icon = A0_144900.tag,
      button = "GO_TO"
    }
  }
  local L12_144912 = {
    sender_id = L2_144902.user_id,
    title = "new_avatar.mail.title",
    type = L2_144892.mail_type.default,
    text = "new_avatar.mail.text",
    created_at = L2_144902.exec_time,
    remove_at = L2_144902.exec_time + 604800,
    accept_action = "view_settings",
    text_params = {
      avatar_icon = A0_144900.tag,
      button = "GO_TO"
    }
  }
  L9_144909(L10_144910, L12_144912)
  L9_144909 = A0_144900.buy_count
  L9_144909 = L9_144909 + 1
  A0_144900.buy_count = L9_144909
  A1_144901.currency = L4_144904
  A1_144901.spent_currency = L3_144903
end

L3_144893.buy = L4_144894
return L3_144893
