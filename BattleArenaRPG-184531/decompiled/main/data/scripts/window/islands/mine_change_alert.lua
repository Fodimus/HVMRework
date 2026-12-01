local L0_266342 = require, "utils.common"
local L0_266342, L1_266343 = L0_266342("utils.common"), "utils.common"
L1_266343 = require
local L1_266343, L2_266344 = L1_266343("client.context"), "client.context"
L2_266344 = require
local L2_266344, L3_266345 = L2_266344("client.utils"), "client.utils"
L3_266345 = require
local L3_266345, L4_266346 = L3_266345("model.commands"), "model.commands"
L4_266346 = require
local L4_266346, L5_266347 = L4_266346("model.defs"), "model.defs"
L5_266347 = require
local L5_266347, L6_266348 = L5_266347("ui.modal_base"), "ui.modal_base"
L6_266348 = require
local L6_266348, L7_266349 = L6_266348("ui.rewards_fill"), "ui.rewards_fill"
L7_266349 = require
L7_266349 = L7_266349("ui.utils")
local L8_266350 = L0_266342.class, L5_266347
local L8_266350, L9_266351 = L8_266350(L5_266347), L5_266347
L8_266350.parent_visible = true
L8_266350.name = "mine_destroy_alert"

function L9_266351(A0_266352, A1_266353, A2_266354)
  L8_266350.baseclass._init(A0_266352)
  local L4_266355 = L8_266350.baseclass._init
  A0_266352.layout = "ui/islands/mine_destroy_alert.layout"
  A0_266352.place_id = A1_266353
  A0_266352.mine_id = A2_266354
end

L8_266350._init = L9_266351

function L9_266351(A0_266356)
  L8_266350.baseclass.on_show(A0_266356)
  A0_266356.root:findSkinWidget("Button").visible = false
  local L1_266357 = A0_266356:get_model()
  local L2_266358, L3_266359 = L1_266357:get_def(), L1_266357
  L3_266359 = L4_266346.islands_mines
  L3_266359 = L3_266359.by_id
  L3_266359 = L3_266359[A0_266356.mine_id]
  local L4_266360, L5_266361 = L1_266357:get_returned_cost(), L1_266357
  L5_266361 = L0_266342.format
  local L10_266366 = {
    L11_266367,
    name_from = TRSTR["islands.mine_" .. L2_266358.type .. ".name"],
    level_from = L1_266357:get_level()
  }, TRSTR["islands.mine.change_alert"], TRSTR, "islands.mine_", L3_266359.type, ".name"
  local L11_266367 = TRSTR["islands.mine.change_alert"], TRSTR, "islands.mine_" .. L3_266359.type .. ".name"
  L10_266366.name_to = TRSTR["islands.mine_" .. L3_266359.type .. ".name"]
  L10_266366.level_to = 1
  L5_266361 = L5_266361(L10_266366)
  L10_266366 = A0_266356.root
  L11_266367 = L10_266366
  L10_266366 = L10_266366.findWidget
  L10_266366 = L10_266366(L11_266367, "destroy_text")
  L10_266366.caption = L5_266361
  L11_266367 = A0_266356
  L10_266366 = A0_266356.setup_res_panel
  L10_266366(L11_266367, L4_266360)
  local L8_266364 = L4_266360
end

L8_266350.on_show = L9_266351

function L9_266351(A0_266368, A1_266369)
  local L2_266370 = A0_266368.root.findWidget, A0_266368.root, "reward_container"
  L2_266370 = L2_266370(A0_266368.root, "reward_container")
  L2_266370:destroyAllChilds()
  local L3_266371, L4_266372 = L2_266370.destroyAllChilds, L2_266370
  L3_266371 = {}
  L3_266371.centre_align = true
  L4_266372 = L6_266348.fill_loot
  local L5_266373 = L2_266370, A1_266369
  local L6_266374 = A1_266369, L3_266371
  L4_266372(L5_266373, L6_266374, L3_266371)
  local L7_266375 = L3_266371
end

L8_266350.setup_res_panel = L9_266351

function L9_266351(A0_266376)
  local L1_266377, L2_266378, L3_266379 = A0_266376.start_thread, A0_266376, function()
    local L0_266380 = L3_266345.change_mine, {
      place_id = A0_266376.place_id,
      mine_id = A0_266376.mine_id
    }
    L0_266380 = L0_266380({
      place_id = A0_266376.place_id,
      mine_id = A0_266376.mine_id
    })
    local L1_266381 = A0_266376:get_model()
    local L2_266382 = L1_266381:get_level()
    local L3_266383 = L1_266343.instance.execute_drop, L1_266343.instance, L0_266380
    L3_266383 = L3_266383(L1_266343.instance, L0_266380)
    if L3_266383 and next(L3_266383._lockers) then
      local L8_266388 = {
        "mine_removal",
        k1 = L2_266382,
        k3 = L1_266343.instance.model.islands:get_level()
      }, L7_266349.drop_rewards, A0_266376.root:findWidget("reward_container")
      L7_266349.drop_rewards(A0_266376.root:findWidget("reward_container"), L3_266383)
      local L7_266387 = L7_266349.drop_rewards
    end
    A0_266376.destroy = true
    L8_266388 = A0_266376
    L7_266387 = L8_266388
    L8_266388 = L8_266388.close
    L8_266388(L7_266387)
  end
  L1_266377(L2_266378, L3_266379)
end

L8_266350.mine_destroy = L9_266351

function L9_266351(A0_266389)
  local L1_266390, L2_266391
  L1_266390 = L1_266343.instance
  L1_266390 = L1_266390.model
  L1_266390 = L1_266390.islands
  L2_266391 = A0_266389.place_id
  L1_266390 = L1_266390[L2_266391]
  return L1_266390
end

L8_266350.get_model = L9_266351

function L9_266351(A0_266392, A1_266393)
  A0_266392:close()
end

L8_266350.on_close_button_MouseButtonClick = L9_266351

function L9_266351(A0_266394, A1_266395)
  A0_266394:mine_destroy()
  A0_266394:close()
end

L8_266350.on_destroy_button_MouseButtonClick = L9_266351
return L8_266350
