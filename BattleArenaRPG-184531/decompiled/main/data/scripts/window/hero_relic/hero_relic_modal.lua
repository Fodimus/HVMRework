local L0_262026 = require, "utils.common"
local L0_262026, L1_262027 = L0_262026("utils.common"), "utils.common"
L1_262027 = require
local L1_262027, L2_262028 = L1_262027("client.utils"), "client.utils"
L2_262028 = require
local L2_262028, L3_262029 = L2_262028("client.context"), "client.context"
L3_262029 = require
local L3_262029, L4_262030 = L3_262029("model.commands"), "model.commands"
L4_262030 = require
local L4_262030, L5_262031 = L4_262030("model.defs"), "model.defs"
L5_262031 = require
local L5_262031, L6_262032 = L5_262031("ui.modal_base"), "ui.modal_base"
L6_262032 = require
local L6_262032, L7_262033 = L6_262032("ui.relic_cell"), "ui.relic_cell"
L7_262033 = require
local L7_262033, L8_262034 = L7_262033("ui.utils"), "ui.utils"
L8_262034 = require
local L8_262034, L9_262035 = L8_262034("ui.string"), "ui.string"
L9_262035 = require
L9_262035 = L9_262035("ui.notification_popup")
local L10_262036 = L0_262026.class, L5_262031
local L10_262036, L11_262037 = L10_262036(L5_262031), L5_262031
L10_262036.parent_visible = true
L10_262036.name = "hero_relic_item"

function L11_262037(A0_262038, A1_262039)
  L10_262036.baseclass._init(A0_262038)
  local L3_262040 = L10_262036.baseclass._init
  A0_262038.layout = "ui/hero_relic/window.layout"
  L3_262040 = A1_262039.id
  A0_262038.relic_id = L3_262040
  L3_262040 = A1_262039.hero_id
  A0_262038.hero_id = L3_262040
  L3_262040 = A1_262039.tag
  A0_262038.tag = L3_262040
end

L10_262036._init = L11_262037

function L11_262037(A0_262041)
  local L1_262042 = L10_262036.baseclass.on_show, A0_262041
  L1_262042(A0_262041)
  L1_262042 = A0_262041.root
  A0_262041.base_window_position = L1_262042.position
  A0_262041.base_window_size = L1_262042.size
  local L2_262043 = L9_262035, MyGUI
  L2_262043 = L2_262043(MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/notification_popup.layout", "", L1_262042)[1])
  A0_262041.err_msg_popup = L2_262043
  L2_262043 = L2_262028.instance
  L2_262043 = L2_262043.model
  L2_262043 = L2_262043.heroes
  L2_262043 = L2_262043[A0_262041.hero_id]
  local L3_262044, L4_262045 = L2_262043:get_relics_chain(), L2_262043
  L4_262045 = L0_262026.ifind
  local L5_262046 = L3_262044, function(A0_262049)
    local L1_262050, L2_262051
    L1_262050 = A0_262049.id
    L2_262051 = A0_262041.relic_id
    if L1_262050 == L2_262051 then
      L1_262050 = A0_262049.tag
      L2_262051 = A0_262041.tag
      if L1_262050 == L2_262051 then
        L1_262050 = true
        return L1_262050
      end
    end
  end
  L4_262045, L5_262046 = L4_262045(L5_262046, function(A0_262049)
    local L1_262050, L2_262051
    L1_262050 = A0_262049.id
    L2_262051 = A0_262041.relic_id
    if L1_262050 == L2_262051 then
      L1_262050 = A0_262049.tag
      L2_262051 = A0_262041.tag
      if L1_262050 == L2_262051 then
        L1_262050 = true
        return L1_262050
      end
    end
  end)
  if not L5_262046 then
    A0_262041:close()
    return
  end
  A0_262041.slot_id = L5_262046.slot
  A0_262041:update_window()
  local L6_262047, L7_262048 = A0_262041.update_window, A0_262041
end

L10_262036.on_show = L11_262037

function L11_262037(A0_262052)
  A0_262052:fill_item_info()
end

L10_262036.update_window = L11_262037

function L11_262037(A0_262053)
  A0_262053:close()
end

L10_262036.on_window_back_pressed = L11_262037

function L11_262037(A0_262054)
  A0_262054:on_window_back_pressed()
end

L10_262036.on_window_close_pressed = L11_262037

function L11_262037(A0_262055, ...)
  A0_262055:unequip_item()
end

L10_262036.on_unequip_MouseButtonClick = L11_262037

function L11_262037(A0_262056)
  local L1_262057, L2_262058, L3_262059
  L1_262057 = L2_262028.instance
  local L2_262058, L4_262060 = A0_262056.relic_id, nil
  L3_262059 = L4_262030.relics
  L3_262059 = L3_262059.by_id
  L3_262059 = L3_262059[L2_262058]
  L4_262060 = L6_262032.fill_layout
  L4_262060(A0_262056.root:findWidget("item_container"), {
    id = L2_262058,
    tag = A0_262056.tag
  })
  L4_262060 = L1_262027.get_relic_name
  L4_262060 = L4_262060(L2_262058)
  A0_262056.root:findWidget("item_label").caption = L4_262060
  local L5_262061 = A0_262056.root.findWidget, A0_262056.root, "item_tag"
  L5_262061 = L5_262061(A0_262056.root, "item_tag")
  L5_262061.caption = L1_262027.get_relic_usage(A0_262056.tag)
  L5_262061 = {}
  L5_262061.level = L1_262057.model.heroes[A0_262056.hero_id].level
  local L6_262062 = A0_262056.root.findWidget, A0_262056.root, "item_desc_label"
  L6_262062 = L6_262062(A0_262056.root, "item_desc_label")
  local L7_262063 = L1_262027.get_relic_descr(L2_262058, L5_262061), [[


]]
  local L8_262064 = [[


]], "#0fe7ff"
  local L9_262065 = "#0fe7ff", L1_262027.get_relic_effect_descr
  local L11_262067 = L1_262027.get_relic_effect_descr(L2_262058)
  L7_262063 = L7_262063 .. L8_262064 .. L9_262065 .. L11_262067
  L6_262062.caption = L7_262063
end

L10_262036.fill_item_info = L11_262037

function L11_262037(A0_262068)
  L10_262036.baseclass.on_show_modal(A0_262068)
  local L2_262069 = L10_262036.baseclass.on_show_modal
end

L10_262036.on_show_modal = L11_262037

function L11_262037(A0_262070, ...)
  L10_262036.baseclass.on_close(A0_262070, ...)
  A0_262070.err_msg_popup:close()
  local L1_262071, L2_262072 = A0_262070.err_msg_popup.close, A0_262070.err_msg_popup
end

L10_262036.on_close = L11_262037

function L11_262037(A0_262073)
  local L1_262074
  L1_262074 = L2_262028.instance
  local L2_262075 = L3_262029.use_relic
  L2_262075 = L2_262075({
    slot_id = A0_262073.slot_id,
    hero_id = A0_262073.hero_id,
    relic_id = nil
  })
  if L1_262074:execute(L2_262075) then
    L7_262033.drop_rewards_widget(A0_262073.root:findWidget("item_container"))
    local L5_262078 = {
      "unequip_hero",
      k1 = A0_262073.hero_id,
      k2 = A0_262073.slot_id
    }, application.stat.receive, application.stat, {
      currency = "items",
      amount = 1,
      mechanics = L5_262078
    }
    local L8_262081 = application.stat.receive, application.stat, {
      currency = "items",
      amount = 1,
      mechanics = L5_262078
    }, L1_262074.model.inventory.get_relic_count, L1_262074.model.inventory, A0_262073.relic_id
    local L9_262082 = application.stat, {
      currency = "items",
      amount = 1,
      mechanics = L5_262078
    }, L1_262074.model.inventory.get_relic_count, L1_262074.model.inventory, A0_262073.relic_id, A0_262073.tag
    local L10_262083 = {
      currency = "items",
      amount = 1,
      mechanics = L5_262078
    }, L1_262074.model.inventory:get_relic_count(A0_262073.relic_id, A0_262073.tag)
    L10_262083.value = L1_262074.model.inventory:get_relic_count(A0_262073.relic_id, A0_262073.tag)
    L10_262083.item_id = A0_262073.relic_id
    L10_262083.currency_sub_type = "relic"
    L8_262081(L9_262082, L10_262083)
  end
  L8_262081 = A0_262073
  L5_262078 = A0_262073.close
  L5_262078(L8_262081)
end

L10_262036.unequip_item = L11_262037
return L10_262036
