local L0_249505, L9_249514 = require, "utils.common"
L0_249505 = L0_249505(L9_249514)
L9_249514 = require
local L9_249514, L2_249507 = L9_249514("ui.modal_base"), "ui.modal_base"
L2_249507 = require
local L2_249507, L3_249508 = L2_249507("ui.popup"), "ui.popup"
L3_249508 = require
local L3_249508, L4_249509 = L3_249508("client.context"), "client.context"
L4_249509 = require
local L4_249509, L5_249510 = L4_249509("model.constants"), "model.constants"
L5_249510 = require
local L5_249510, L6_249511 = L5_249510("model.commands"), "model.commands"
L6_249511 = require
local L6_249511, L7_249512 = L6_249511("ui.notification_popup"), "ui.notification_popup"
L7_249512 = require
local L7_249512, L8_249513 = L7_249512("ui.message_box"), "ui.message_box"
L8_249513 = L0_249505.class
L8_249513 = L8_249513(require("window.guild.clanwar.prepear.defenders_list"))
L0_249505.class(require("window.guild.clanwar.prepear.defender_class")).hero_layout = "ui/hero_cell/nano.layout"
L0_249505.class(require("window.guild.clanwar.prepear.defender_class")).pet_layout = "ui/pets/nano.layout"
L8_249513.slot_class, L0_249505.class(require("window.guild.clanwar.prepear.defender_class")).titan_layout = L0_249505.class(require("window.guild.clanwar.prepear.defender_class")), "ui/titans/unit_35.layout"
L0_249505.class(require("window.guild.clanwar.prepear.defender_class")).get_defenders = function(A0_249517)
  local L1_249518
  L1_249518 = A0_249517.idx
  local L2_249519, L3_249520 = L3_249508.instance.clanwar.get_save_command, L3_249508.instance.clanwar, L1_249518
  do return L2_249519(L3_249520, L1_249518) end
  local L4_249521 = L1_249518
end
local L10_249515 = L0_249505.class(require("window.guild.clanwar.prepear.defender_class")), L0_249505.class, L9_249514
local L11_249516 = L0_249505.class(L9_249514)
L11_249516.name = "clanwar_choose_my_teams_modal"

function L11_249516._init(A0_249522)
  L10_249515.baseclass._init(A0_249522)
  local L2_249523 = L10_249515.baseclass._init
  A0_249522.layout = "ui/guild/clanwar/choose_my_teams_modal.layout"
end

function L11_249516.on_show(A0_249524)
  L10_249515.baseclass.on_show(A0_249524)
  A0_249524:setup_window()
  A0_249524:setup_btn()
  local L2_249525 = A0_249524.setup_btn
end

function L11_249516.on_show_modal(A0_249526)
  L10_249515.baseclass.on_show_modal(A0_249526)
  A0_249526:setup_btn()
  local L2_249527 = A0_249526.setup_btn
end

function L11_249516.setup_window(A0_249528)
  local L1_249529 = A0_249528.root.findWidget, A0_249528.root, "commands_panel"
  L1_249529 = L1_249529(A0_249528.root, "commands_panel")
  local L4_249532 = L8_249513, L1_249529, A0_249528, "ui/guild/clanwar/user_defender_slot.layout"
  local L4_249532, L5_249533 = L4_249532(L1_249529, A0_249528, "ui/guild/clanwar/user_defender_slot.layout"), L1_249529
  A0_249528.defenders_list = L4_249532
  L4_249532 = A0_249528.defenders_list
  L5_249533 = L4_249532
  L4_249532 = L4_249532.fill
  L4_249532(L5_249533)
end

function L11_249516.setup_btn(A0_249534)
  local L1_249535, L2_249536 = A0_249534.root.findWidget, A0_249534.root, "setup_squad"
  L1_249535 = L1_249535(L2_249536, "setup_squad")
  L2_249536 = L3_249508.instance
  local L3_249537, L4_249538 = L2_249536.clanwar:can_setup_units()
  local L5_249539 = L2_249536.clanwar:action_update()
  L3_249537 = L3_249537 and (L5_249539.state and L5_249539.state == L4_249509.clanwar_state.prepare or false)
  L1_249535.stateSelected = L3_249537
  local L6_249540, L7_249541 = L2_249536:server_time(), L2_249536
  L7_249541 = L2_249536.guild
  L7_249541 = L7_249541.model
  L7_249541 = L7_249541.clanwar_divisions
  local L8_249542 = L7_249541.divisions_is_ready, L7_249541, L6_249540
  L8_249542 = L8_249542(L7_249541, L6_249540)
  if L8_249542 then
    local L9_249543, L10_249544 = L7_249541.squad_is_ready, L7_249541, L2_249536.user_id
    local L11_249545 = L2_249536.user_id, L5_249539.current_season
    local L9_249543, L12_249546 = L9_249543(L10_249544, L11_249545, L5_249539.current_season.id), L5_249539.current_season.id
    L8_249542 = L9_249543
  end
  if L8_249542 then
    L9_249543 = TRSTR
    L9_249543 = L9_249543["clanwar.wnd.change_defenders"]
    L1_249535.caption = L9_249543
  end
end

function L11_249516.on_close(A0_249547)
  if A0_249547.popup then
    A0_249547.popup:close()
  end
  if A0_249547.defenders_list then
    A0_249547.defenders_list:on_close()
  end
  local L1_249548 = L10_249515.baseclass.on_close, A0_249547
  L1_249548(A0_249547)
  local L2_249549 = A0_249547
end

function L11_249516.on_setup_defenders_click(A0_249550, A1_249551, A2_249552)
  local L3_249553
  L3_249553 = L3_249508.instance
  local L4_249554 = L3_249553.clanwar:action_update()
  if not L4_249554.state or L4_249554.state ~= L4_249509.clanwar_state.prepare then
    A0_249550:show_popup(A2_249552, TRSTR["clanwar.setup_squad.prepear_finished"])
    return
  end
  if L3_249553.clanwar:is_defender(L3_249553.user_id, nil, nil) then
    local L5_249555 = A0_249550.show_popup, A0_249550, A2_249552
    L5_249555(A0_249550, A2_249552, TRSTR["clanwar.setup_squad.is_defender"])
    return
  end
  L5_249555 = nil
  local L6_249556 = L3_249553.clanwar.is_titans_command, L3_249553.clanwar, A1_249551
  L6_249556 = L6_249556(L3_249553.clanwar, A1_249551)
  if L6_249556 then
    L5_249555 = require("window.guild.clanwar.prepear.select_titans_defenders_modal")({slot = A1_249551})
  else
    local L10_249560 = L3_249553.clanwar:is_legend_command(A1_249551), require("window.guild.clanwar.prepear.select_defenders_modal"), require("window.guild.clanwar.prepear.select_defenders_modal")({
      slot = A1_249551,
      only_legend = L3_249553.clanwar:is_legend_command(A1_249551)
    })
    L5_249555 = require("window.guild.clanwar.prepear.select_defenders_modal")({
      slot = A1_249551,
      only_legend = L3_249553.clanwar:is_legend_command(A1_249551)
    })
  end
  L10_249560 = L5_249555.show
  L10_249560(L5_249555)
  L10_249560 = A0_249550.start_thread
  local L8_249558 = A0_249550, function()
    L5_249555:wait_close()
    if L5_249555.accepted then
      local L4_249565 = L5_249555:get_choosed_defenders(), L3_249508.instance.clanwar:set_save_command(A1_249551, (L5_249555:get_choosed_defenders()))
      A0_249550.defenders_list:update_defenders(A1_249551)
      local L3_249564 = A0_249550.defenders_list.update_defenders
    end
    L4_249565 = A0_249550
    L3_249564 = L4_249565
    L4_249565 = L4_249565.setup_btn
    L4_249565(L3_249564)
  end
  L10_249560(L8_249558, function()
    L5_249555:wait_close()
    if L5_249555.accepted then
      local L4_249565 = L5_249555:get_choosed_defenders(), L3_249508.instance.clanwar:set_save_command(A1_249551, (L5_249555:get_choosed_defenders()))
      A0_249550.defenders_list:update_defenders(A1_249551)
      local L3_249564 = A0_249550.defenders_list.update_defenders
    end
    L4_249565 = A0_249550
    L3_249564 = L4_249565
    L4_249565 = L4_249565.setup_btn
    L4_249565(L3_249564)
  end)
end

function L11_249516.on_setup_squad_MouseButtonClick(A0_249566, A1_249567)
  A0_249566:setup_btn()
  local L2_249568 = A0_249566.setup_btn
  L2_249568 = L3_249508.instance
  local L3_249569 = L2_249568.clanwar:action_update()
  if not L3_249569.state or L3_249569.state ~= L4_249509.clanwar_state.prepare then
    A0_249566:show_popup(A1_249567, TRSTR["clanwar.setup_squad.prepear_finished"])
    return
  end
  local L4_249570, L5_249571 = L2_249568.clanwar:can_setup_units()
  if not L4_249570 then
    local L8_249574 = A0_249566.show_popup, A0_249566, A1_249567, TRSTR
    local L11_249577 = A0_249566, A1_249567, TRSTR, "clanwar.setup_squad." .. L5_249571
    L8_249574(L11_249577, A1_249567, TRSTR["clanwar.setup_squad." .. L5_249571])
    return
  end
  L11_249577 = A0_249566
  L8_249574 = A0_249566.start_thread
  L8_249574(L11_249577, function()
    local L0_249578 = L7_249512.show_and_wait, {
      caption = TRSTR["clanwar.set_defenders.mb.title"],
      text = TRSTR["clanwar.set_defenders.mb.text"],
      ok = {
        text = TRSTR["chat.item_send"]
      },
      cancel = {
        red = true,
        text = TRSTR.CANCEL
      }
    }
    local L0_249578, L1_249579 = L0_249578({
      caption = TRSTR["clanwar.set_defenders.mb.title"],
      text = TRSTR["clanwar.set_defenders.mb.text"],
      ok = {
        text = TRSTR["chat.item_send"]
      },
      cancel = {
        red = true,
        text = TRSTR.CANCEL
      }
    }), {
      caption = TRSTR["clanwar.set_defenders.mb.title"],
      text = TRSTR["clanwar.set_defenders.mb.text"],
      ok = {
        text = TRSTR["chat.item_send"]
      },
      cancel = {
        red = true,
        text = TRSTR.CANCEL
      }
    }
    if L0_249578 ~= "ok" then
      return
    end
    L1_249579 = L5_249510.clanwar_send_squad
    local L1_249579, L2_249580 = L1_249579({
      units = L2_249568.clanwar:get_used_defenders()
    }), {
      units = L2_249568.clanwar:get_used_defenders()
    }
    L2_249580 = L2_249507.show
    L2_249580 = L2_249580({
      text = TRSTR.WAIT
    })
    local L3_249581, L4_249582 = L2_249568.exec_sync_command, L2_249568, L1_249579
    L3_249581, L4_249582 = L3_249581(L4_249582, L1_249579, true)
    L2_249580:close()
    if L3_249581 and L4_249582 then
      A0_249566:close()
    elseif L4_249582 and type(L4_249582) == "table" and L4_249582.is_server_err then
      local L5_249583 = log.error, "[clanwar]"
      local L6_249584 = "[clanwar]", "clanwar_send_squad failed"
      local L7_249585 = "clanwar_send_squad failed", L4_249582.code
      L5_249583(L6_249584, L7_249585, L4_249582.code)
      local L8_249586 = L4_249582.code
    end
  end)
end

function L11_249516.update(A0_249587, A1_249588)
  local L3_249589 = L10_249515.baseclass.update, A0_249587, A1_249588
  L3_249589(A0_249587, A1_249588)
  local L4_249590 = A0_249587
end

function L11_249516.show_popup(A0_249591, A1_249592, A2_249593)
  if not A0_249591.popup then
    local L7_249598 = L6_249511, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_249591.root
    local L8_249599 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_249591.root)
    L8_249599 = L8_249599[1]
    L7_249598 = L7_249598(L8_249599)
    A0_249591.popup = L7_249598
  end
  L7_249598 = A0_249591.popup
  L8_249599 = L7_249598
  L7_249598 = L7_249598.show_on_widget
  local L5_249596 = A1_249592, A2_249593
  L7_249598(L8_249599, L5_249596, A2_249593)
  local L6_249597 = A2_249593
end

return L11_249516
