local L0_138011, L6_138017 = require, "utils.common"
L0_138011 = L0_138011(L6_138017)
L6_138017 = require
local L6_138017, L2_138013 = L6_138017("model.commands.base"), "model.commands.base"
L2_138013 = require
local L2_138013, L3_138014 = L2_138013("model.defs"), "model.defs"
L3_138014 = require
L3_138014 = L3_138014("model.constants")
local L4_138015 = L0_138011.class, L6_138017
local L4_138015, L5_138016 = L4_138015(L6_138017), L6_138017
L5_138016 = {}
L5_138016.stage_id = {type = "number"}
L5_138016.heroes = {type = "table"}
L4_138015.arguments_def = L5_138016

function L5_138016(A0_138018, A1_138019)
  local L3_138020 = L4_138015.baseclass._init, A0_138018, "start_stage_battle"
  local L4_138021 = A0_138018, "start_stage_battle", A1_138019
  L3_138020(L4_138021, "start_stage_battle", A1_138019)
  local L5_138022 = "start_stage_battle"
end

L4_138015._init = L5_138016

function L5_138016(A0_138023, A1_138024)
  local L2_138025
  L2_138025 = "campaign"
  local L3_138026, L4_138027 = A0_138023.divide_units, A0_138023, A0_138023.args
  local L3_138026, L4_138027, L5_138028 = L3_138026(L4_138027, A0_138023.args.heroes)
  L5_138028 = #L3_138026
  if L5_138028 < 1 then
    A0_138023.throw("empty heroes")
  end
  if 5 < L5_138028 then
    A0_138023.throw("too many heroes")
  end
  if 1 < #L4_138027 then
    local L6_138029 = A0_138023.throw, "too many pets"
    L6_138029("too many pets")
  end
  L6_138029 = A1_138024.ds
  L6_138029 = L6_138029.squad
  L6_138029 = L6_138029.campaign
  L6_138029:set(A0_138023.args.heroes, A0_138023.throw)
  local L7_138030 = A0_138023.assert, L2_138013.stages
  local L8_138031 = L2_138013.stages.by_id[A0_138023.args.stage_id], "unknown stage_id"
  L7_138030 = L7_138030(L8_138031, "unknown stage_id")
  L8_138031 = A1_138024.ds
  L8_138031 = L8_138031.stages
  L8_138031 = L8_138031[L7_138030.id]
  A0_138023.assert(L8_138031:is_unlocked(), "stage locked")
  A0_138023.assert(L8_138031:is_available(), "stage unavailable")
  if L7_138030.max_day_starts and L7_138030.max_day_starts ~= 0 and L8_138031:get_day_starts(A1_138024.exec_time) + 1 > L7_138030.max_day_starts then
  end
  local L9_138032, L10_138033 = A1_138024.ds.user.get_energy, A1_138024.ds.user, A1_138024.exec_time
  L9_138032, L10_138033 = L9_138032(L10_138033, A1_138024.exec_time)
  local L11_138034 = L8_138031:get_energy_cost()
  if L9_138032 < L11_138034 then
    A0_138023.throw("not enougth energy")
  end
  local L15_138038 = A1_138024.ds.user.spend_energy, A1_138024.ds.user, L11_138034, A1_138024.exec_time, A0_138023
  L15_138038(A1_138024.ds.user, L11_138034, A1_138024.exec_time, A0_138023)
  local L16_138039 = A1_138024.ds.user
  L16_138039 = A1_138024
  L15_138038 = A1_138024.rand32
  L15_138038 = L15_138038(L16_138039)
  L8_138031.start_id = L15_138038
  A0_138023.spent_energy = L11_138034
  L16_138039 = L6_138029
  L15_138038 = L6_138029.has_mercenary
  L15_138038 = L15_138038(L16_138039)
  if L15_138038 then
    L16_138039 = L6_138029
    L15_138038 = L6_138029.remove_mercenary
    L15_138038(L16_138039)
    L15_138038 = A1_138024.ds
    L15_138038 = L15_138038.mercenaries
    L15_138038 = L15_138038.campaign
    L16_138039 = L15_138038
    L15_138038 = L15_138038.use
    L15_138038(L16_138039, A0_138023)
    local L14_138037 = A0_138023
  end
end

L4_138015.execute_impl = L5_138016
return L4_138015
