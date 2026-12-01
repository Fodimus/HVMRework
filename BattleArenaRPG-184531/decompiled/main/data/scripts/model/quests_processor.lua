local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._model = A1_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "QuestsProcessor:_init"
  L4_2 = A0_2._model
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2._changed_daily = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_cached
  L2_2(L3_2)
  L2_2 = assert
  L4_2 = A1_2
  L3_2 = A1_2.is_readonly
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  L2_2(L3_2)
end

L4_1._init = L5_1

function L5_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L4_1.day_reset_time = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L3_1.secs_from_day_start
  L4_2 = A0_2._tz
  L4_2 = A2_2 + L4_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2 < L3_2
  return L4_2
end

L4_1.is_time_after = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L3_1.secs_from_day_start
  L4_2 = A0_2._tz
  L4_2 = A2_2 + L4_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2 > L3_2
  return L4_2
end

L4_1.is_time_before = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.secs_from_day_start
  L3_2 = A0_2._tz
  L3_2 = A1_2 + L3_2
  L4_2 = L4_1.day_reset_time
  L4_2 = L4_2()
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 - L2_2
  return L3_2
end

L4_1.get_day_start = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._tz
  L4_2 = A1_2.state
  L5_2 = L2_1.quest_state
  L5_2 = L5_2.taken
  if L4_2 ~= L5_2 then
    L4_2 = A1_2.state
    L5_2 = L2_1.quest_state
    L5_2 = L5_2.complete
    if L4_2 ~= L5_2 then
      goto lbl_28
    end
  end
  L4_2 = L4_1.day_reset_time
  L4_2 = L4_2()
  L5_2 = L3_1.day_of_time
  L6_2 = A1_2.last_complete_at
  L6_2 = L6_2 + L3_2
  L6_2 = L6_2 - L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.day_of_time
  L7_2 = A2_2 + L3_2
  L7_2 = L7_2 - L4_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 >= L6_2
  do return L5_2 end
  ::lbl_28::
  L4_2 = false
  return L4_2
end

L4_1.today_complete = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.started_at
  if L3_2 == 0 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2._tz
  L4_2 = L4_1.day_reset_time
  L4_2 = L4_2()
  L3_2 = L3_2 - L4_2
  L4_2 = L3_1.day_of_time
  L5_2 = A2_2 + L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.day_of_time
  L6_2 = A1_2.started_at
  L6_2 = L6_2 + L3_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 == L5_2
  return L4_2
end

L4_1.is_today_quest = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._tz
  L4_2 = L4_1.day_reset_time
  L4_2 = L4_2()
  L3_2 = L3_2 - L4_2
  L4_2 = A1_2.last_complete_at
  if L4_2 == 0 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L3_1.day_of_time
  L6_2 = L4_2 + L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.day_of_time
  L7_2 = A2_2 + L3_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 < L6_2
  return L5_2
end

L4_1.check_allow_start_at = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2.def
  L7_2 = A1_2
  L6_2 = A1_2.check_unlock
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.can_achieve
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  L6_2 = ipairs
  L7_2 = A1_2.def
  L7_2 = L7_2.triggers
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L2_1.quest_trigger_type
    L12_2 = L12_2.vip_level
    if L11_2 == L12_2 then
      L11_2 = L10_2.value
      L12_2 = A0_2._model
      L12_2 = L12_2.user
      L12_2 = L12_2.stats
      L12_2 = L12_2.vip_level
      if L11_2 > L12_2 then
        L11_2 = false
        return L11_2
      end
    else
      L11_2 = L10_2.type
      L12_2 = L2_1.quest_trigger_type
      L12_2 = L12_2.daily_time_after
      if L11_2 == L12_2 then
        if not A4_2 then
          L12_2 = A0_2
          L11_2 = A0_2.is_time_after
          L13_2 = L10_2.value
          L14_2 = A2_2
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          if not L11_2 then
            L11_2 = false
            return L11_2
          end
        end
      else
        L11_2 = L10_2.type
        L12_2 = L2_1.quest_trigger_type
        L12_2 = L12_2.daily_time_before
        if L11_2 == L12_2 then
          if not A4_2 then
            L12_2 = A0_2
            L11_2 = A0_2.is_time_before
            L13_2 = L10_2.value
            L14_2 = A2_2
            L11_2 = L11_2(L12_2, L13_2, L14_2)
            if not L11_2 then
              L11_2 = false
              return L11_2
            end
          end
        else
          L11_2 = L10_2.type
          L12_2 = L2_1.quest_trigger_type
          L12_2 = L12_2.team_level
          if L11_2 == L12_2 then
            if not A3_2 then
              L11_2 = L10_2.value
              L12_2 = A0_2._level
              if L11_2 > L12_2 then
                L11_2 = false
                return L11_2
              end
            end
          else
            L11_2 = L10_2.type
            L12_2 = L2_1.quest_trigger_type
            L12_2 = L12_2.vip_level_eq
            if L11_2 == L12_2 then
              L11_2 = L10_2.value
              L12_2 = A0_2._model
              L12_2 = L12_2.user
              L12_2 = L12_2.stats
              L12_2 = L12_2.vip_level
              if L11_2 ~= L12_2 then
                L11_2 = false
                return L11_2
              end
            else
              L11_2 = L10_2.type
              L12_2 = L2_1.quest_trigger_type
              L12_2 = L12_2.vip_level_less
              if L11_2 == L12_2 then
                L11_2 = L10_2.value
                L12_2 = A0_2._model
                L12_2 = L12_2.user
                L12_2 = L12_2.stats
                L12_2 = L12_2.vip_level
                if L11_2 <= L12_2 then
                  L11_2 = false
                  return L11_2
                end
              else
                L11_2 = L10_2.type
                L12_2 = L2_1.quest_trigger_type
                L12_2 = L12_2.today_not_complete
                if L11_2 == L12_2 then
                  L12_2 = A0_2
                  L11_2 = A0_2.today_complete
                  L13_2 = A0_2._model
                  L13_2 = L13_2.quests_daily
                  L14_2 = L10_2.value
                  L13_2 = L13_2[L14_2]
                  L14_2 = A2_2
                  L11_2 = L11_2(L12_2, L13_2, L14_2)
                  if L11_2 then
                    L11_2 = false
                    return L11_2
                  end
                else
                  L11_2 = L10_2.type
                  L12_2 = L2_1.quest_trigger_type
                  L12_2 = L12_2.complete_stage
                  if L11_2 == L12_2 then
                    L11_2 = A0_2._model
                    L11_2 = L11_2.stages
                    L12_2 = L10_2.value
                    L11_2 = L11_2[L12_2]
                    L11_2 = L11_2.stars
                    if L11_2 == 0 then
                      L11_2 = false
                      return L11_2
                    end
                  else
                    L11_2 = L10_2.type
                    L12_2 = L2_1.quest_trigger_type
                    L12_2 = L12_2.have_item
                    if L11_2 == L12_2 then
                      L11_2 = A0_2._model
                      L11_2 = L11_2.inventory
                      L11_2 = L11_2.items
                      L12_2 = L10_2.value
                      L11_2 = L11_2[L12_2]
                      if L11_2 == 0 then
                        L11_2 = false
                        return L11_2
                      end
                    else
                      L11_2 = L10_2.type
                      L12_2 = L2_1.quest_trigger_type
                      L12_2 = L12_2.payment_active
                      if L11_2 == L12_2 then
                        L11_2 = A0_2._model
                        L11_2 = L11_2.donate
                        L12_2 = L10_2.value
                        L11_2 = L11_2[L12_2]
                        L12_2 = L11_2
                        L11_2 = L11_2.state
                        L13_2 = A2_2
                        L11_2 = L11_2(L12_2, L13_2)
                        L12_2 = L2_1.donate_state
                        L12_2 = L12_2.active
                        if L11_2 ~= L12_2 then
                          L11_2 = false
                          return L11_2
                        end
                      else
                        L11_2 = L10_2.type
                        L12_2 = L2_1.quest_trigger_type
                        L12_2 = L12_2.exercise_is_active
                        if L11_2 == L12_2 then
                          L11_2 = A0_2._model
                          L11_2 = L11_2.special_stages
                          L12_2 = L11_2
                          L11_2 = L11_2.is_active
                          L13_2 = A2_2
                          L14_2 = L10_2.value
                          L15_2 = A3_2
                          L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
                          if not L11_2 then
                            L11_2 = false
                            return L11_2
                          end
                        else
                          L11_2 = L10_2.type
                          L12_2 = L2_1.quest_trigger_type
                          L12_2 = L12_2.hardness_available
                          if L11_2 == L12_2 then
                            L11_2 = A0_2._model
                            L11_2 = L11_2.stages
                            L12_2 = L11_2
                            L11_2 = L11_2.is_hardness_available
                            L13_2 = L10_2.value
                            L11_2 = L11_2(L12_2, L13_2)
                            if not L11_2 then
                              L11_2 = false
                              return L11_2
                            end
                          else
                            L11_2 = L10_2.type
                            L12_2 = L2_1.quest_trigger_type
                            L12_2 = L12_2.tournament_available
                            if L11_2 == L12_2 then
                              L11_2 = A0_2._model
                              L11_2 = L11_2.actions
                              L11_2 = L11_2.tournament
                              if L11_2 then
                                L11_2 = A0_2._model
                                L11_2 = L11_2.actions
                                L11_2 = L11_2.tournament
                                L12_2 = L11_2
                                L11_2 = L11_2.season_is_active
                                L13_2 = A2_2
                                L11_2 = L11_2(L12_2, L13_2)
                                if not L11_2 then
                                  L11_2 = false
                                  return L11_2
                                end
                              end
                            else
                              L11_2 = L10_2.type
                              L12_2 = L2_1.quest_trigger_type
                              L12_2 = L12_2.quantum_converter_available
                              if L11_2 == L12_2 then
                                L11_2 = A0_2._model
                                L11_2 = L11_2.actions
                                L11_2 = L11_2.quantum_converter
                                if L11_2 then
                                  L11_2 = A0_2._model
                                  L11_2 = L11_2.actions
                                  L11_2 = L11_2.quantum_converter
                                  L12_2 = L11_2
                                  L11_2 = L11_2.get_info
                                  L13_2 = A2_2
                                  L11_2 = L11_2(L12_2, L13_2)
                                  L11_2 = L11_2.active
                                  if not L11_2 then
                                    L11_2 = false
                                    return L11_2
                                  end
                                end
                              else
                                L11_2 = L10_2.type
                                L12_2 = L2_1.quest_trigger_type
                                L12_2 = L12_2.assignments_pass_available
                                if L11_2 == L12_2 then
                                  L11_2 = A0_2._model
                                  L11_2 = L11_2.assignments
                                  if L11_2 then
                                    L11_2 = A0_2._model
                                    L11_2 = L11_2.assignments
                                    L12_2 = L11_2
                                    L11_2 = L11_2.have_pass
                                    L13_2 = A2_2
                                    L11_2 = L11_2(L12_2, L13_2)
                                    if not L11_2 then
                                      L11_2 = false
                                      return L11_2
                                    end
                                  end
                                else
                                  L11_2 = L10_2.type
                                  L12_2 = L2_1.quest_trigger_type
                                  L12_2 = L12_2.bastion_available
                                  if L11_2 == L12_2 then
                                    L11_2 = A0_2._model
                                    L11_2 = L11_2.actions
                                    L11_2 = L11_2.bastion
                                    if L11_2 then
                                      L11_2 = A0_2._model
                                      L11_2 = L11_2.actions
                                      L11_2 = L11_2.bastion
                                      L12_2 = L11_2
                                      L11_2 = L11_2.season_is_active
                                      L13_2 = A2_2
                                      L11_2 = L11_2(L12_2, L13_2)
                                      if not L11_2 then
                                        L11_2 = false
                                        return L11_2
                                      end
                                    end
                                  else
                                    L11_2 = L10_2.type
                                    L12_2 = L2_1.quest_trigger_type
                                    L12_2 = L12_2.start_quest_stage
                                    if L11_2 == L12_2 then
                                      L11_2 = A0_2._model
                                      L11_2 = L11_2.start_quests
                                      L12_2 = L11_2
                                      L11_2 = L11_2.is_active
                                      L13_2 = A2_2
                                      L11_2 = L11_2(L12_2, L13_2)
                                      if L11_2 then
                                        L11_2 = L10_2.value
                                        L12_2 = A0_2._model
                                        L12_2 = L12_2.start_quests
                                        L13_2 = L12_2
                                        L12_2 = L12_2.get_stage
                                        L14_2 = A2_2
                                        L12_2 = L12_2(L13_2, L14_2)
                                      end
                                      if L11_2 > L12_2 then
                                        L11_2 = false
                                        return L11_2
                                      end
                                    else
                                      L11_2 = log
                                      L11_2 = L11_2.error
                                      L12_2 = "unknown trigger type"
                                      L13_2 = L10_2.type
                                      L11_2(L12_2, L13_2)
                                      L11_2 = false
                                      return L11_2
                                    end
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L6_2 = true
  return L6_2
end

L4_1.check_triggers = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.start
  L2_2(L3_2)
end

L4_1.start_quest = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.quests_daily
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_state
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.taken
  if L5_2 ~= L6_2 then
    L6_2 = L2_1.quest_state
    L6_2 = L6_2.complete
    if L5_2 ~= L6_2 then
      goto lbl_63
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.today_complete
  L8_2 = L4_2
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "[quest]"
    L8_2 = "new day:"
    L9_2 = L4_2.last_complete_at
    L10_2 = A2_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L2_1.quest_state
    L5_2 = L6_2.inactive
    L4_2.state = L5_2
    L4_2.progress = 0
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "QuestsProcessor quest"
    L8_2 = L4_2.id
    L9_2 = "->inactive"
    L6_2(L7_2, L8_2, L9_2)
    L3_2 = true
  else
    L6_2 = L2_1.quest_state
    L6_2 = L6_2.complete
    if L5_2 == L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.check_triggers
      L8_2 = L4_2
      L9_2 = A2_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if not L6_2 then
        L6_2 = L2_1.quest_state
        L5_2 = L6_2.inactive
        L4_2.state = L5_2
        L4_2.progress = 0
        L6_2 = log
        L6_2 = L6_2.debug
        L7_2 = "QuestsProcessor quest"
        L8_2 = L4_2.id
        L9_2 = "->inactive"
        L6_2(L7_2, L8_2, L9_2)
        L3_2 = true
      end
    end
  end
  ::lbl_63::
  L7_2 = L4_2
  L6_2 = L4_2.is_inactive
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.check_allow_start_at
    L8_2 = L4_2
    L9_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.check_triggers
      L8_2 = L4_2
      L9_2 = A2_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.start_quest
        L8_2 = L4_2
        L6_2(L7_2, L8_2)
        L5_2 = L4_2.state
        L3_2 = true
      end
    end
  end
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.check_triggers
    L8_2 = L4_2
    L9_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if not L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.inactive
      L4_2.state = L6_2
      L4_2.progress = 0
      L6_2 = log
      L6_2 = L6_2.debug
      L7_2 = "QuestsProcessor quest"
      L8_2 = L4_2.id
      L9_2 = "->inactive"
      L6_2(L7_2, L8_2, L9_2)
      L3_2 = true
    else
      L6_2 = L4_2.progress
      L7_2 = L4_2.def
      L7_2 = L7_2.progress_target
      if L6_2 >= L7_2 then
        L6_2 = L2_1.quest_state
        L6_2 = L6_2.complete
        L4_2.state = L6_2
        L4_2.last_complete_at = A2_2
        L6_2 = log
        L6_2 = L6_2.debug
        L7_2 = "QuestsProcessor quest"
        L8_2 = L4_2.id
        L9_2 = "->complete"
        L6_2(L7_2, L8_2, L9_2)
        L3_2 = true
      end
    end
  end
  return L3_2
end

L4_1.process_daily = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = false
  L4_2 = true
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2._lines
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    if L10_2 then
      L11_2 = L10_2.state
      if L11_2 then
        goto lbl_17
      end
    end
    L11_2 = L2_1.quest_state
    L11_2 = L11_2.inactive
    ::lbl_17::
    L12_2 = L2_1.quest_state
    L12_2 = L12_2.inactive
    if L11_2 == L12_2 then
      if L4_2 then
        L12_2 = A0_2._model
        L12_2 = L12_2.quests_lines
        L13_2 = L9_2.id
        L10_2 = L12_2[L13_2]
        L13_2 = A0_2
        L12_2 = A0_2.check_triggers
        L14_2 = L10_2
        L15_2 = A2_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        if L12_2 then
          L13_2 = A0_2
          L12_2 = A0_2.start_quest
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
          L3_2 = true
        end
      end
      L4_2 = false
    else
      L12_2 = L2_1.quest_state
      L12_2 = L12_2.active
      if L11_2 == L12_2 then
        L13_2 = L10_2
        L12_2 = L10_2.get_progress
        L12_2 = L12_2(L13_2)
        L13_2 = L10_2.def
        L13_2 = L13_2.progress_target
        if L12_2 >= L13_2 then
          L12_2 = L2_1.quest_state
          L12_2 = L12_2.complete
          L10_2.state = L12_2
          L12_2 = log
          L12_2 = L12_2.debug
          L13_2 = "QuestsProcessor quest"
          L14_2 = L10_2.id
          L15_2 = "->complete"
          L16_2 = L9_2.progress_type
          L18_2 = L10_2
          L17_2 = L10_2.get_progress
          L17_2, L18_2 = L17_2(L18_2)
          L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
          L3_2 = true
        end
        L4_2 = false
      else
        L12_2 = L2_1.quest_state
        L12_2 = L12_2.complete
        if L11_2 == L12_2 then
          L4_2 = false
        else
          L12_2 = L2_1.quest_state
          L12_2 = L12_2.taken
          if L11_2 == L12_2 then
          end
        end
      end
    end
  end
  return L3_2
end

L4_1.process_line = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.start_quests
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = L4_2.state
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = L2_1.quest_state
  L5_2 = L5_2.inactive
  ::lbl_13::
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.inactive
  if L5_2 == L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.check_triggers
    L8_2 = L4_2
    L9_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.start_quest
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
      L3_2 = true
    end
  else
    L6_2 = L2_1.quest_state
    L6_2 = L6_2.active
    if L5_2 == L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.get_progress
      L6_2 = L6_2(L7_2)
      L7_2 = L4_2.def
      L7_2 = L7_2.progress_target
      if L6_2 >= L7_2 then
        L6_2 = L2_1.quest_state
        L6_2 = L6_2.complete
        L4_2.state = L6_2
        L6_2 = log
        L6_2 = L6_2.debug
        L7_2 = "QuestsProcessor quest"
        L8_2 = L4_2.id
        L9_2 = "->complete"
        L10_2 = A1_2.progress_type
        L12_2 = L4_2
        L11_2 = L4_2.get_progress
        L11_2, L12_2 = L11_2(L12_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
        L3_2 = true
      end
    end
  end
  return L3_2
end

L4_1.process_start_quest = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.season_daily_quests
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_progress
    L6_2 = L6_2(L7_2)
    if L5_2 <= L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.complete
      L4_2.state = L6_2
      L6_2 = log
      L6_2 = L6_2.debug
      L7_2 = "QuestsProcessor season daily quest"
      L8_2 = L4_2.id
      L9_2 = " ->complete"
      L6_2(L7_2, L8_2, L9_2)
      L3_2 = true
    end
  end
  return L3_2
end

L4_1.process_season_daily = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.season_static_quests
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_progress
    L6_2 = L6_2(L7_2)
    if L5_2 <= L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.complete
      L4_2.state = L6_2
      L6_2 = log
      L6_2 = L6_2.debug
      L7_2 = "QuestsProcessor season static quest"
      L8_2 = A1_2.id
      L9_2 = " ->complete"
      L6_2(L7_2, L8_2, L9_2)
      L3_2 = true
    end
  end
  return L3_2
end

L4_1.process_season_static = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.count
  if not L3_2 then
    L3_2 = 1
  end
  if L3_2 == 0 then
    return
  end
  L4_2 = A2_2.id
  if L4_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.progress_data
    if L4_2 then
      L4_2 = next
      L5_2 = A1_2.def
      L5_2 = L5_2.progress_data
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = L0_1.is_element_in_table
        L5_2 = A1_2.def
        L5_2 = L5_2.progress_data
        L6_2 = A2_2.id
        L4_2 = L4_2(L5_2, L6_2)
        if not L4_2 then
          return
        end
      end
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.add_progress
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L4_1.process_quest_events_progress = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.quests_daily
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L10_2 = A0_2._model
    L10_2 = L10_2.quests_daily
    L10_2 = L10_2[L9_2]
    L12_2 = L10_2
    L11_2 = L10_2.get_state
    L13_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L2_1.quest_state
    L12_2 = L12_2.active
    if L11_2 == L12_2 then
      L12_2 = L8_2.progress_type
      L12_2 = A1_2[L12_2]
      if L12_2 then
        L13_2 = ipairs
        L14_2 = L12_2
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L19_2 = A0_2
          L18_2 = A0_2.process_quest_events_progress
          L20_2 = L10_2
          L21_2 = L17_2
          L18_2(L19_2, L20_2, L21_2)
        end
        L13_2 = L10_2.progress
        L14_2 = L10_2.def
        L14_2 = L14_2.progress_target
        if L13_2 >= L14_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_daily_events = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = false
  L3_2 = ipairs
  L4_2 = L1_1.quests_lines
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = A0_2._lines
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L9_2 = A0_2._lines
      L9_2 = L9_2[L8_2]
      L9_2 = L9_2.state
      if L9_2 then
        goto lbl_19
      end
    end
    L9_2 = L2_1.quest_state
    L9_2 = L9_2.inactive
    ::lbl_19::
    L10_2 = L2_1.quest_state
    L10_2 = L10_2.active
    if L9_2 == L10_2 then
      L10_2 = L7_2.progress_type
      L10_2 = A1_2[L10_2]
      if L10_2 then
        L11_2 = A0_2._model
        L11_2 = L11_2.quests_lines
        L11_2 = L11_2[L8_2]
        L12_2 = ipairs
        L13_2 = L10_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L18_2 = A0_2
          L17_2 = A0_2.process_quest_events_progress
          L19_2 = L11_2
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
        end
        L12_2 = L11_2.progress
        L13_2 = L11_2.def
        L13_2 = L13_2.progress_target
        if L12_2 >= L13_2 then
          L2_2 = true
        end
      end
    end
  end
  return L2_2
end

L4_1.process_lines_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.start_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L10_2 = A0_2._model
    L10_2 = L10_2.start_quests
    L10_2 = L10_2[L9_2]
    L12_2 = L10_2
    L11_2 = L10_2.get_state
    L13_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L2_1.quest_state
    L12_2 = L12_2.active
    if L11_2 == L12_2 then
      L12_2 = L8_2.progress_type
      L12_2 = A1_2[L12_2]
      if L12_2 then
        L13_2 = ipairs
        L14_2 = L12_2
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L19_2 = A0_2
          L18_2 = A0_2.process_quest_events_progress
          L20_2 = L10_2
          L21_2 = L17_2
          L18_2(L19_2, L20_2, L21_2)
        end
        L13_2 = L10_2.progress
        L14_2 = L10_2.def
        L14_2 = L14_2.progress_target
        if L13_2 >= L14_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_start_quest_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.season_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._model
    L9_2 = L9_2.season_daily_quests
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2.state
    L11_2 = L2_1.quest_state
    L11_2 = L11_2.active
    if L10_2 == L11_2 then
      L10_2 = L8_2.progress_type
      L10_2 = A1_2[L10_2]
      if L10_2 then
        L11_2 = ipairs
        L12_2 = L10_2
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L17_2 = A0_2
          L16_2 = A0_2.process_quest_events_progress
          L18_2 = L9_2
          L19_2 = L15_2
          L16_2(L17_2, L18_2, L19_2)
        end
        L12_2 = L9_2
        L11_2 = L9_2.get_progress_target
        L11_2 = L11_2(L12_2)
        L12_2 = L9_2.progress
        if L11_2 <= L12_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_season_daily_events = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = false
  L3_2 = ipairs
  L4_2 = L1_1.season_quests
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._model
    L8_2 = L8_2.season_static_quests
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2.state
    L10_2 = L2_1.quest_state
    L10_2 = L10_2.active
    if L9_2 == L10_2 then
      L9_2 = L7_2.progress_type
      L9_2 = A1_2[L9_2]
      if L9_2 then
        L10_2 = ipairs
        L11_2 = L9_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L16_2 = A0_2
          L15_2 = A0_2.process_quest_events_progress
          L17_2 = L8_2
          L18_2 = L14_2
          L15_2(L16_2, L17_2, L18_2)
        end
        L11_2 = L8_2
        L10_2 = L8_2.get_progress_target
        L10_2 = L10_2(L11_2)
        L11_2 = L8_2.progress
        if L10_2 <= L11_2 then
          L2_2 = true
        end
      end
    end
  end
  return L2_2
end

L4_1.process_season_static_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.guild_battle_pass_daily_quests
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A1_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_progress
    L6_2 = L6_2(L7_2)
    if L5_2 <= L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.complete
      L4_2.state = L6_2
      L6_2 = log
      L6_2 = L6_2.debug
      L7_2 = "QuestsProcessor guild_bp daily quest"
      L8_2 = L4_2.id
      L9_2 = " ->complete"
      L6_2(L7_2, L8_2, L9_2)
      L3_2 = true
    end
  end
  return L3_2
end

L4_1.process_guild_bp_daily = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.guild_bp_daily_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._model
    L9_2 = L9_2.guild_battle_pass_daily_quests
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_state
    L12_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_1.quest_state
    L11_2 = L11_2.inactive
    if L10_2 ~= L11_2 then
      L11_2 = L8_2.progress_type
      L11_2 = A1_2[L11_2]
      if L11_2 then
        L12_2 = ipairs
        L13_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L18_2 = A0_2
          L17_2 = A0_2.process_quest_events_progress
          L19_2 = L9_2
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
        end
        L13_2 = L9_2
        L12_2 = L9_2.get_progress_target
        L12_2 = L12_2(L13_2)
        L13_2 = L9_2.progress
        if L12_2 <= L13_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_guild_bp_daily_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.festive_quests
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A1_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_progress
    L6_2 = L6_2(L7_2)
    if L5_2 <= L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.complete
      L4_2.state = L6_2
      L3_2 = true
    end
  end
  return L3_2
end

L4_1.process_festive = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.festive_event_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._model
    L9_2 = L9_2.festive_quests
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_state
    L12_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_1.quest_state
    L11_2 = L11_2.inactive
    if L10_2 ~= L11_2 then
      L11_2 = L8_2.progress_type
      L11_2 = A1_2[L11_2]
      if L11_2 then
        L12_2 = ipairs
        L13_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L18_2 = A0_2
          L17_2 = A0_2.process_quest_events_progress
          L19_2 = L9_2
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
        end
        L13_2 = L9_2
        L12_2 = L9_2.get_progress_target
        L12_2 = L12_2(L13_2)
        L13_2 = L9_2.progress
        if L12_2 <= L13_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_festive_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.military_quests
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A1_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_progress
    L6_2 = L6_2(L7_2)
    if L5_2 <= L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.complete
      L4_2.state = L6_2
      L6_2 = log
      L6_2 = L6_2.debug
      L7_2 = "QuestsProcessor guild_bp daily quest"
      L8_2 = L4_2.id
      L9_2 = " ->complete"
      L6_2(L7_2, L8_2, L9_2)
      L3_2 = true
    end
  end
  return L3_2
end

L4_1.process_military_missions = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.military_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._model
    L9_2 = L9_2.military_quests
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_state
    L12_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_1.quest_state
    L11_2 = L11_2.inactive
    if L10_2 ~= L11_2 then
      L11_2 = L8_2.progress_type
      L11_2 = A1_2[L11_2]
      if L11_2 then
        L12_2 = ipairs
        L13_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L18_2 = A0_2
          L17_2 = A0_2.process_quest_events_progress
          L19_2 = L9_2
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
        end
        L13_2 = L9_2
        L12_2 = L9_2.get_progress_target
        L12_2 = L12_2(L13_2)
        L13_2 = L9_2.progress
        if L12_2 <= L13_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_military_missions_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = false
  L4_2 = A0_2._model
  L4_2 = L4_2.bingo_titans_quests
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A1_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.state
  L6_2 = L2_1.quest_state
  L6_2 = L6_2.active
  if L5_2 == L6_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_progress
    L6_2 = L6_2(L7_2)
    if L5_2 <= L6_2 then
      L6_2 = L2_1.quest_state
      L6_2 = L6_2.complete
      L4_2.state = L6_2
      L6_2 = log
      L6_2 = L6_2.debug
      L7_2 = "QuestsProcessor bingo_titans quest"
      L8_2 = L4_2.id
      L9_2 = " ->complete"
      L6_2(L7_2, L8_2, L9_2)
      L3_2 = true
    end
  end
  return L3_2
end

L4_1.process_bingo_titans = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.bingo_titans_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._model
    L9_2 = L9_2.bingo_titans_quests
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_state
    L12_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_1.quest_state
    L11_2 = L11_2.inactive
    if L10_2 ~= L11_2 then
      L11_2 = L8_2.progress_type
      L11_2 = A1_2[L11_2]
      if L11_2 then
        L12_2 = ipairs
        L13_2 = L11_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L18_2 = A0_2
          L17_2 = A0_2.process_quest_events_progress
          L19_2 = L9_2
          L20_2 = L16_2
          L17_2(L18_2, L19_2, L20_2)
        end
        L13_2 = L9_2
        L12_2 = L9_2.get_progress_target
        L12_2 = L12_2(L13_2)
        L13_2 = L9_2.progress
        if L12_2 <= L13_2 then
          L3_2 = true
        end
      end
    end
  end
  return L3_2
end

L4_1.process_bingo_titans_events = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._model
  L3_2 = L3_2.depths_chaos_quests
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A1_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.disabled
  if not L4_2 then
    L4_2 = L3_2.show_id
    if L4_2 ~= 0 then
      L4_2 = L3_2.state
      L5_2 = L2_1.quest_state
      L5_2 = L5_2.active
      if L4_2 == L5_2 then
        L5_2 = L3_2
        L4_2 = L3_2.get_progress
        L4_2 = L4_2(L5_2)
        L6_2 = L3_2
        L5_2 = L3_2.get_progress_target
        L5_2 = L5_2(L6_2)
        if L4_2 >= L5_2 then
          L4_2 = L2_1.quest_state
          L4_2 = L4_2.complete
          L3_2.state = L4_2
          L4_2 = true
          return L4_2
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L4_1.process_depths_chaos = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_1.depths_chaos_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._model
    L9_2 = L9_2.depths_chaos_quests
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_state
    L12_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L8_2.disabled
    if not L11_2 then
      L11_2 = L9_2.show_id
      if L11_2 ~= 0 then
        L11_2 = L2_1.quest_state
        L11_2 = L11_2.active
        if L10_2 ~= L11_2 then
          L11_2 = L2_1.quest_state
          L11_2 = L11_2.complete
          if L10_2 ~= L11_2 then
            goto lbl_50
          end
        end
        L11_2 = L8_2.progress_type
        L11_2 = A1_2[L11_2]
        if L11_2 then
          L12_2 = ipairs
          L13_2 = L11_2
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L18_2 = A0_2
            L17_2 = A0_2.process_quest_events_progress
            L19_2 = L9_2
            L20_2 = L16_2
            L17_2(L18_2, L19_2, L20_2)
          end
          L13_2 = L9_2
          L12_2 = L9_2.get_progress
          L12_2 = L12_2(L13_2)
          L14_2 = L9_2
          L13_2 = L9_2.get_progress_target
          L13_2 = L13_2(L14_2)
          if L12_2 >= L13_2 then
            L3_2 = true
          end
        end
      end
    end
    ::lbl_50::
  end
  return L3_2
end

L4_1.process_depths_chaos_events = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2._lines = L1_2
  L1_2 = pairs
  L2_2 = A0_2._model
  L2_2 = L2_2.quests_lines
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._lines
    L7_2 = tonumber
    L8_2 = L4_2
    L7_2 = L7_2(L8_2)
    L6_2[L7_2] = L5_2
  end
end

L4_1.cache_lines = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2._model
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.tz
  A0_2._tz = L1_2
  L1_2 = A0_2._model
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  A0_2._level = L1_2
end

L4_1.update_cached = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "QuestsProcessor:process"
  L5_2 = L0_1.tostringf
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = "now:"
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_cached
  L3_2(L4_2)
  L3_2 = A0_2._model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._model
  L4_2 = L4_2.guild_battle_pass
  L5_2 = L4_2
  L4_2 = L4_2.is_active
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._model
  L5_2 = L5_2.start_quests
  L6_2 = L5_2
  L5_2 = L5_2.is_active
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._model
  L6_2 = L6_2.actions
  L6_2 = L6_2.military_missions
  L7_2 = L6_2
  L6_2 = L6_2.is_active
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._model
  L7_2 = L7_2.actions
  L7_2 = L7_2.bingo_titans
  L8_2 = L7_2
  L7_2 = L7_2.is_active
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2._model
  L8_2 = L8_2.actions
  L8_2 = L8_2.festive_event
  L9_2 = L8_2
  L8_2 = L8_2.is_active
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2._model
  L9_2 = L9_2.actions
  L9_2 = L9_2.depths_chaos
  L10_2 = L9_2
  L9_2 = L9_2.is_active
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = A0_2._model
    L9_2 = L9_2.depths_chaos_quests
    L10_2 = L9_2
    L9_2 = L9_2.need_reset
    L11_2 = A2_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = not L9_2
  end
  L10_2 = true
  while L10_2 do
    L10_2 = false
    L12_2 = A0_2
    L11_2 = A0_2.cache_lines
    L11_2(L12_2)
    L11_2 = ipairs
    L12_2 = L1_1.quests_daily
    L12_2 = L12_2.by_id_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A0_2
      L16_2 = A0_2.process_daily
      L18_2 = L15_2
      L19_2 = A2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      if L16_2 then
        L10_2 = true
      end
    end
    L11_2 = assert
    L12_2 = L1_1.quests_lines
    L12_2 = L12_2.by_sorted_line_id_sorted
    L11_2(L12_2)
    L11_2 = ipairs
    L12_2 = L1_1.quests_lines
    L12_2 = L12_2.by_sorted_line_id_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A0_2
      L16_2 = A0_2.process_line
      L18_2 = L15_2
      L19_2 = A2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      if L16_2 then
        L10_2 = true
      end
    end
    if L5_2 then
      L11_2 = ipairs
      L12_2 = L1_1.start_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = log
        L16_2 = L16_2.debug
        L17_2 = "QuestsProcessor"
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
        L17_2 = A0_2
        L16_2 = A0_2.process_start_quest
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L3_2 then
      L11_2 = ipairs
      L12_2 = L1_1.season_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_season_daily
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
      L11_2 = ipairs
      L12_2 = L1_1.season_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_season_static
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L4_2 then
      L11_2 = ipairs
      L12_2 = L1_1.guild_bp_daily_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_guild_bp_daily
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L6_2 then
      L11_2 = ipairs
      L12_2 = L1_1.military_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_military_missions
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L8_2 then
      L11_2 = ipairs
      L12_2 = L1_1.festive_event_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_festive
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L9_2 then
      L11_2 = ipairs
      L12_2 = L1_1.depths_chaos_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_depths_chaos
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
  end
  L12_2 = A0_2
  L11_2 = A0_2.process_daily_events
  L13_2 = A1_2
  L14_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  if L11_2 then
    L10_2 = true
  end
  L12_2 = A0_2
  L11_2 = A0_2.process_lines_events
  L13_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L10_2 = true
  end
  if L5_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_start_quest_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
  end
  if L3_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_season_daily_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
    L12_2 = A0_2
    L11_2 = A0_2.process_season_static_events
    L13_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L10_2 = true
    end
  end
  if L4_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_guild_bp_daily_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
  end
  if L6_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_military_missions_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
  end
  if L8_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_festive_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
  end
  if L7_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_bingo_titans_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
  end
  if L9_2 then
    L12_2 = A0_2
    L11_2 = A0_2.process_depths_chaos_events
    L13_2 = A1_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L10_2 = true
    end
  end
  while L10_2 do
    L10_2 = false
    L12_2 = A0_2
    L11_2 = A0_2.cache_lines
    L11_2(L12_2)
    L11_2 = ipairs
    L12_2 = L1_1.quests_daily
    L12_2 = L12_2.by_id_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A0_2
      L16_2 = A0_2.process_daily
      L18_2 = L15_2
      L19_2 = A2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      if L16_2 then
        L10_2 = true
      end
    end
    L11_2 = ipairs
    L12_2 = L1_1.quests_lines
    L12_2 = L12_2.by_sorted_line_id_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A0_2
      L16_2 = A0_2.process_line
      L18_2 = L15_2
      L19_2 = A2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      if L16_2 then
        L10_2 = true
      end
    end
    if L5_2 then
      L11_2 = ipairs
      L12_2 = L1_1.start_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_start_quest
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L3_2 then
      L11_2 = ipairs
      L12_2 = L1_1.season_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_season_daily
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
      L11_2 = ipairs
      L12_2 = L1_1.season_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_season_static
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L4_2 then
      L11_2 = ipairs
      L12_2 = L1_1.guild_bp_daily_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_guild_bp_daily
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L6_2 then
      L11_2 = ipairs
      L12_2 = L1_1.military_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_military_missions
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L8_2 then
      L11_2 = ipairs
      L12_2 = L1_1.festive_event_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_festive
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L7_2 then
      L11_2 = ipairs
      L12_2 = L1_1.bingo_titans_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_bingo_titans
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
    if L9_2 then
      L11_2 = ipairs
      L12_2 = L1_1.depths_chaos_quests
      L12_2 = L12_2.by_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L17_2 = A0_2
        L16_2 = A0_2.process_depths_chaos
        L18_2 = L15_2
        L19_2 = A2_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L10_2 = true
        end
      end
    end
  end
end

L4_1.process = L5_1
return L4_1
