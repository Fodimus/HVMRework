local L0_279348 = require, "model.defs"
local L0_279348, L1_279349 = L0_279348("model.defs"), "model.defs"
L1_279349 = require
local L1_279349, L2_279350 = L1_279349("utils.common"), "utils.common"
L2_279350 = require
local L2_279350, L3_279351 = L2_279350("ui.modal_base"), "ui.modal_base"
L3_279351 = require
L3_279351 = L3_279351("ui.rewards_fill")
local L4_279352 = L1_279349.class, L2_279350
local L4_279352, L5_279353 = L4_279352(L2_279350), L2_279350
L4_279352.name = "league_change"
L4_279352.parent_visible = true

function L5_279353(A0_279354, A1_279355)
  L4_279352.baseclass._init(A0_279354)
  A0_279354.layout = "ui/alerts/league_up_down.layout"
  A0_279354.upgrade = A1_279355.prev_league < A1_279355.next_league
  A0_279354.prev_league = A1_279355.prev_league
  A0_279354.next_league = A1_279355.next_league
  A0_279354.rewards = A1_279355.rewards
  local L2_279356 = A0_279354.rewards
  if A0_279354.rewards then
    L2_279356 = next
    local L2_279356, L3_279357 = L2_279356(A0_279354.rewards), A0_279354.rewards
    if not L2_279356 then
      A0_279354.rewards = nil
    end
  end
end

L4_279352._init = L5_279353

function L5_279353(A0_279358)
  L4_279352.baseclass.on_show(A0_279358)
  A0_279358:setup_window()
  local L2_279359 = A0_279358.setup_window
end

L4_279352.on_show = L5_279353

function L5_279353(A0_279360, ...)
  A0_279360.root:findWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/arena/arena" .. A0_279360.next_league .. ".nxi")
  A0_279360.root:findWidget("name").caption = TRSTR["pvp_arena.league." .. A0_279360.next_league .. ".name"]
  A0_279360.root:findWidget("level").caption = L1_279349.format({
    TRSTR["arena_info.current_level_format"],
    arena_no = A0_279360.next_league
  })
  if not A0_279360.rewards then
    A0_279360.root:findWidget("open_rewards").visible = false
  else
    local L1_279361 = A0_279360.root.findWidget, A0_279360.root, "open_rewards"
    L1_279361 = L1_279361(A0_279360.root, "open_rewards")
    local L2_279362 = L1_279361.findWidget, L1_279361, "rewards"
    L2_279362 = L2_279362(L1_279361, "rewards")
    L2_279362:destroyAllChilds()
    local L3_279363 = L2_279362.destroyAllChilds
    L3_279363 = L3_279351.fill_loot
    L3_279363 = L3_279363(L2_279362, A0_279360.rewards)
    L1_279361.position = MyGUI.IntPoint((A0_279360.root.width - (L2_279362.left + L3_279363)) / 2, L1_279361.top)
    local L4_279364 = MyGUI.IntSize, L2_279362.left
    local L5_279365 = L2_279362.left + L3_279363, L1_279361.height
    local L4_279364, L6_279366 = L4_279364(L5_279365, L1_279361.height), L1_279361.height
    L1_279361.size = L4_279364
  end
end

L4_279352.setup_window = L5_279353

function L5_279353(A0_279367, ...)
  A0_279367:close()
end

L4_279352.on_ok_MouseButtonClick = L5_279353

function L5_279353(A0_279368, ...)
  A0_279368:close()
end

L4_279352.on_close_MouseButtonClick = L5_279353

function L5_279353(A0_279369, ...)
  local L1_279370 = require("window.pvp_arena.arena_details_modal"), {
    level = A0_279369.next_league
  }
  L1_279370 = L1_279370({
    level = A0_279369.next_league
  })
  L1_279370:show()
  local L2_279371, L3_279372 = L1_279370.show, L1_279370
end

L4_279352.on_details_MouseButtonClick = L5_279353
return L4_279352
