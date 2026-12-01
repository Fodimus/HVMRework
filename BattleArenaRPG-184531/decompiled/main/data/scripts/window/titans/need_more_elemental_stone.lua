local L0_293771 = require, "utils.common"
local L0_293771, L1_293772 = L0_293771("utils.common"), "utils.common"
L1_293772 = require
local L1_293772, L2_293773 = L1_293772("ui.scene_manager"), "ui.scene_manager"
L2_293773 = require
local L2_293773, L3_293774 = L2_293773("ui.modal_base"), "ui.modal_base"
L3_293774 = require
local L3_293774, L4_293775 = L3_293774("client.context"), "client.context"
L4_293775 = require
L4_293775 = L4_293775("ui.notification_popup")
local L5_293776 = L0_293771.class, L2_293773
local L5_293776, L6_293777 = L5_293776(L2_293773), L2_293773
L5_293776.name = "need_more_elemental_stone"
L5_293776.parent_visible = true

function L6_293777(A0_293778, A1_293779)
  L5_293776.baseclass._init(A0_293778)
  local L3_293780 = L5_293776.baseclass._init
  A0_293778.currency = A1_293779
  A0_293778.layout = "ui/titans/need_more_elemental_stone_wnd.layout"
end

L5_293776._init = L6_293777

function L6_293777(A0_293781)
  L5_293776.baseclass.on_show(A0_293781)
  local L1_293782 = A0_293781.root.findWidget, A0_293781.root, "title"
  L1_293782 = L1_293782(A0_293781.root, "title")
  local L4_293785 = L0_293771.format, {L10_293791}, TRSTR["titan.need_more_elemental_stone_title"], TRSTR
  local L7_293788 = {L10_293791}, TRSTR["titan.need_more_elemental_stone_title"], TRSTR[A0_293781.currency .. ".short"], L0_293771.format, {
    TRSTR["icon_" .. A0_293781.currency]
  }, TRSTR
  local L10_293791 = TRSTR["titan.need_more_elemental_stone_title"], TRSTR[A0_293781.currency .. ".short"], L0_293771.format, {
    TRSTR["icon_" .. A0_293781.currency]
  }, TRSTR, "icon_" .. A0_293781.currency
  L7_293788.elemental_stone = TRSTR[A0_293781.currency .. ".short"] .. L0_293771.format({
    TRSTR["icon_" .. A0_293781.currency]
  })
  L4_293785 = L4_293785(L7_293788)
  L1_293782.caption = L4_293785
  L7_293788 = A0_293781
  L4_293785 = A0_293781.chect_titans_pve
  L4_293785(L7_293788)
end

L5_293776.on_show = L6_293777

function L6_293777(A0_293792)
  local L1_293793, L2_293794
  L1_293793 = L3_293774.instance
  L2_293794 = L1_293793.model
  L2_293794 = L2_293794.actions
  L2_293794 = L2_293794.get
  local L6_293798 = L2_293794
  L2_293794 = L2_293794(L6_293798, "titans_pve", L1_293793:server_time())
  L6_293798 = A0_293792.root
  L6_293798 = L6_293798.findWidget
  local L4_293796 = L6_293798, "to_scene"
  local L6_293798, L5_293797 = L6_293798(L4_293796, "to_scene"), "to_scene"
  L4_293796 = L2_293794.active
  L6_293798.stateSelected = L4_293796
  L4_293796 = L2_293794.active
  return L4_293796
end

L5_293776.chect_titans_pve = L6_293777

function L6_293777(A0_293799)
  if L1_293772.current_scene and L1_293772.current_scene.name == "TitansHomeScene" then
    A0_293799:open_shop()
    return
  end
  if L1_293772.current_scene then
    L1_293772.current_scene:drop_modals()
  end
  L1_293772:present("TitansHomeScene")
  local L3_293802 = L1_293772.present
  L3_293802 = A0_293799.open_shop
  L3_293802(A0_293799)
  local L2_293801 = A0_293799
end

L5_293776.on_to_shop_MouseButtonClick = L6_293777

function L6_293777(A0_293803)
  local L2_293804, L3_293805 = require("window.shop.shop_titans_modal")(), require("window.shop.shop_titans_modal")():show()
end

L5_293776.open_shop = L6_293777

function L6_293777(A0_293806, A1_293807)
  if A0_293806:chect_titans_pve() then
    if L1_293772.current_scene then
      L1_293772.current_scene:drop_modals()
    end
    if L1_293772.current_scene and L1_293772.current_scene.name ~= "TitansPveScene" then
      L1_293772:present("TitansPveScene")
    end
  else
    local L2_293808, L3_293809 = A0_293806.show_popup, A0_293806, A1_293807
    local L4_293810 = A1_293807, TRSTR
    L2_293808(L3_293809, L4_293810, TRSTR["titan.need_more_elemental_stone.wait"])
    local L5_293811 = TRSTR["titan.need_more_elemental_stone.wait"]
  end
end

L5_293776.on_to_scene_MouseButtonClick = L6_293777

function L6_293777(A0_293812, A1_293813, A2_293814)
  if not A0_293812.notification_popup then
    local L7_293819 = L4_293775, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", "", A0_293812.root
    local L8_293820 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/notification_popup.layout", "", A0_293812.root)
    L8_293820 = L8_293820[1]
    L7_293819 = L7_293819(L8_293820)
    A0_293812.notification_popup = L7_293819
  end
  L7_293819 = A0_293812.notification_popup
  L8_293820 = L7_293819
  L7_293819 = L7_293819.show_on_widget
  local L5_293817 = A1_293813, A2_293814
  L7_293819(L8_293820, L5_293817, A2_293814)
  local L6_293818 = A2_293814
end

L5_293776.show_popup = L6_293777
return L5_293776
