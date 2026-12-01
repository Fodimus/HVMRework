local L0_124393 = require, "utils.common"
local L0_124393, L1_124394 = L0_124393("utils.common"), "utils.common"
L1_124394 = require
local L1_124394, L2_124395 = L1_124394("model.battle.stage_battle"), "model.battle.stage_battle"
L2_124395 = require
local L2_124395, L3_124396 = L2_124395("model.random"), "model.random"
L3_124396 = require
local L3_124396, L4_124397 = L3_124396("model.battle.hero_for_dialog"), "model.battle.hero_for_dialog"
L4_124397 = require
local L4_124397, L5_124398 = L4_124397("model.battle.unit_for_dialog"), "model.battle.unit_for_dialog"
L5_124398 = require
local L5_124398, L6_124399 = L5_124398("model.commands.set_stage_battle_result"), "model.commands.set_stage_battle_result"
L6_124399 = require
local L6_124399, L7_124400 = L6_124399("model.battle.pet_for_dialog"), "model.battle.pet_for_dialog"
L7_124400 = require
local L7_124400, L8_124401 = L7_124400("model.defs"), "model.defs"
L8_124401 = require
L8_124401 = L8_124401("model.constants")
local L9_124402 = L0_124393.class, L1_124394
local L9_124402, L10_124403 = L9_124402(L1_124394), L1_124394

function L10_124403(A0_124404, A1_124405, A2_124406)
  local L4_124407 = L9_124402.baseclass._init, A0_124404, A1_124405
  local L5_124408 = A0_124404, A1_124405, A2_124406
  L4_124407(L5_124408, A1_124405, A2_124406)
  local L6_124409 = A1_124405
end

L9_124402._init = L10_124403

function L10_124403(A0_124410, A1_124411, A2_124412)
  local L3_124413, L4_124414
  L3_124413 = A1_124411.model
  L3_124413 = L3_124413.stages
  L3_124413 = L3_124413[A0_124410]
  L4_124414 = L3_124413.start_id
  local L5_124415 = L2_124395, L4_124414
  local L5_124415, L6_124416 = L5_124415(L4_124414), L4_124414
  L6_124416 = L5_124398.generate_loot
  L6_124416 = L6_124416(L5_124415, L3_124413)
  log.debug("StageDialogBattle:create monsters_loot:", L0_124393.tostringf(L6_124416))
  local L7_124417 = L9_124402, A0_124410
  L7_124417 = L7_124417(A0_124410, L5_124415)
  local L12_124421 = L7_124417.load_battle_options, L7_124417, L7_124417:load_user_battle_options(A1_124411)
  L12_124421(L7_124417, L7_124417:load_user_battle_options(A1_124411), nil)
  L7_124417.random_seed = L4_124414
  L7_124417.waves_monsters_loot = L6_124416
  L12_124421 = L7_124417.setup_battle
  local L10_124419 = L7_124417, L7_124417.battle_def, 1
  L12_124421(L10_124419, L7_124417.battle_def, 1)
  local L11_124420 = L7_124417.battle_def
  L7_124417.start_time = A2_124412
  return L7_124417
end

L9_124402.create = L10_124403

function L10_124403(A0_124422, A1_124423)
  do return L3_124396(A1_124423) end
  local L3_124424 = L3_124396
end

L9_124402.create_left_unit = L10_124403

function L10_124403(A0_124425, A1_124426)
  do return L6_124399(A1_124426) end
  local L3_124427 = L6_124399
end

L9_124402.create_pet = L10_124403

function L10_124403(A0_124428, A1_124429, A2_124430)
  local L4_124431 = L4_124397, A1_124429, A2_124430
  do return L4_124431(A1_124429, A2_124430) end
  local L5_124432 = A1_124429
end

L9_124402.create_monster_unit = L10_124403

function L10_124403(A0_124433)
  local L1_124434
  A0_124433._block_attack = true
end

L9_124402.block_attack = L10_124403

function L10_124403(A0_124435)
  local L1_124436
  A0_124435._block_attack = nil
end

L9_124402.unblock_attack = L10_124403

function L10_124403(A0_124437)
  return A0_124437._block_attack
end

L9_124402.attack_is_blocked = L10_124403

function L10_124403(A0_124438)
  local L1_124439
  L1_124439 = A0_124438._pause_level
  L1_124439 = L1_124439 or 0
  return L1_124439
end

L9_124402.get_pause_level = L10_124403

function L10_124403(A0_124440)
  A0_124440._pause_level = (A0_124440._pause_level or 0) + 1
end

L9_124402.battle_pause = L10_124403

function L10_124403(A0_124441)
  if not A0_124441._pause_level then
    error("_pause_level nil")
  end
  A0_124441._pause_level = A0_124441._pause_level - 1
  local L1_124442 = A0_124441._pause_level
  if A0_124441._pause_level < 0 then
    L1_124442 = error
    L1_124442("_pause_level < 0")
    local L2_124443 = "_pause_level < 0"
  end
end

L9_124402.battle_resume = L10_124403
return L9_124402
