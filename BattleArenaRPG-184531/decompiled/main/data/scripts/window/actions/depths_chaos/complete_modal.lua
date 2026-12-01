local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.pvp_battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.resource_drop_label"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.actions"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "depths_chaos_complete_modal"
L14_1.parent_visible = true

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/depths_chaos/complete_window.layout"
  A0_2.time = 1
  A0_2.map_state = A1_2
  A0_2.by_gems = false
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.notification_popup = L1_2
  L1_2 = L12_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attack_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.attack_label = L1_2
  L1_2 = L13_1.configure_depths_chaos_attack_label
  L2_2 = A0_2.attack_label
  L1_2(L2_2)
  L1_2 = L12_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "gems_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gems_label = L1_2
  L1_2 = L13_1.configure_gems_label
  L2_2 = A0_2.gems_label
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_action_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.active
    if L4_2 then
      L4_2 = L3_2.end_at
      A0_2._end_action_time = L4_2
      L4_2 = L1_2.model
      L4_2 = L4_2.depths_chaos
      L6_2 = L4_2
      L5_2 = L4_2.get_coins_modifier
      L7_2 = L2_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = 1 < L5_2
      A0_2.is_mod = L6_2
      L7_2 = L4_2
      L6_2 = L4_2.get_scores_modifier
      L8_2 = L2_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = 1 < L6_2
      A0_2.scores_is_mod = L7_2
  end
  else
    A0_2._end_action_time = 0
  end
end

L14_1.set_end_time = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map_state
  if L1_2 == "completed" then
    L2_2 = A0_2
    L1_2 = A0_2.setup_finish_mod
    L1_2(L2_2)
  else
    L1_2 = A0_2.map_state
    if L1_2 == "continue" then
      L2_2 = A0_2
      L1_2 = A0_2.setup_continue_mod
      L1_2(L2_2)
    else
      L1_2 = A0_2.map_state
      if L1_2 == "loose" then
        L2_2 = A0_2
        L1_2 = A0_2.setup_loose_mod
        L1_2(L2_2)
      else
        L2_2 = A0_2
        L1_2 = A0_2.close
        L1_2(L2_2)
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_results
  L1_2(L2_2)
end

L14_1.setup_ui = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_team
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "restart"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "continue"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = false
  L3_2.visible = true
  L4_2 = TRSTR
  L4_2 = L4_2["depths_chaos.complete_map.text"]
  L1_2.caption = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 110
  L6_2 = L3_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "attack_label"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
end

L14_1.setup_continue_mod = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "restart"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_reset_cost
  L7_2 = L2_2
  L8_2 = A0_2.by_gems
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2.by_gems
  if L7_2 then
    L7_2 = L1_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    if L7_2 then
      goto lbl_28
    end
  end
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_depths_chaos_attack
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  ::lbl_28::
  if L5_2 > L7_2 then
    L8_2 = L9_1.colors
    L8_2 = L8_2.insufficient
    if L8_2 then
      goto lbl_35
    end
  end
  L8_2 = ""
  ::lbl_35::
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["paragon.restart_format"]
  L12_2 = L8_2
  L13_2 = L5_2
  L14_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.cost = L12_2
  L12_2 = A0_2.by_gems
  if L12_2 then
    L12_2 = TRSTR
    L12_2 = L12_2.icon_gems
    if L12_2 then
      goto lbl_53
    end
  end
  L12_2 = TRSTR
  L12_2 = L12_2.icon_depths_chaos_attack
  ::lbl_53::
  L10_2.currency = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L4_2.caption = L9_2
end

L14_1.update_restart_button = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_team
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "restart"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "continue"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = true
  L3_2.visible = false
  L4_2 = TRSTR
  L4_2 = L4_2["depths_chaos.complete_all_map.text"]
  L1_2.caption = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 110
  L6_2 = L2_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos.complete_all_map.title"]
  L4_2.caption = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_restart_button
  L5_2(L6_2)
end

L14_1.setup_finish_mod = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "checkbox_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L3_2 = A0_2
  L2_2 = A0_2.update_checkbox
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attack_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.by_gems
  L3_2 = not L3_2
  L2_2.visible = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "gems_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.by_gems
  L2_2.visible = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "label_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loose_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.depths_chaos_map
  L6_2 = L5_2.state
  L6_2 = L6_2.stage
  L8_2 = L5_2
  L7_2 = L5_2.get_info_data
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L10_2 = A0_2.by_gems
  if L10_2 then
    L10_2 = "depths_chaos.restart_gems_descr"
    if L10_2 then
      goto lbl_44
    end
  end
  L10_2 = "depths_chaos.restart_attack_descr"
  ::lbl_44::
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2[L10_2]
  L14_2 = "(#0fe7ff"
  L15_2 = L6_2
  L16_2 = "#ffffff)"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L12_2.page = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = TRSTR
  L12_2 = L12_2["depths_chaos.loose_map.text"]
  L13_2 = [[


]]
  L14_2 = L11_2
  L15_2 = [[


]]
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["depths_chaos.raid_results.text"]
  L19_2 = L6_2
  L20_2 = "/"
  L21_2 = L7_2
  L19_2 = L19_2 .. L20_2 .. L21_2
  L17_2.level_data = L19_2
  L19_2 = L8_2
  L20_2 = "/"
  L21_2 = L9_2
  L19_2 = L19_2 .. L20_2 .. L21_2
  L17_2.points_data = L19_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
  L3_2.caption = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "restart"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "continue"
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.visible = true
  L13_2.visible = false
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  L15_2 = 208
  L16_2 = L12_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L12_2.position = L14_2
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "wnd_caption"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = TRSTR
  L15_2 = L15_2["depths_chaos.loose_map.title"]
  L14_2.caption = L15_2
  L16_2 = L14_2
  L15_2 = L14_2.setProperty
  L17_2 = "TextColour"
  L18_2 = "#ff2400"
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = A0_2
  L15_2 = A0_2.update_restart_button
  L15_2(L16_2)
end

L14_1.setup_loose_mod = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "checkbox_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "checkbox"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "selector"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.by_gems
  L2_2.visible = L3_2
  L3_2 = A0_2.by_gems
  if L3_2 then
    L3_2 = "#ffffff"
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = "#969696"
  ::lbl_20::
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "checkbox_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.setProperty
  L7_2 = "TextColour"
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
end

L14_1.update_checkbox = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "results_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos_map
  L5_2 = L4_2.state
  L5_2 = L5_2.scores
  L6_2 = L4_2.state
  L6_2 = L6_2.coins
  L7_2 = L4_2.state
  L7_2 = L7_2.coins2
  if L5_2 <= 0 and L6_2 <= 0 then
    L1_2.visible = false
    L8_2 = A0_2.root
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = A0_2.root
    L10_2 = L10_2.width
    L11_2 = A0_2.root
    L11_2 = L11_2.height
    L11_2 = L11_2 - 48
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.center_root
    L8_2(L9_2)
    return
  end
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "result_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = A0_2.is_mod
  if L10_2 then
    L10_2 = L9_1.colors
    L10_2 = L10_2.attrib_base
    if L10_2 then
      goto lbl_46
    end
  end
  L10_2 = ""
  ::lbl_46::
  L11_2 = A0_2.scores_is_mod
  if L11_2 then
    L11_2 = L9_1.colors
    L11_2 = L11_2.attrib_base
    if L11_2 then
      goto lbl_54
    end
  end
  L11_2 = ""
  ::lbl_54::
  if 0 < L5_2 then
    L13_2 = L8_2
    L12_2 = L8_2.createWidget
    L14_2 = "ItemWidget"
    L15_2 = "nx_item_29x27_text"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = 0
    L18_2 = 0
    L19_2 = 29
    L20_2 = 27
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2()
    L18_2 = ""
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = L10_1.resource_cell
    L14_2 = L12_2
    L15_2 = {}
    L15_2.resource_name = "depths_chaos_scores"
    L16_2 = L3_1.int_to_string
    L17_2 = L5_2
    L16_2 = L16_2(L17_2)
    if not L16_2 then
      L16_2 = 1
    end
    L15_2.amount = L16_2
    L13_2(L14_2, L15_2)
    L14_2 = L12_2
    L13_2 = L12_2.findSkinWidget
    L15_2 = "x_value"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L11_2
    L15_2 = "x"
    L16_2 = L3_1.int_to_string
    L17_2 = L5_2
    L16_2 = L16_2(L17_2)
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.caption = L14_2
    L12_2.inheritsPick = false
    L15_2 = L12_2
    L14_2 = L12_2.eventMouseButtonPressed
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["depths_chaos.start_point.top_points_popup"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L9_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  if 0 < L6_2 then
    L13_2 = L8_2
    L12_2 = L8_2.createWidget
    L14_2 = "ItemWidget"
    L15_2 = "nx_item_29x27_text"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = 0
    L18_2 = 0
    L19_2 = 29
    L20_2 = 27
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2()
    L18_2 = ""
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = L10_1.resource_cell
    L14_2 = L12_2
    L15_2 = {}
    L15_2.resource_name = "depths_chaos_coins"
    L15_2.amount = nil
    L13_2(L14_2, L15_2)
    L14_2 = L12_2
    L13_2 = L12_2.findSkinWidget
    L15_2 = "x_value"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L10_2
    L15_2 = "x"
    L16_2 = L3_1.int_to_string
    L17_2 = L6_2
    L16_2 = L16_2(L17_2)
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.caption = L14_2
    L12_2.inheritsPick = false
    L15_2 = L12_2
    L14_2 = L12_2.eventMouseButtonPressed
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.depths_chaos_coins
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L9_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  if 0 < L7_2 then
    L12_2 = 0
    L13_2 = tonumber
    L14_2 = L3_2.state
    L14_2 = L14_2.map_win
    L13_2 = L13_2(L14_2)
    if L13_2 == 1 then
      L13_2 = ipairs
      L14_2 = L7_1.depths_chaos_first_rewards
      L14_2 = L14_2.by_num_sorted
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = L17_2.type
        L19_2 = L8_1.reward_type
        L19_2 = L19_2.depths_chaos_coins2
        if L18_2 == L19_2 then
          L18_2 = L17_2.amount
          L12_2 = L12_2 + L18_2
        end
      end
    end
    L7_2 = L7_2 - L12_2
    L14_2 = L8_2
    L13_2 = L8_2.createWidget
    L15_2 = "ItemWidget"
    L16_2 = "nx_item_29x27_text"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = 0
    L19_2 = 0
    L20_2 = 29
    L21_2 = 27
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = ""
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = L10_1.resource_cell
    L15_2 = L13_2
    L16_2 = {}
    L16_2.resource_name = "depths_chaos_coins2"
    L16_2.amount = nil
    L14_2(L15_2, L16_2)
    L15_2 = L13_2
    L14_2 = L13_2.findSkinWidget
    L16_2 = "x_value"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = "x"
    L16_2 = L3_1.int_to_string
    L17_2 = L7_2
    L16_2 = L16_2(L17_2)
    L15_2 = L15_2 .. L16_2
    L14_2.caption = L15_2
    L13_2.inheritsPick = false
    L16_2 = L13_2
    L15_2 = L13_2.eventMouseButtonPressed
    
    function L17_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.depths_chaos_coins2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L9_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    if 0 < L12_2 then
      L16_2 = L8_2
      L15_2 = L8_2.createWidget
      L17_2 = "ItemWidget"
      L18_2 = "nx_item_29x27_text"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = 0
      L21_2 = 0
      L22_2 = 29
      L23_2 = 27
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2()
      L21_2 = ""
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L13_2 = L15_2
      L15_2 = L10_1.resource_cell
      L16_2 = L13_2
      L17_2 = {}
      L17_2.resource_name = "depths_chaos_coins2"
      L17_2.amount = nil
      L15_2(L16_2, L17_2)
      L16_2 = L13_2
      L15_2 = L13_2.findSkinWidget
      L17_2 = "x_value"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = "x"
      L17_2 = L3_1.int_to_string
      L18_2 = L12_2
      L17_2 = L17_2(L18_2)
      L16_2 = L16_2 .. L17_2
      L15_2.caption = L16_2
      L13_2.inheritsPick = false
      L17_2 = L13_2
      L16_2 = L13_2.eventMouseButtonPressed
      
      function L18_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2.notification_popup
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = A0_3
        L4_3 = TRSTR
        L4_3 = L4_3.boss_depths_chaos_coins2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L16_2(L17_2, L18_2)
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L9_2
      L18_2 = L13_2
      L16_2(L17_2, L18_2)
    end
  end
  L12_2 = L4_1.center_widgets_in_container_h
  L13_2 = L8_2
  L14_2 = L9_2
  L15_2 = 6
  L16_2 = nil
  L12_2(L13_2, L14_2, L15_2, L16_2)
end

L14_1.setup_results = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.object
  if L2_2 then
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  L1_2.object = L2_2
  L3_2 = L2_1.instance
  L4_2 = L3_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_user_used_squad
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.sort_hero_list
  L6_2 = L4_2
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_1.units
    L13_2 = L13_2.by_id
    L14_2 = L12_2.id
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2.unit_type
    L15_2 = L8_1.unit_type
    L15_2 = L15_2.pet
    if L14_2 == L15_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L6_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
    else
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
      L7_2 = L7_2 + 1
    end
  end
  if 0 < L7_2 then
    L8_2 = {}
    L9_2 = 40
    L10_2 = L7_2 % 2
    if L10_2 == 0 then
      L10_2 = L7_2 * 0.5
      L11_2 = 1
      L12_2 = L10_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        if L14_2 == 1 then
          L15_2 = L9_2 * 0.5
          L8_2[1] = L15_2
          L15_2 = -L9_2
          L15_2 = L15_2 * 0.5
          L8_2[2] = L15_2
        else
          L15_2 = L8_2[1]
          L16_2 = L15_2 + L9_2
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L8_2
          L19_2 = 1
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L8_2
          L19_2 = -L16_2
          L17_2(L18_2, L19_2)
        end
      end
    else
      L8_2[1] = 0
      L10_2 = L7_2 - 1
      L10_2 = L10_2 * 0.5
      L11_2 = 1
      L12_2 = L10_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = L8_2[1]
        L16_2 = L15_2 + L9_2
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L8_2
        L19_2 = 1
        L20_2 = L16_2
        L17_2(L18_2, L19_2, L20_2)
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L8_2
        L19_2 = -L16_2
        L17_2(L18_2, L19_2)
      end
    end
    L10_2 = ipairs
    L11_2 = L6_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L7_1.units
      L15_2 = L15_2.by_id
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L15_2.skelet
      L17_2 = L9_1.get_skelet_fly_tr
      L18_2 = L16_2
      L17_2 = L17_2(L18_2)
      L18_2 = L4_1.create_delayed_container
      L19_2 = {}
      L20_2 = {}
      L21_2 = 0
      L22_2 = 0
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L19_2.pos = L20_2
      L18_2 = L18_2(L19_2)
      L20_2 = L18_2
      L19_2 = L18_2.GetTransformModificator
      L19_2 = L19_2(L20_2)
      L20_2 = Sandbox
      L20_2 = L20_2.Vector2f
      L21_2 = L1_2.width
      L21_2 = L21_2 * 0.5
      L22_2 = L8_2[1]
      L21_2 = L21_2 + L22_2
      L21_2 = L21_2 - 20
      L22_2 = L17_2 + 50
      L20_2 = L20_2(L21_2, L22_2)
      L19_2.Translate = L20_2
      L20_2 = L5_1.load_skeleton_animation
      L21_2 = {}
      L22_2 = L7_1
      L23_2 = L22_2
      L22_2 = L22_2.get_animations_info
      L24_2 = L16_2
      L22_2 = L22_2(L23_2, L24_2)
      L22_2 = L22_2.scale
      L22_2 = L22_2 * 0.8
      L21_2.scale = L22_2
      L21_2.skelet = L16_2
      L21_2.shared = true
      L20_2 = L20_2(L21_2)
      L22_2 = L18_2
      L21_2 = L18_2.AddObject
      L23_2 = L20_2.container
      L21_2(L22_2, L23_2)
      L21_2 = L20_2.controller
      L22_2 = L21_2
      L21_2 = L21_2.StartAnimation
      L23_2 = "Idle"
      L24_2 = 0
      L21_2(L22_2, L23_2, L24_2)
      L22_2 = L2_2
      L21_2 = L2_2.AddObject
      L23_2 = L18_2
      L21_2(L22_2, L23_2)
      L21_2 = A0_2.thread
      L22_2 = L21_2
      L21_2 = L21_2.AddThread
      L23_2 = L20_2.controller
      L21_2(L22_2, L23_2)
    end
    L10_2 = ipairs
    L11_2 = L5_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L7_1.units
      L15_2 = L15_2.by_id
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L7_1
      L17_2 = L16_2
      L16_2 = L16_2.find_default_skin
      L18_2 = L14_2.id
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L17_2 = L16_2.skelet
        if L17_2 then
          goto lbl_185
        end
      end
      L17_2 = L15_2.skelet
      ::lbl_185::
      L18_2 = L14_2.active_skin
      if L18_2 then
        L18_2 = L14_2.active_skin
        if L18_2 ~= 0 then
          L18_2 = L7_1.skins
          L18_2 = L18_2.by_id
          L19_2 = L14_2.active_skin
          L18_2 = L18_2[L19_2]
          if L18_2 then
            L19_2 = L18_2.skelet
            L17_2 = L19_2 or L17_2
            if not L19_2 then
            end
          end
        end
      end
      L18_2 = L9_1.get_skelet_fly_tr
      L19_2 = L17_2
      L18_2 = L18_2(L19_2)
      L19_2 = L4_1.create_delayed_container
      L20_2 = {}
      L21_2 = {}
      L22_2 = 0
      L23_2 = 0
      L21_2[1] = L22_2
      L21_2[2] = L23_2
      L20_2.pos = L21_2
      L19_2 = L19_2(L20_2)
      L21_2 = L19_2
      L20_2 = L19_2.GetTransformModificator
      L20_2 = L20_2(L21_2)
      L21_2 = L8_2[L13_2]
      if not L21_2 then
        L21_2 = 0
      end
      L22_2 = Sandbox
      L22_2 = L22_2.Vector2f
      L23_2 = L1_2.width
      L23_2 = L23_2 * 0.5
      L23_2 = L23_2 + L21_2
      L24_2 = L1_2.height
      L24_2 = L24_2 + L18_2
      L24_2 = L24_2 - 10
      L22_2 = L22_2(L23_2, L24_2)
      L20_2.Translate = L22_2
      L22_2 = L5_1.load_skeleton_animation
      L23_2 = {}
      L24_2 = L7_1
      L25_2 = L24_2
      L24_2 = L24_2.get_animations_info
      L26_2 = L17_2
      L24_2 = L24_2(L25_2, L26_2)
      L24_2 = L24_2.scale
      L24_2 = L24_2 * 0.8
      L23_2.scale = L24_2
      L23_2.skelet = L17_2
      L23_2.shared = true
      L22_2 = L22_2(L23_2)
      L24_2 = L19_2
      L23_2 = L19_2.AddObject
      L25_2 = L22_2.container
      L23_2(L24_2, L25_2)
      L23_2 = L22_2.controller
      L24_2 = L23_2
      L23_2 = L23_2.StartAnimation
      L25_2 = "Cheer"
      L26_2 = 0
      L23_2(L24_2, L25_2, L26_2)
      L24_2 = L2_2
      L23_2 = L2_2.AddObject
      L25_2 = L19_2
      L23_2(L24_2, L25_2)
      L23_2 = A0_2.thread
      L24_2 = L23_2
      L23_2 = L23_2.AddThread
      L25_2 = L22_2.controller
      L23_2(L24_2, L25_2)
    end
  end
end

L14_1.fill_team = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1.baseclass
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
    L2_2 = L2_1.instance
    L3_2 = A0_2._end_action_time
    if L3_2 then
      L3_2 = A0_2._end_action_time
      L5_2 = L2_2
      L4_2 = L2_2.server_time
      L4_2 = L4_2(L5_2)
      if L3_2 <= L4_2 then
        A0_2.accepted = nil
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      end
    end
  end
end

L14_1.update = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos
  L6_2 = L4_2
  L5_2 = L4_2.get_reset_cost
  L7_2 = L3_2
  L8_2 = A0_2.by_gems
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2.by_gems
  if L7_2 then
    L7_2 = L2_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    if L5_2 > L7_2 then
      L8_2 = L13_1.need_more_gems
      L9_2 = {}
      L9_2.cost = L5_2
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_restart_button
        L0_3(L1_3)
      end
      
      L9_2.wait_callback = L10_2
      L8_2(L9_2)
      return
    end
  else
    L7_2 = L2_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_depths_chaos_attack
    L9_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2)
    if L5_2 > L7_2 then
      L8_2 = L13_1.add_depths_chaos_attack
      L9_2 = {}
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_restart_button
        L0_3(L1_3)
      end
      
      L9_2.wait_callback = L10_2
      L8_2(L9_2)
      return
    end
  end
  L7_2 = A0_2.by_gems
  if L7_2 then
    L7_2 = "gems_restart"
    if L7_2 then
      goto lbl_47
    end
  end
  L7_2 = "restart"
  ::lbl_47::
  A0_2.accepted = L7_2
  L9_2 = A0_2
  L8_2 = A0_2.close
  L8_2(L9_2)
end

L14_1.on_restart_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.accepted = "continue"
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L14_1.on_continue_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.by_gems
  L2_2 = not L2_2
  A0_2.by_gems = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_checkbox
  L2_2(L3_2)
  L2_2 = A0_2.map_state
  if L2_2 == "loose" then
    L3_2 = A0_2
    L2_2 = A0_2.setup_loose_mod
    L2_2(L3_2)
  end
end

L14_1.on_checkbox_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.attack_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.gems_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L15_1
return L14_1
