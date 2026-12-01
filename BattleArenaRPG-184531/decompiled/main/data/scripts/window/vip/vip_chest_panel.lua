local L0_305691, L6_305697 = require, "utils.common"
L0_305691 = L0_305691(L6_305697)
L6_305697 = require
local L6_305697, L2_305693 = L6_305697("ui.anim.chest"), "ui.anim.chest"
L2_305693 = require
local L2_305693, L3_305694 = L2_305693("model.commands"), "model.commands"
L3_305694 = require
local L3_305694, L4_305695 = L3_305694("client.context"), "client.context"
L4_305695 = require
L4_305695 = L4_305695("client.utils")
local L5_305696 = L0_305691.class()

function L5_305696._init(A0_305698, A1_305699, A2_305700, A3_305701, A4_305702)
  A0_305698._modal = A1_305699
  A0_305698.compact_mode = A3_305701
  A4_305702 = A4_305702 or A2_305700:findWidget("_Main")
  if A0_305698.compact_mode then
    A0_305698.vip_gui = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/vip_shop/vip_panel_compact.layout", "", A4_305702)[1]
  else
    local L9_305707 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/vip_shop/vip_panel.layout", "", A4_305702)
    L9_305707 = L9_305707[1]
    A0_305698.vip_gui = L9_305707
  end
  A0_305698._root = A2_305700
  L9_305707 = L1_305692
  L9_305707 = L9_305707()
  A0_305698._chest = L9_305707
  L9_305707 = A0_305698._root
  L9_305707 = L9_305707.findWidget
  L9_305707 = L9_305707(L9_305707, "chest_button")
  L9_305707 = L9_305707.eventMouseButtonClick
  L9_305707(L9_305707, function()
    A0_305698:on_open_chest_MouseButtonClick()
    local L1_305708 = A0_305698.on_open_chest_MouseButtonClick
  end)
  L9_305707 = A0_305698._root
  L9_305707 = L9_305707.findWidget
  L9_305707 = L9_305707(L9_305707, "open_chest")
  if L9_305707 then
    L9_305707.visible = true
    L9_305707:eventMouseButtonClick(function()
      A0_305698:on_open_chest_MouseButtonClick()
      local L1_305709 = A0_305698.on_open_chest_MouseButtonClick
    end)
  end
  local L6_305704 = A0_305698._root.findWidget, A0_305698._root, "upgrade_vip"
  L6_305704 = L6_305704(A0_305698._root, "upgrade_vip")
  if L6_305704 then
    local L7_305705, L8_305706 = L6_305704.eventMouseButtonClick, L6_305704, function()
      A0_305698:on_upgrade_vip_MouseButtonClick()
      local L1_305710 = A0_305698.on_upgrade_vip_MouseButtonClick
    end
    L7_305705(L8_305706, function()
      A0_305698:on_upgrade_vip_MouseButtonClick()
      local L1_305710 = A0_305698.on_upgrade_vip_MouseButtonClick
    end)
  end
end

function L5_305696.setup_chest(A0_305711, A1_305712)
  local L2_305713, L3_305714 = A0_305711._root.findWidget, A0_305711._root, "scene"
  L2_305713 = L2_305713(L3_305714, "scene")
  L3_305714 = tonumber
  L3_305714 = L3_305714(L2_305713:getUserString("Scale"))
  L3_305714 = L3_305714 or 0.25
  local L7_305718 = A0_305711._chest.load
  L7_305718(A0_305711._chest, {
    type = A1_305712.type,
    widget = L2_305713,
    shadow = true,
    scale = L3_305714
  })
  L7_305718 = L2_305713.object
  L7_305718 = L7_305718.GetTransformModificator
  local L7_305718, L5_305716 = L7_305718(L7_305718), L7_305718
  L5_305716 = {
    L2_305713.width / 2,
    L2_305713.height
  }
  L7_305718.Translate = L5_305716
end

function L5_305696.fill_panel(A0_305719, A1_305720)
  local L2_305721 = A0_305719._root.findWidget, A0_305719._root, "current_vip_panel"
  L2_305721 = L2_305721(A0_305719._root, "current_vip_panel")
  local L3_305722 = A0_305719._root.findWidget, A0_305719._root, "open_chest"
  L3_305722 = L3_305722(A0_305719._root, "open_chest")
  local L4_305723 = A0_305719._root.findWidget, A0_305719._root, "open_chest_label"
  L4_305723 = L4_305723(A0_305719._root, "open_chest_label")
  local L5_305724 = A0_305719._root.findWidget, A0_305719._root, "chest_button"
  L5_305724 = L5_305724(A0_305719._root, "chest_button")
  local L6_305725 = A0_305719._root.findWidget, A0_305719._root, "red_dot"
  L6_305725 = L6_305725(A0_305719._root, "red_dot")
  local L7_305726 = A1_305720:get_vip_rewards_available()
  local L8_305727, L9_305728 = A0_305719._chest.play, A0_305719._chest
  local L10_305729 = L7_305726 and "chest_ready" or "static", true
  L8_305727(L9_305728, L10_305729, true)
  local L11_305730 = true
  if L2_305721 then
    L8_305727 = not L7_305726
    L2_305721.visible = L8_305727
  end
  L4_305723.visible = L7_305726
  L5_305724.visible = L7_305726
  if L6_305725 then
    L6_305725.visible = L7_305726
  end
  if L3_305722 then
    L3_305722.visible = L7_305726
  end
  return L7_305726
end

function L5_305696.update(A0_305731)
  local L1_305732, L2_305733
  L1_305732 = L3_305694.instance
  L1_305732 = L1_305732.model
  L1_305732 = L1_305732.user
  L2_305733 = L1_305732.get_vip_chest
  L2_305733 = L2_305733(L1_305732, L3_305694.instance:server_time())
  A0_305731:setup_chest(L2_305733)
  local L3_305734, L4_305735 = A0_305731.fill_panel, A0_305731, L1_305732
  local L3_305734, L5_305736 = L3_305734(L4_305735, L1_305732), L1_305732
  return L3_305734
end

function L5_305696.on_open_chest_MouseButtonClick(A0_305737, ...)
  local L1_305738 = require, "window.vip.vip_chest_opening_modal"
  local L1_305738, L2_305739 = L1_305738("window.vip.vip_chest_opening_modal"), "window.vip.vip_chest_opening_modal"
  L2_305739 = L2_305693.open_vip_chest
  L2_305739 = L2_305739({})
  local L3_305740, L4_305741 = L3_305694.instance.execute_drop, L3_305694.instance, L2_305739
  L3_305740 = L3_305740(L4_305741, L2_305739)
  if not L3_305740 then
    return
  end
  L4_305741 = {}
  L4_305741.mechanics = "new_vip_level_bonus_chest"
  L4_305741.k2 = L3_305694.instance.model.user.pvp_arena.league
  L4_305741.k3 = L3_305694.instance.model.user:get_vip_level()
  local L5_305742, L6_305743 = application.stat.send_event, application.stat, "chest_open"
  local L7_305744 = "chest_open", L4_305741
  L5_305742(L6_305743, L7_305744, L4_305741)
  L5_305742 = L2_305739.chest
  L6_305743 = {L7_305744}
  L7_305744 = L2_305739.rewards
  L7_305744 = L4_305695.stat_rewards
  L7_305744(L6_305743, L0_305691.merge(L4_305741, {
    mechanics = "new_vip_level_bonus"
  }))
  L7_305744 = {}
  L7_305744.chest_pos = A0_305737._chest:get_absolute_position()
  L7_305744.scale = A0_305737._chest:get_scale()
  L7_305744.type = L5_305742.type
  L7_305744.size = L5_305742.size
  L7_305744.league = L5_305742.league
  local L10_305747 = L1_305738, L7_305744, L6_305743, L3_305740
  local L10_305747, L11_305748 = L10_305747(L7_305744, L6_305743, L3_305740), L7_305744
  L11_305748 = L10_305747
  L10_305747 = L10_305747.show
  L10_305747(L11_305748)
end

function L5_305696.on_upgrade_vip_MouseButtonClick(A0_305749, ...)
  local L1_305750 = require, "window.vip.vip_shop_modal"
  local L1_305750, L2_305751 = L1_305750("window.vip.vip_shop_modal"), "window.vip.vip_shop_modal"
  L2_305751 = A0_305749._modal
  L2_305751 = L2_305751._prev_modal
  if L2_305751 and L2_305751.is_a[L1_305750] then
    A0_305749._modal:close()
  else
    A0_305749._modal:close({mute = true})
    local L5_305754 = A0_305749._modal.close
    L5_305754 = L1_305750
    L5_305754 = L5_305754()
    L5_305754 = L5_305754.show
    L5_305754(L5_305754)
    local L4_305753 = L5_305754
  end
end

function L5_305696.hide_vip_up(A0_305755)
  local L1_305756, L2_305757 = A0_305755._root.findWidget, A0_305755._root, "upgrade_vip"
  local L1_305756, L3_305758 = L1_305756(L2_305757, "upgrade_vip"), "upgrade_vip"
  if L1_305756 then
    L1_305756.visible = false
  end
end

return L5_305696
