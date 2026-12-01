local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.point_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hero_event_fortune_roll"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_1.hero_event_settings
  L3_2 = L3_2.fortune_price
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_he_attack
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 > L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "need more he_attack"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_he_attack
  L7_2 = L3_2
  L8_2 = A1_2.exec_time
  L9_2 = A0_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_scores
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.hero_event_enemy_map
  L6_2 = A0_2.args
  L6_2 = L6_2.point_id
  L6_2 = L5_2[L6_2]
  L8_2 = L6_2
  L7_2 = L6_2.dump
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.is_available
  if L8_2 then
    L8_2 = L7_2.fortune
    if L8_2 then
      goto lbl_48
    end
  end
  L8_2 = A0_2.throw
  L9_2 = "no fortune rewards"
  L8_2(L9_2)
  ::lbl_48::
  L8_2 = ipairs
  L9_2 = L7_2.fortune
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_win
    if L13_2 then
      L13_2 = L12_2.slot_type
      if L13_2 == "negative" then
        L14_2 = L5_2
        L13_2 = L5_2.on_negative_fortune
        L13_2(L14_2)
      else
        L14_2 = L5_2
        L13_2 = L5_2.on_positive_fortune
        L13_2(L14_2)
      end
      L14_2 = A0_2
      L13_2 = A0_2.apply_fortune_buff
      L15_2 = A1_2
      L16_2 = L12_2
      L13_2(L14_2, L15_2, L16_2)
      break
    end
  end
  L9_2 = L6_2
  L8_2 = L6_2.set_completed
  L8_2(L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.on_point_complete
  L10_2 = A1_2
  L11_2 = L6_2.line
  L11_2 = L11_2 + 1
  L8_2(L9_2, L10_2, L11_2)
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.buff_def
  L4_2 = A2_2.slot_type
  if L4_2 == "negative" then
    L4_2 = L3_2.type
    if L4_2 == "relic" then
      L4_2 = A2_2.buff_id
      if L4_2 then
        L4_2 = A1_2.ds
        L4_2 = L4_2.hero_event_battle_buffs
        L5_2 = A2_2.buff_id
        L5_2 = L4_2[L5_2]
        L7_2 = L5_2
        L6_2 = L5_2.clear
        L6_2(L7_2)
    end
    else
      L4_2 = L3_2.type
      if L4_2 == "tag" then
        L4_2 = A2_2.buff_id
        if L4_2 then
          L4_2 = A1_2.ds
          L4_2 = L4_2.hero_event_battle_tags
          L5_2 = A2_2.buff_id
          L5_2 = L4_2[L5_2]
          L7_2 = L5_2
          L6_2 = L5_2.delete_buff
          L8_2 = A2_2.tag
          L6_2(L7_2, L8_2)
      end
      else
        L4_2 = L3_2.type
        if L4_2 == "energy" then
          L4_2 = A1_2.ds
          L4_2 = L4_2.hero_event_squad
          L6_2 = L4_2
          L5_2 = L4_2.apply_recover_buff_energy
          L7_2 = A1_2
          L8_2 = {}
          L9_2 = L3_2.arg
          L9_2 = -L9_2
          L8_2.arg = L9_2
          L9_2 = A0_2
          L5_2(L6_2, L7_2, L8_2, L9_2)
        else
          L4_2 = L3_2.type
          if L4_2 == "health" then
            L4_2 = A1_2.ds
            L4_2 = L4_2.hero_event_squad
            L6_2 = L4_2
            L5_2 = L4_2.apply_recover_buff_health
            L7_2 = A1_2
            L8_2 = {}
            L9_2 = L3_2.arg
            L9_2 = -L9_2
            L8_2.arg = L9_2
            L9_2 = A0_2
            L5_2(L6_2, L7_2, L8_2, L9_2)
          end
        end
      end
    end
  else
    L4_2 = L3_2.type
    if L4_2 == "relic" then
      L4_2 = A2_2.buff_id
      if L4_2 then
        L4_2 = A1_2.ds
        L4_2 = L4_2.hero_event_battle_buffs
        L5_2 = A2_2.buff_id
        L5_2 = L4_2[L5_2]
        L7_2 = L5_2
        L6_2 = L5_2.set_data
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
    end
    else
      L4_2 = L3_2.type
      if L4_2 == "tag" then
        L4_2 = A2_2.buff_id
        if L4_2 then
          L4_2 = A1_2.ds
          L4_2 = L4_2.hero_event_battle_tags
          L5_2 = A2_2.buff_id
          L5_2 = L4_2[L5_2]
          L7_2 = L5_2
          L6_2 = L5_2.set_data
          L8_2 = A2_2
          L6_2(L7_2, L8_2)
      end
      else
        L4_2 = L3_2.type
        if L4_2 == "energy" then
          L4_2 = A1_2.ds
          L4_2 = L4_2.hero_event_squad
          L6_2 = L4_2
          L5_2 = L4_2.apply_recover_buff_energy
          L7_2 = A1_2
          L8_2 = L3_2
          L9_2 = A0_2
          L5_2(L6_2, L7_2, L8_2, L9_2)
        else
          L4_2 = L3_2.type
          if L4_2 == "health" then
            L4_2 = A1_2.ds
            L4_2 = L4_2.hero_event_squad
            L6_2 = L4_2
            L5_2 = L4_2.apply_recover_buff_health
            L7_2 = A1_2
            L8_2 = L3_2
            L9_2 = A0_2
            L5_2(L6_2, L7_2, L8_2, L9_2)
          else
            L4_2 = L3_2.type
            if L4_2 == "he_coins" then
              L4_2 = A1_2.ds
              L4_2 = L4_2.actions
              L4_2 = L4_2.hero_event
              L5_2 = L4_2
              L4_2 = L4_2.get_modifier
              L6_2 = A1_2.exec_time
              L4_2 = L4_2(L5_2, L6_2)
              if not L4_2 then
                L4_2 = 1
              end
              L5_2 = A1_2.ds
              L5_2 = L5_2.user
              L6_2 = L5_2
              L5_2 = L5_2.add_he_coins
              L7_2 = L3_2.arg
              L7_2 = L7_2 * L4_2
              L8_2 = A0_2
              L5_2(L6_2, L7_2, L8_2)
              L5_2 = {}
              L6_2 = L3_1.reward_type
              L6_2 = L6_2.he_coins
              L5_2.type = L6_2
              L6_2 = L3_2.arg
              L6_2 = L6_2 * L4_2
              L5_2.amount = L6_2
              A0_2.add_he_coins = L5_2
            else
              L4_2 = L3_2.type
              if L4_2 == "hire" then
                L4_2 = A2_2.mercenary
                if L4_2 then
                  L4_2 = A2_2.hero_level
                  if not L4_2 then
                    L4_2 = A1_2.ds
                    L4_2 = L4_2.user
                    L5_2 = L4_2
                    L4_2 = L4_2.get_team_level
                    L4_2 = L4_2(L5_2)
                  end
                  L5_2 = A1_2.ds
                  L5_2 = L5_2.hero_event_mercenary
                  L6_2 = A2_2.mercenary
                  L6_2 = L5_2[L6_2]
                  L7_2 = L6_2
                  L6_2 = L6_2.set_data
                  L8_2 = L4_2
                  L6_2(L7_2, L8_2)
                end
              end
            end
          end
        end
      end
    end
  end
end

L4_1.apply_fortune_buff = L5_1
return L4_1
