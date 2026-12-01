local L0_137050, L6_137056 = require, "utils.common"
L0_137050 = L0_137050(L6_137056)
L6_137056 = require
local L6_137056, L2_137052 = L6_137056("model.commands.base"), "model.commands.base"
L2_137052 = require
local L2_137052, L3_137053 = L2_137052("model.defs"), "model.defs"
L3_137053 = require
L3_137053 = L3_137053("model.constants")
local L4_137054 = L0_137050.class, L6_137056
local L4_137054, L5_137055 = L4_137054(L6_137056), L6_137056
L4_137054.need_guild_world = false
L5_137055 = {}
L5_137055.name_changed = {type = "boolean"}
L4_137054.arguments_def = L5_137055

function L5_137055(A0_137057, A1_137058)
  local L3_137059 = L4_137054.baseclass._init, A0_137057, "squad_change_settings"
  local L4_137060 = A0_137057, "squad_change_settings", A1_137058
  L3_137059(L4_137060, "squad_change_settings", A1_137058)
  local L5_137061 = "squad_change_settings"
end

L4_137054._init = L5_137055

function L5_137055(A0_137062, A1_137063)
  if A0_137062.args.name_changed then
    A0_137062.need_guild_world = true
    local L2_137064 = A1_137063.guild.ds.main:get_rename_cost()
    if L2_137064 ~= 0 then
      if L2_137064 > A1_137063.ds.user.resources.gems then
        A0_137062.throw("not enough gems")
      end
      local L5_137067 = A1_137063.ds.user.spend_gems, A1_137063.ds.user, L2_137064, A0_137062
      L5_137067(A1_137063.ds.user, L2_137064, A0_137062)
      local L6_137068 = A1_137063.ds.user
    end
    L5_137067 = A1_137063.guild
    L5_137067 = L5_137067.ds
    L5_137067 = L5_137067.main
    L6_137068 = L5_137067
    L5_137067 = L5_137067.on_renamed
    L5_137067(L6_137068)
  end
end

L4_137054.execute_impl = L5_137055
return L4_137054
