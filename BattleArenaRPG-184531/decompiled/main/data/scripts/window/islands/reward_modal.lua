local L0_266752 = require, "utils.common"
local L0_266752, L1_266753 = L0_266752("utils.common"), "utils.common"
L1_266753 = require
local L1_266753, L2_266754 = L1_266753("ui.modal_base"), "ui.modal_base"
L2_266754 = require
local L2_266754, L3_266755 = L2_266754("ui.string"), "ui.string"
L3_266755 = require
local L3_266755, L4_266756 = L3_266755("ui.utils"), "ui.utils"
L4_266756 = require
local L4_266756, L5_266757 = L4_266756("model.constants"), "model.constants"
L5_266757 = require
local L5_266757, L6_266758 = L5_266757("model.drop"), "model.drop"
L6_266758 = require
local L6_266758, L7_266759 = L6_266758("ui.anim.chest"), "ui.anim.chest"
L7_266759 = require
L7_266759 = L7_266759("window.islands.chest_info_modal")
local L8_266760 = L0_266752.class, L1_266753
local L8_266760, L9_266761 = L8_266760(L1_266753), L1_266753
L8_266760.name = "islands_rewards_modal"

function L9_266761(A0_266762, A1_266763, A2_266764, A3_266765, A4_266766, A5_266767)
  local L6_266768 = L8_266760.baseclass._init, A0_266762
  L6_266768(A0_266762)
  local L7_266769 = A0_266762
  A0_266762.layout = "ui/islands/reward_window.layout"
  L6_266768 = A1_266763.currency
  A0_266762._currency = L6_266768
  L6_266768 = A5_266767 or 0
  A0_266762._amount = L6_266768
  A0_266762._drop = A2_266764
  A0_266762.chest = A3_266765
  A0_266762.chest_rewards = A4_266766
end

L8_266760._init = L9_266761

function L9_266761(A0_266770)
  L8_266760.baseclass.on_show(A0_266770)
  A0_266770.loot_widget = A0_266770.chest and A0_266770.root:findWidget("loot_with_chest") or A0_266770.root:findWidget("loot_no_chest")
  A0_266770.loot_widget.visible = true
  local L1_266771 = A0_266770.loot_widget.findWidget, A0_266770.loot_widget, "loot"
  L1_266771 = L1_266771(A0_266770.loot_widget, "loot")
  local L2_266772 = L2_266754.int_to_string(A0_266770._amount), TRSTR
  L2_266772 = L2_266772 .. TRSTR["icon_" .. L4_266756.currency._tostring[A0_266770._currency]]
  L1_266771.caption = L2_266772
  L2_266772 = L4_266756.reward_type
  L2_266772 = L2_266772._tostring
  L2_266772 = L2_266772[L5_266757.currency_to_reward_type(A0_266770._currency)]
  L1_266771:setUserString("create_fireworks", L2_266772)
  L1_266771:setUserString("item_amount", A0_266770._amount)
  if A0_266770.chest then
    local L3_266773 = A0_266770.loot_widget.findWidget, A0_266770.loot_widget, "chest"
    local L3_266773, L5_266775 = L3_266773(A0_266770.loot_widget, "chest"), A0_266770.loot_widget
    L5_266775 = L6_266758
    L5_266775 = L5_266775()
    local L9_266779 = 0.33, L5_266775.load, L5_266775, {
      type = A0_266770.chest.type,
      widget = L3_266773,
      shadow = true,
      pos = {
        L3_266773.width / 2,
        L3_266773.height - 13
      },
      scale = L9_266779
    }, {
      L3_266773.width / 2,
      L3_266773.height - 13
    }, L3_266773.width
    local L10_266780 = L5_266775.load, L5_266775, {
      type = A0_266770.chest.type,
      widget = L3_266773,
      shadow = true,
      pos = {
        L3_266773.width / 2,
        L3_266773.height - 13
      },
      scale = L9_266779
    }, {
      L3_266773.width / 2,
      L3_266773.height - 13
    }, L3_266773.width / 2, L3_266773.height
    local L11_266781 = L5_266775
    L10_266780(L11_266781, {
      type = A0_266770.chest.type,
      widget = L3_266773,
      shadow = true,
      pos = {
        L3_266773.width / 2,
        L3_266773.height - 13
      },
      scale = L9_266779
    })
    L10_266780 = A0_266770.chest
    L10_266780.anim = L5_266775
    L10_266780 = A0_266770.chest
    L10_266780 = L10_266780.anim
    L11_266781 = L10_266780
    L10_266780 = L10_266780.play
    L10_266780(L11_266781, "static")
    L10_266780 = A0_266770.loot_widget
    L11_266781 = L10_266780
    L10_266780 = L10_266780.findWidget
    L10_266780 = L10_266780(L11_266781, "chests_container")
    L11_266781 = L10_266780
    L10_266780 = L10_266780.eventMouseButtonClick
    L10_266780(L11_266781, function()
      local L2_266784 = A0_266770.start_thread
      local L1_266783 = A0_266770, function()
        A0_266770:on_chest_click()
        local L1_266785 = A0_266770.on_chest_click
      end
      L2_266784(L1_266783, function()
        A0_266770:on_chest_click()
        local L1_266785 = A0_266770.on_chest_click
      end)
    end)
  end
end

L8_266760.on_show = L9_266761

function L9_266761(A0_266786)
  if A0_266786.chest then
    local L5_266791 = A0_266786.animate_open, A0_266786, A0_266786.chest.anim, A0_266786.chest.type, A0_266786.chest_rewards, A0_266786.chest
    local L6_266792 = A0_266786, A0_266786.chest.anim, A0_266786.chest.type, A0_266786.chest_rewards, A0_266786.chest.level, A0_266786._drop
    L5_266791(L6_266792, A0_266786.chest.anim, A0_266786.chest.type, A0_266786.chest_rewards, A0_266786.chest.level, A0_266786._drop)
    local L7_266793 = A0_266786.chest.anim
  end
  L5_266791 = A0_266786._drop
  if L5_266791 then
    L5_266791 = L3_266755.drop_rewards_widget
    L6_266792 = A0_266786.loot_widget
    L7_266793 = L6_266792
    L6_266792 = L6_266792.findWidget
    L6_266792 = L6_266792(L7_266793, "loot")
    L7_266793 = A0_266786._drop
    L5_266791(L6_266792, L7_266793)
  end
  L5_266791 = L8_266760.baseclass
  L5_266791 = L5_266791.on_close
  L6_266792 = A0_266786
  L5_266791(L6_266792)
end

L8_266760.on_close = L9_266761

function L9_266761(A0_266794, ...)
  A0_266794:close()
end

L8_266760.on_take_MouseButtonClick = L9_266761

function L9_266761(A0_266795, A1_266796, A2_266797, A3_266798, A4_266799, A5_266800)
  local L6_266801, L7_266802, L8_266803 = A0_266795.start_thread, A0_266795, function()
    local L0_266804
    L0_266804 = {}
    L0_266804.scale = A1_266796:get_scale()
    L0_266804.chest_pos = A1_266796:get_absolute_position()
    L0_266804.type = A2_266797
    L0_266804.league = A4_266799
    local L1_266805 = require("window.vip.vip_chest_opening_modal"), L0_266804
    local L1_266805, L4_266808 = L1_266805(L0_266804, {A3_266798}, A5_266800), L0_266804
    L4_266808 = L1_266805.show
    L4_266808(L1_266805)
    L4_266808 = L1_266805.wait_close
    L4_266808(L1_266805)
    local L3_266807 = L1_266805
  end
  L6_266801(L7_266802, L8_266803)
end

L8_266760.animate_open = L9_266761

function L9_266761(A0_266809)
  local L1_266810 = L7_266759, A0_266809.chest
  L1_266810 = L1_266810(A0_266809.chest.type)
  L1_266810:show()
  L1_266810:wait_close()
  local L2_266811, L3_266812 = L1_266810.wait_close, L1_266810
end

L8_266760.on_chest_click = L9_266761
return L8_266760
