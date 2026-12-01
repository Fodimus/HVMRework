local L0_279520 = require, "utils.common"
local L0_279520, L1_279521 = L0_279520("utils.common"), "utils.common"
L1_279521 = require
local L1_279521, L2_279522 = L1_279521("ui.modal_base"), "ui.modal_base"
L2_279522 = require
local L2_279522, L3_279523 = L2_279522("ui.utils"), "ui.utils"
L3_279523 = require
local L3_279523, L4_279524 = L3_279523("model.commands"), "model.commands"
L4_279524 = require
local L4_279524, L5_279525 = L4_279524("client.context"), "client.context"
L5_279525 = require
L5_279525 = L5_279525("ui.popup")
local L6_279526 = L0_279520.class, L1_279521
local L6_279526, L7_279527 = L6_279526(L1_279521), L1_279521
L6_279526.name = "share_replay_modal"

function L7_279527(A0_279528, A1_279529)
  L6_279526.baseclass._init(A0_279528)
  local L3_279530 = L6_279526.baseclass._init
  A0_279528.layout = "ui/arena/share_replay_window.layout"
  L3_279530 = A1_279529.battle_id
  A0_279528.battle_id = L3_279530
end

L6_279526._init = L7_279527

function L7_279527(A0_279531)
  L6_279526.baseclass.on_show(A0_279531)
  A0_279531:center_root()
  local L2_279532 = A0_279531.center_root
end

L6_279526.on_show = L7_279527

function L7_279527(A0_279533)
  log.debug("cancel dialog")
  A0_279533:close()
  local L2_279534 = A0_279533.close
end

L6_279526.on_window_cancel_pressed = L7_279527

function L7_279527(A0_279535)
  L6_279526.baseclass.on_close(A0_279535)
  local L1_279536 = log.debug, "dialog close"
  L1_279536("dialog close")
  local L2_279537 = "dialog close"
end

L6_279526.on_close = L7_279527

function L7_279527(A0_279538)
  A0_279538:on_window_cancel_pressed()
end

L6_279526.on_cancel_MouseButtonClick = L7_279527

function L7_279527(A0_279539, A1_279540)
  local L8_279547 = A0_279539.root.findWidget
  local L3_279542 = A0_279539.root, "text"
  L8_279547 = L8_279547(L3_279542, "text")
  L8_279547 = L8_279547.caption
  if L8_279547 == "" then
    L3_279542 = TRSTR
    L8_279547 = L3_279542["replays.share.default_text"]
  end
  L3_279542 = L3_279523.share_replay
  L3_279542 = L3_279542({
    battle_id = A0_279539.battle_id,
    text = L8_279547
  })
  local L4_279543, L5_279544 = L4_279524.instance.execute, L4_279524.instance, L3_279542
  L4_279543 = L4_279543(L5_279544, L3_279542)
  if L4_279543 then
    L4_279543 = false
    L5_279544 = L5_279525.show
    L5_279544 = L5_279544({
      text = TRSTR["chat.transfer"],
      mute_cancel = true,
      on_cancel = function()
        log.debug("cancel")
        local L1_279548 = log.debug
        L1_279548 = true
        L4_279543 = L1_279548
      end,
      on_close = function(A0_279549)
        log.debug("popup close")
        A0_279539:close()
        local L2_279550 = A0_279539.close
      end
    })
    local L6_279545, L7_279546 = A0_279539.thread.AddThread, A0_279539.thread, function()
      log.debug("sync_commit started")
      local L0_279551 = L4_279524.instance.sync_commit, L4_279524.instance, function()
        local L1_279554
        L1_279554 = L4_279543
        return L1_279554
      end
      L0_279551 = L0_279551(L4_279524.instance, function()
        local L1_279554
        L1_279554 = L4_279543
        return L1_279554
      end)
      log.debug("sync_commit ended")
      L5_279544:close()
      A0_279539.accepted = L0_279551
      A0_279539:close()
      local L1_279552, L2_279553 = A0_279539.close, A0_279539
    end
    L6_279545(L7_279546, function()
      log.debug("sync_commit started")
      local L0_279551 = L4_279524.instance.sync_commit, L4_279524.instance, function()
        local L1_279554
        L1_279554 = L4_279543
        return L1_279554
      end
      L0_279551 = L0_279551(L4_279524.instance, function()
        local L1_279554
        L1_279554 = L4_279543
        return L1_279554
      end)
      log.debug("sync_commit ended")
      L5_279544:close()
      A0_279539.accepted = L0_279551
      A0_279539:close()
      local L1_279552, L2_279553 = A0_279539.close, A0_279539
    end)
  end
end

L6_279526.on_share_MouseButtonClick = L7_279527

function L7_279527(A0_279555, A1_279556)
  MyGUI.InputManager.getInstancePtr():resetKeyFocusWidget()
  local L3_279557 = MyGUI.InputManager.getInstancePtr().resetKeyFocusWidget
end

L6_279526.on_text_EditSelectAccept = L7_279527
return L6_279526
