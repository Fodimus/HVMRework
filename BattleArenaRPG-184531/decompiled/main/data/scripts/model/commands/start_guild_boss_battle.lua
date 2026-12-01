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
L4_1.heroes = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_guild_boss_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L3_2 = L2_2.get_battle_join_price
  L3_2 = L3_2()
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_boss_attackpoints
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 > L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "need more boss attackpoints"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.can_attack
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.guild_join_time
  L8_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "you_are_not_in_current_game"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_last_battle
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.return_boss_attackpoints
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.add_boss_attackpoints
  L7_2 = -L3_2
  L8_2 = A1_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = "guild_boss"
  L7_2 = A0_2
  L6_2 = A0_2.divide_units
  L8_2 = A0_2.args
  L8_2 = L8_2.heroes
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = #L6_2
  if L8_2 < 1 then
    L9_2 = A0_2.throw
    L10_2 = "empty heroes"
    L9_2(L10_2)
  end
  if 5 < L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many heroes"
    L9_2(L10_2)
  end
  L9_2 = #L7_2
  if 1 < L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many pets"
    L9_2(L10_2)
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.guild_boss_heroes
  L11_2 = L9_2
  L10_2 = L9_2.set_resurrect_time
  L12_2 = A1_2
  L13_2 = A1_2.exec_time
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.squad
  L10_2 = L10_2[L5_2]
  L12_2 = L10_2
  L11_2 = L10_2.set
  L13_2 = A0_2.args
  L13_2 = L13_2.heroes
  L14_2 = A0_2.throw
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = ipairs
  L12_2 = A0_2.args
  L12_2 = L12_2.heroes
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = nil
    L17_2 = L15_2.type
    L18_2 = L2_1.unit_type
    L18_2 = L18_2.hero
    if L17_2 ~= L18_2 then
      L17_2 = L15_2.type
      L18_2 = L2_1.unit_type
      L18_2 = L18_2.pet
      if L17_2 ~= L18_2 then
        goto lbl_108
      end
    end
    L17_2 = L15_2.id
    L17_2 = L9_2[L17_2]
    L18_2 = L17_2
    L17_2 = L17_2.dump
    L19_2 = A1_2.exec_time
    L17_2 = L17_2(L18_2, L19_2)
    L16_2 = L17_2
    L17_2 = A0_2.assert
    L18_2 = L16_2.is_dead
    L18_2 = L18_2 == false
    L19_2 = "try use dead hero"
    L17_2(L18_2, L19_2)
    goto lbl_121
    ::lbl_108::
    L17_2 = L15_2.type
    L18_2 = L2_1.unit_type
    L18_2 = L18_2.mercenary
    if L17_2 == L18_2 then
      L17_2 = A1_2.ds
      L17_2 = L17_2.mercenaries
      L16_2 = L17_2.guild_boss
      L18_2 = L10_2
      L17_2 = L10_2.remove_mercenary
      L17_2(L18_2)
      L18_2 = L16_2
      L17_2 = L16_2.use
      L19_2 = A0_2
      L17_2(L18_2, L19_2)
    end
    ::lbl_121::
  end
  L12_2 = L2_2
  L11_2 = L2_2.set_battle
  L14_2 = A1_2
  L13_2 = A1_2.rand32
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L13_2(L14_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L11_2 = {}
  A0_2.dnt_show_spent = L11_2
  L11_2 = A0_2.dnt_show_spent
  L11_2.boss_attackpoints = true
end

L3_1.execute_impl = L4_1
return L3_1
