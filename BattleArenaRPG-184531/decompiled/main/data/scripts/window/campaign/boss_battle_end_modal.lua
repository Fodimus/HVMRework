local L0_228618 = require, "utils.common"
local L0_228618, L1_228619 = L0_228618("utils.common"), "utils.common"
L1_228619 = require
local L1_228619, L2_228620 = L1_228619("model.defs"), "model.defs"
L2_228620 = require
local L2_228620, L3_228621 = L2_228620("model.constants"), "model.constants"
L3_228621 = require
local L3_228621, L4_228622 = L3_228621("ui.string"), "ui.string"
L4_228622 = require
local L4_228622, L5_228623 = L4_228622("ui.utils"), "ui.utils"
L5_228623 = require
local L5_228623, L6_228624 = L5_228623("ui.anim.chest"), "ui.anim.chest"
L6_228624 = require
L6_228624 = L6_228624("window.battle_end_modal")
local L7_228625 = L0_228618.class, L6_228624
local L7_228625, L8_228626 = L7_228625(L6_228624), L6_228624
L7_228625.name = "boss_battle_end"

function L8_228626(A0_228627, A1_228628, A2_228629)
  local L3_228630 = L7_228625.baseclass._init, A0_228627
  local L4_228631 = A0_228627, "pve_boss"
  local L5_228632 = "pve_boss", A1_228628
  local L6_228633 = A1_228628, A2_228629
  L3_228630(L4_228631, L5_228632, L6_228633, A2_228629)
  local L7_228634 = A2_228629
  A0_228627.layout = "ui/battle_end/boss_window.layout"
  L3_228630 = A1_228628.log
  L3_228630 = L3_228630.result
  L4_228631 = L2_228620.battle_result_code
  L4_228631 = L4_228631.win
  L3_228630 = L3_228630 == L4_228631
  A0_228627.win = L3_228630
end

L7_228625._init = L8_228626

function L8_228626(A0_228635)
  L7_228625.baseclass.baseclass.on_show(A0_228635)
  A0_228635:setup_reward_window()
  if A0_228635.data.win then
  else
    local L2_228636, L3_228637 = A0_228635.data.win, A0_228635:setup_lose()
  end
end

L7_228625.on_show = L8_228626

function L8_228626(A0_228638)
  A0_228638.root:findWidget("victory_block").visible = true
  local L1_228639 = A0_228638.root.findWidget, A0_228638.root, "header_font_v"
  L1_228639 = L1_228639(A0_228638.root, "header_font_v")
  L1_228639.visible = true
  L1_228639 = A0_228638.data
  L1_228639 = L1_228639.chest
  if not L1_228639 then
    return
  end
  L1_228639 = A0_228638.data
  L1_228639 = L1_228639.chest
  L1_228639 = L1_228639.type
  local L2_228640, L3_228641 = A0_228638.root.findWidget, A0_228638.root, "chest"
  L2_228640 = L2_228640(L3_228641, "chest")
  L3_228641 = A0_228638.data
  L3_228641 = L3_228641.chest
  L3_228641 = L3_228641.level
  local L4_228642 = L5_228623()
  L4_228642:load({
    type = L1_228639,
    widget = L2_228640,
    pos = {
      L2_228640.width / 2,
      L2_228640.height * 0.75
    },
    scale = 0.45,
    thread = A0_228638.thread
  })
  A0_228638._chest = L4_228642
  local L5_228643 = A0_228638.root.findWidget, A0_228638.root, "league_label"
  L5_228643 = L5_228643(A0_228638.root, "league_label")
  local L11_228649 = L0_228618.format, {
    TRSTR["pvp_arena.chest_descr"]
  }, TRSTR["pvp_arena.chest_descr"], TRSTR, "chest.", L1_228639, ".name"
  local L12_228650 = {
    TRSTR["pvp_arena.chest_descr"]
  }, TRSTR["pvp_arena.chest_descr"], TRSTR, "chest." .. L1_228639 .. ".name"
  L12_228650.chest_type = TRSTR["chest." .. L1_228639 .. ".name"]
  L12_228650.chest_level = L3_228641
  L11_228649 = L11_228649(L12_228650)
  L5_228643.caption = L11_228649
  L12_228650 = L4_228642
  L11_228649 = L4_228642.play
  local L8_228646 = "static", true
  L11_228649(L12_228650, L8_228646, true)
  local L9_228647 = true
end

L7_228625.setup_victory = L8_228626

function L8_228626(A0_228651)
  return A0_228651._chest_info
end

L7_228625.get_drop_chest = L8_228626

function L8_228626(A0_228652, ...)
  if A0_228652.data.chest then
    local L3_228655 = {
      type = A0_228652.data.chest.type,
      scale = A0_228652._chest:get_scale()
    }, A0_228652._chest:get_absolute_position()
    L3_228655.pos = A0_228652._chest:get_absolute_position()
    A0_228652._chest_info = L3_228655
  end
  L3_228655 = A0_228652._chest
  if L3_228655 then
    L3_228655 = A0_228652._chest
    L3_228655 = L3_228655.destroy
    L3_228655(L3_228655)
    local L2_228654 = L3_228655
  end
  L3_228655 = L7_228625.baseclass
  L3_228655 = L3_228655.on_close
  L2_228654 = A0_228652
  L3_228655(L2_228654, ...)
end

L7_228625.on_close = L8_228626

function L8_228626(A0_228656)
  A0_228656.root:findWidget("lose_block").visible = true
  local L1_228657, L2_228658 = A0_228656.root.findWidget, A0_228656.root, "header_font_l"
  local L1_228657, L3_228659 = L1_228657(L2_228658, "header_font_l"), "header_font_l"
  L1_228657.visible = true
  L1_228657 = L1_228619.bosses
  L1_228657 = L1_228657.by_id
  L2_228658 = A0_228656.data
  L2_228658 = L2_228658.boss
  L2_228658 = L2_228658.id
  L1_228657 = L1_228657[L2_228658]
  L2_228658 = {}
  L3_228659 = L1_228657.id
  L2_228658.id = L3_228659
  L2_228658.def = L1_228657
  L3_228659 = TRSTR
  local L4_228660 = "pve_boss.", L1_228657.name
  local L5_228661 = L1_228657.name, ".name"
  L4_228660 = L4_228660 .. L5_228661 .. ".name"
  L3_228659 = L3_228659[L4_228660]
  L2_228658.name = L3_228659
  L3_228659 = L1_228657.icon
  L2_228658.icon = L3_228659
  L3_228659 = A0_228656.data
  L3_228659 = L3_228659.boss
  L3_228659 = L3_228659.level
  L2_228658.level = L3_228659
  L3_228659 = A0_228656.data
  L3_228659 = L3_228659.boss
  L3_228659 = L3_228659.progress
  L2_228658.progress = L3_228659
  L3_228659 = A0_228656.data
  L3_228659 = L3_228659.old_boss_progress
  L3_228659 = L3_228659 or 0
  L2_228658.old_progress = L3_228659
  L3_228659 = A0_228656.data
  L3_228659 = L3_228659.boss
  L3_228659 = L3_228659.max_try
  L4_228660 = A0_228656.data
  L4_228660 = L4_228660.boss
  L4_228660 = L4_228660.curr_try
  L5_228661 = A0_228656.data
  L5_228661 = L5_228661.boss
  L5_228661 = L5_228661.max_health
  local L6_228662 = math.ceil, L2_228658.progress
  local L6_228662, L7_228663 = L6_228662(L5_228661 * (L2_228658.progress or 0) / 100), L5_228661 * (L2_228658.progress or 0) / 100
  L7_228663 = A0_228656.data
  L7_228663 = L7_228663.boss
  L7_228663 = L7_228663.damage
  A0_228656.root:findWidget("boss_icon").image = L4_228622.get_avatar_image(L2_228658.icon)
  A0_228656.root:findWidget("level").caption = L0_228618.format({
    TRSTR["pve_boss.level"],
    lvl = L2_228658.level
  })
  local L8_228664 = A0_228656.root.findWidget, A0_228656.root, "progress_bg"
  L8_228664 = L8_228664(A0_228656.root, "progress_bg")
  L8_228664 = L8_228664.size
  L8_228664 = L8_228664.width
  if L2_228658.progress > 0 then
    local L9_228665 = math.max, math
    L9_228665 = L9_228665(math.floor(L8_228664 * L2_228658.progress / 100), 16)
    if L9_228665 then
      goto lbl_108
    end
  end
  L9_228665 = 0
  ::lbl_108::
  A0_228656.root:findWidget("full_boss_progress").size = MyGUI.IntSize(L9_228665, 20)
  if L2_228658.old_progress > 0 and L2_228658.old_progress < L2_228658.progress then
    A0_228656.root:findWidget("additional_boss_progress").size = MyGUI.IntSize(L9_228665 - math.max(math.floor(306 * L2_228658.old_progress / 100), 8), 20)
    A0_228656.root:findWidget("additional_boss_progress").position = MyGUI.IntPoint(math.max(math.floor(306 * L2_228658.old_progress / 100), 8), 0)
  else
    A0_228656.root:findWidget("additional_boss_progress").visible = false
    if L2_228658.old_progress == 0 then
      A0_228656.root:findWidget("full_boss_progress").colour = "#F8F477"
    end
  end
  A0_228656.root:findWidget("boss_progress_overlay").size = MyGUI.IntSize(L9_228665, 20)
  A0_228656.root:findWidget("boss_progress_label").caption = L2_228658.progress .. "%"
  A0_228656.root:findWidget("boss_health_label").caption = L0_228618.format({
    TRSTR["pve_boss.hp_format"],
    curr = L3_228621.int_to_string(L6_228662),
    max = L3_228621.int_to_string(L5_228661)
  })
  A0_228656.root:findWidget("try_label").caption = L0_228618.format({
    TRSTR["pve_boss.try_format_long"],
    curr = L4_228660,
    max = L3_228659
  })
  local L10_228666, L11_228667 = A0_228656.root.findWidget, A0_228656.root, "dmg_dealt"
  L10_228666 = L10_228666(L11_228667, "dmg_dealt")
  L11_228667 = L0_228618.format
  local L13_228669 = {L15_228671}, TRSTR["pve_boss.dmg_dealt"], L3_228621.int_to_string
  local L15_228671 = TRSTR["pve_boss.dmg_dealt"], L3_228621.int_to_string(L7_228663)
  L13_228669.dmg = L3_228621.int_to_string(L7_228663)
  L11_228667 = L11_228667(L13_228669)
  L10_228666.caption = L11_228667
end

L7_228625.setup_lose = L8_228626

function L8_228626(A0_228672)
  local L1_228673 = A0_228672.fill_heroes, A0_228672, true
  L1_228673 = L1_228673(A0_228672, true)
  local L2_228674, L3_228675 = A0_228672:prepare_counters_delegate(), A0_228672
  L3_228675 = {}
  table.insert(L3_228675, L1_228673)
  table.insert(L3_228675, L2_228674)
  local L4_228676, L5_228677 = A0_228672.start_anim, A0_228672, L3_228675
  L4_228676(L5_228677, L3_228675)
  local L6_228678 = L3_228675
end

L7_228625.setup_reward_window = L8_228626
return L7_228625
