local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "table"
L4_1.units = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "clanwar_send_squad"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.clanwar
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event not active"
    L4_2(L5_2)
  end
  L4_2 = L3_2.current_season
  L4_2 = L4_2.join_time_to
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.guild_join_time
  if L4_2 < L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "event is locked"
    L4_2(L5_2)
  end
  L4_2 = L3_2.state
  L5_2 = L2_1.clanwar_state
  L5_2 = L5_2.prepare
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "event wrong state"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.clanwar
  L6_2 = L4_2
  L5_2 = L4_2.check_clanwar_squads
  L7_2 = A0_2.args
  L7_2 = L7_2.units
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong commands"
    L5_2(L6_2)
  end
  L5_2 = A1_2.guild
  L5_2 = L5_2.ds
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.clanwar_approved
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "approved"
    L5_2(L6_2)
  end
  L5_2 = 0
  L6_2 = {}
  L7_2 = 1
  L8_2 = L2_1.clanwar_heroes_squads_count
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2.args
    L11_2 = L11_2.units
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L11_2[1]
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.divide_units
        L14_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
        L15_2 = L14_2[1]
        if L15_2 then
          L15_2 = A0_2.throw
          L16_2 = "wrong position for titan"
          L15_2(L16_2)
        end
        L15_2 = #L12_2
        L16_2 = ipairs
        L17_2 = L12_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L20_2.id
          L21_2 = L6_2[L21_2]
          if L21_2 then
            L21_2 = A0_2.throw
            L22_2 = "use dublicated unit"
            L21_2(L22_2)
          end
          L21_2 = L20_2.id
          L6_2[L21_2] = true
        end
        L16_2 = ipairs
        L17_2 = L13_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L20_2.id
          L21_2 = L6_2[L21_2]
          if L21_2 then
            L21_2 = A0_2.throw
            L22_2 = "use dublicated unit"
            L21_2(L22_2)
          end
          L21_2 = L20_2.id
          L6_2[L21_2] = true
        end
        L16_2 = L4_2.min_heroes_count
        L16_2 = L16_2()
        if L15_2 < L16_2 then
          L16_2 = A0_2.throw
          L17_2 = "need more heroes"
          L16_2(L17_2)
        end
        if 5 < L15_2 then
          L16_2 = A0_2.throw
          L17_2 = "too many heroes"
          L16_2(L17_2)
        end
        L16_2 = #L13_2
        if 1 < L16_2 then
          L16_2 = A0_2.throw
          L17_2 = "too many pets"
          L16_2(L17_2)
        end
        L5_2 = L5_2 + 1
      end
    end
  end
  L7_2 = L2_1.clanwar_heroes_squads_count
  L7_2 = L7_2 + 1
  L8_2 = L2_1.clanwar_squads_count
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2.args
    L11_2 = L11_2.units
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L11_2[1]
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.divide_units
        L14_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
        L15_2 = L12_2[1]
        if not L15_2 then
          L15_2 = L13_2[1]
          if not L15_2 then
            goto lbl_153
          end
        end
        L15_2 = A0_2.throw
        L16_2 = "wrong position for unit"
        L15_2(L16_2)
        ::lbl_153::
        L15_2 = #L14_2
        L16_2 = ipairs
        L17_2 = L14_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L20_2.id
          L21_2 = L6_2[L21_2]
          if L21_2 then
            L21_2 = A0_2.throw
            L22_2 = "use dublicated unit"
            L21_2(L22_2)
          end
          L21_2 = L20_2.id
          L6_2[L21_2] = true
        end
        L16_2 = L4_2.min_titans_count
        L16_2 = L16_2()
        if L15_2 < L16_2 then
          L16_2 = A0_2.throw
          L17_2 = "need more titans"
          L16_2(L17_2)
        end
        if 5 < L15_2 then
          L16_2 = A0_2.throw
          L17_2 = "too many titans"
          L16_2(L17_2)
        end
        L5_2 = L5_2 + 1
      end
    end
  end
  L7_2 = 1
  L8_2 = L2_1.clanwar_squads_count
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A1_2.ds
    L11_2 = L11_2.clanwar_squad
    L11_2 = L11_2[L10_2]
    L12_2 = L11_2
    L11_2 = L11_2.set
    L13_2 = A0_2.args
    L13_2 = L13_2.units
    L13_2 = L13_2[L10_2]
    if not L13_2 then
      L13_2 = {}
    end
    L14_2 = A0_2.throw
    L11_2(L12_2, L13_2, L14_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.save_attacks
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
end

L3_1.execute_user_world = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar_divisions
  L4_2 = L3_2
  L3_2 = L3_2.get_division
  L5_2 = A1_2.user_id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A2_2.ds
    L4_2 = L4_2.clanwar_map_divisions
    L5_2 = L4_2[L3_2]
    L7_2 = L5_2
    L6_2 = L5_2.get_defenders
    L8_2 = A1_2.exec_time
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2.user_id
    L8_2 = L7_2[L8_2]
    if L8_2 then
      L8_2 = A0_2.throw
      L9_2 = "now is defender"
      L8_2(L9_2)
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.clanwar
  L6_2 = L4_2
  L5_2 = L4_2.get_info
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.current_season
  L6_2 = L6_2.id
  L7_2 = {}
  L8_2 = 1
  L9_2 = L2_1.clanwar_squads_count
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = A0_2.args
    L12_2 = L12_2.units
    L12_2 = L12_2[L11_2]
    if L12_2 then
      L13_2 = L12_2[1]
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L7_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L8_2 = A2_2.ds
  L8_2 = L8_2.clanwar_divisions
  L9_2 = L8_2
  L8_2 = L8_2.on_send_squad
  L10_2 = A1_2.user_id
  L11_2 = L6_2
  L12_2 = table
  L12_2 = L12_2.concat
  L13_2 = L7_2
  L14_2 = ":"
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  if not L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "failed set division"
    L9_2(L10_2)
  end
end

L3_1.execute_guild_world = L4_1
return L3_1
