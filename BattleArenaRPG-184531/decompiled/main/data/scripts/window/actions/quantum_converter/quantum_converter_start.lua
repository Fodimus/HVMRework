local L0_218330, L8_218338 = require, "utils.common"
L0_218330 = L0_218330(L8_218338)
L8_218338 = require
local L8_218338, L2_218332 = L8_218338("model.defs"), "model.defs"
L2_218332 = require
local L2_218332, L3_218333 = L2_218332("client.context"), "client.context"
L3_218333 = require
local L3_218333, L4_218334 = L3_218333("model.commands"), "model.commands"
L4_218334 = require
local L4_218334, L5_218335 = L4_218334("model.constants"), "model.constants"
L5_218335 = require
local L5_218335, L6_218336 = L5_218335("utils.time"), "utils.time"
L6_218336 = require
local L6_218336, L7_218337 = L6_218336("client.utils"), "client.utils"
L7_218337 = L0_218330.class
local L9_218339 = require("ui.modal_base")
L7_218337 = L7_218337(L9_218339, require("ui.modal_base"))
L7_218337.name = "quantum_converter_start"

function L9_218339(A0_218340)
  L7_218337.baseclass._init(A0_218340)
  local L2_218341 = L7_218337.baseclass._init
  A0_218340.layout = "ui/actions/quantum_converter/quantum_converter_start.layout"
end

L7_218337._init = L9_218339

function L9_218339(A0_218342)
  local L1_218343
  L1_218343 = L2_218332.instance
  local L2_218344 = L1_218343:server_time()
  local L3_218345, L4_218346 = L1_218343.model.actions.quantum_converter.get_info, L1_218343.model.actions.quantum_converter, L2_218344
  local L3_218345, L5_218347 = L3_218345(L4_218346, L2_218344), L2_218344
  L4_218346 = L3_218345.active
  return L4_218346
end

L7_218337.is_converter_active = L9_218339

function L9_218339(A0_218348)
  local L1_218349 = L7_218337.baseclass.on_show, A0_218348
  L1_218349(A0_218348)
  L1_218349 = L2_218332.instance
  local L2_218350 = L1_218349:server_time()
  local L3_218351 = L1_218349.model.actions.quantum_converter.get_info, L1_218349.model.actions.quantum_converter, L2_218350
  L3_218351 = L3_218351(L1_218349.model.actions.quantum_converter, L2_218350)
  if not L3_218351.active then
    return
  end
  A0_218348.root:findWidget("bg").image = application.resources:GetDelayedImage("gamedata/art/actions/quantum_converter_start_bg.nxi")
  local L9_218357 = A0_218348.root:findWidget("time_left"), L0_218330.format, {
    TRSTR["quantum_converter_start.time_left"],
    time = L5_218335.timediff_tostring(L3_218351.end_at - L2_218350)
  }, TRSTR["quantum_converter_start.time_left"], L5_218335.timediff_tostring(L3_218351.end_at - L2_218350)
  L9_218357.caption = L0_218330.format({
    TRSTR["quantum_converter_start.time_left"],
    time = L5_218335.timediff_tostring(L3_218351.end_at - L2_218350)
  })
  L9_218357 = A0_218348.root
  L9_218357 = L9_218357.findWidget
  L9_218357 = L9_218357(L9_218357, "get_stone")
  local L8_218356 = L0_218330.format
  L8_218356 = L8_218356({
    TRSTR["quantum_converter_start.get"],
    amount = L1_218331.action_settings.quantum_converter_stone_gift
  })
  L9_218357.caption = L8_218356
  L9_218357 = A0_218348.root
  L8_218356 = L9_218357
  L9_218357 = L9_218357.findSkinWidget
  L9_218357 = L9_218357(L8_218356, "Button")
  L8_218356 = L9_218357
  L9_218357 = L9_218357.eventMouseButtonPressed
  L9_218357(L8_218356, function(A0_218358)
    A0_218348:close()
    local L2_218359 = A0_218348.close
  end)
end

L7_218337.on_show = L9_218339

function L9_218339(A0_218360)
  A0_218360:get_stone()
  A0_218360.baseclass.on_close(A0_218360)
end

L7_218337.on_close = L9_218339

function L9_218339(A0_218361)
  if A0_218361:is_converter_active() then
    local L3_218363 = require("window.actions.quantum_converter.quantum_converter")(), require("window.actions.quantum_converter.quantum_converter")():show()
  end
  L3_218363 = A0_218361.close
  L3_218363(A0_218361)
end

L7_218337.on_get_stone_MouseButtonClick = L9_218339

function L9_218339(A0_218364)
  local L1_218365
  L1_218365 = L2_218332.instance
  local L2_218366 = L1_218365.model.actions.quantum_converter:need_give_stone(L1_218365:server_time())
  if not L1_218365.model.actions.quantum_converter:need_give_stone(L1_218365:server_time()) then
    return
  end
  L2_218366 = L3_218333.quantum_converter_get_stone
  L2_218366 = L2_218366({})
  local L3_218367 = L2_218332.instance.execute_drop, L2_218332.instance, L2_218366
  L3_218367 = L3_218367(L2_218332.instance, L2_218366)
  if L3_218367 then
    local L4_218368, L5_218369 = A0_218364.root.findWidget, A0_218364.root, "get_stone"
    L4_218368 = L4_218368(L5_218369, "get_stone")
    L5_218369 = {
      L4_218368.absolutePosition.left + L4_218368.size.width / 2,
      L4_218368.absolutePosition.top + L4_218368.size.height / 2
    }
    local L6_218370 = A0_218364.scene.drop_resource, A0_218364.scene, {}
    local L10_218374 = A0_218364.scene, {}, L3_218367.get_locker, L3_218367, "converter_stone"
    local L11_218375 = {}, L3_218367:get_locker("converter_stone")
    L11_218375.locker = L3_218367:get_locker("converter_stone")
    L11_218375.count = L1_218331.action_settings.quantum_converter_stone_gift
    L11_218375.start_pos = L5_218369
    L6_218370(L10_218374, L11_218375)
    L6_218370 = L6_218336.stat_rewards
    L10_218374 = {L11_218375}
    L11_218375 = {}
    L11_218375.type = L4_218334.reward_type.converter_stone
    L11_218375.amount = L1_218331.action_settings.quantum_converter_stone_gift
    L11_218375 = "quantum_converter"
    L6_218370(L10_218374, L11_218375)
  end
end

L7_218337.get_stone = L9_218339
return L7_218337
