local L0_169814, L3_169817, L4_169818 = require, "model.constants", nil
L0_169814 = L0_169814(L3_169817)
L3_169817 = require
L4_169818 = "model.defs"
L3_169817 = L3_169817(L4_169818)
L4_169818 = {}

function L4_169818.start(A0_169819, A1_169820, A2_169821)
  A0_169819.uid = A1_169820.opponent_uid
  A0_169819.phase = A1_169820.phase_num
  A0_169819.scores = A1_169820.opponent_scores
  A0_169819.state = L0_169814.tournament_battle_state.started
  A0_169819.started_at = A1_169820.started_at or A2_169821:command_server_time()
  local L3_169822, L4_169823 = A2_169821:rand32(), A2_169821
  A0_169819.seed = L3_169822
end

function L4_169818.get_scores(A0_169824)
  local L1_169825
  L1_169825 = A0_169824.state
  if L1_169825 == L0_169814.tournament_battle_state.finished then
    L1_169825 = A0_169824.scores
    return L1_169825
  end
  L1_169825 = 0
  return L1_169825
end

function L4_169818.is_active(A0_169826)
  local L1_169827
  L1_169827 = A0_169826.state
  L1_169827 = L1_169827 == L0_169814.tournament_battle_state.started
  return L1_169827
end

function L4_169818.set_result(A0_169828, A1_169829, A2_169830, A3_169831, A4_169832)
  local L5_169833
  L5_169833 = 0
  if A1_169829 == L0_169814.battle_result_code.win then
    local L6_169834 = A0_169828.calc_scores, A3_169831
    local L7_169835 = A3_169831, A2_169830
    local L8_169836 = A2_169830, A4_169832
    local L6_169834, L9_169837 = L6_169834(L7_169835, L8_169836, A4_169832), A4_169832
    L5_169833 = L6_169834
  end
  L6_169834 = L0_169814.tournament_battle_state
  L6_169834 = L6_169834.finished
  A0_169828.state = L6_169834
  A0_169828.scores = L5_169833
  return L5_169833
end

function L4_169818.calc_scores(A0_169846, A1_169847, A2_169848)
  local L3_169849, L5_169851, L6_169852 = L3_169817, A2_169848, nil
  L3_169849 = L3_169849(L5_169851)
  if A0_169846 then
    L5_169851 = L3_169849.phase_hi_min_rating
    if L5_169851 then
      goto lbl_10
    end
  end
  L5_169851 = L3_169849.phase_lo_min_rating
  ::lbl_10::
  if A0_169846 then
    L6_169852 = L3_169849.phase_hi_max_rating
    if L6_169852 then
      goto lbl_16
    end
  end
  L6_169852 = L3_169849.phase_lo_max_rating
  ::lbl_16::
  if A1_169847 > L1_169815.tournament_settings.battle_max_rating_time then
  end
  local L7_169853 = L6_169852 - math.floor((A1_169847 - L1_169815.tournament_settings.battle_max_rating_time) * L1_169815.tournament_settings.battle_rating_speed / 100), math.max, L6_169852 - math.floor((A1_169847 - L1_169815.tournament_settings.battle_max_rating_time) * L1_169815.tournament_settings.battle_rating_speed / 100)
  local L8_169854 = math.max, L6_169852 - math.floor((A1_169847 - L1_169815.tournament_settings.battle_max_rating_time) * L1_169815.tournament_settings.battle_rating_speed / 100), L5_169851
  local L8_169854, L9_169855 = L8_169854(L6_169852 - math.floor((A1_169847 - L1_169815.tournament_settings.battle_max_rating_time) * L1_169815.tournament_settings.battle_rating_speed / 100), L5_169851), L6_169852 - math.floor((A1_169847 - L1_169815.tournament_settings.battle_max_rating_time) * L1_169815.tournament_settings.battle_rating_speed / 100)
  L7_169853 = L8_169854
  return L7_169853
end

return L4_169818
