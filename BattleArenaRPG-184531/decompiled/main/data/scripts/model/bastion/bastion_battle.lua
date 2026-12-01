local L0_119612, L3_119615, L4_119616 = require, "model.constants", nil
L0_119612 = L0_119612(L3_119615)
L3_119615 = require
L4_119616 = "model.defs"
L3_119615 = L3_119615(L4_119616)
L4_119616 = {}

function L4_119616.start(A0_119625, A1_119626, A2_119627)
  A0_119625.uid = A1_119626.opponent_uid
  A0_119625.phase = A1_119626.phase_num
  A0_119625.state = L0_119612.tournament_battle_state.started
  A0_119625.started_at = A1_119626.started_at or A2_119627:command_server_time()
  local L3_119628, L4_119629 = A2_119627:rand32(), A2_119627
  A0_119625.seed = L3_119628
end

function L4_119616.get_scores(A0_119630)
  local L1_119631
  L1_119631 = A0_119630.state
  if L1_119631 == L0_119612.tournament_battle_state.finished then
    L1_119631 = A0_119630.scores
    return L1_119631
  end
  L1_119631 = 0
  return L1_119631
end

function L4_119616.is_active(A0_119632)
  local L1_119633
  L1_119633 = A0_119632.state
  L1_119633 = L1_119633 == L0_119612.tournament_battle_state.started
  return L1_119633
end

function L4_119616.set_result(A0_119634, A1_119635, A2_119636)
  A0_119634.state = L0_119612.tournament_battle_state.finished
  A0_119634.scores = A2_119636
  A0_119634.result = A1_119635
  A0_119634.loose_battle = 0
end

function L4_119616.get_result(A0_119637)
  return A0_119637.result
end

function L4_119616.calc_scores(A0_119638, A1_119639, A2_119640)
  local L3_119641, L5_119643, L6_119644 = L3_119615, A2_119640, nil
  L3_119641 = L3_119641(L5_119643)
  if A0_119638 then
    L5_119643 = L3_119641.phase_hi_min_rating
    if L5_119643 then
      goto lbl_10
    end
  end
  L5_119643 = L3_119641.phase_lo_min_rating
  ::lbl_10::
  if A0_119638 then
    L6_119644 = L3_119641.phase_hi_max_rating
    if L6_119644 then
      goto lbl_16
    end
  end
  L6_119644 = L3_119641.phase_lo_max_rating
  ::lbl_16::
  if A1_119639 > L1_119613.bastion_settings.battle_max_rating_time then
  end
  local L7_119645 = L6_119644 - math.floor((A1_119639 - L1_119613.bastion_settings.battle_max_rating_time) * L1_119613.bastion_settings.battle_rating_speed / 100), math.max, L6_119644 - math.floor((A1_119639 - L1_119613.bastion_settings.battle_max_rating_time) * L1_119613.bastion_settings.battle_rating_speed / 100)
  local L8_119646 = math.max, L6_119644 - math.floor((A1_119639 - L1_119613.bastion_settings.battle_max_rating_time) * L1_119613.bastion_settings.battle_rating_speed / 100), L5_119643
  local L8_119646, L9_119647 = L8_119646(L6_119644 - math.floor((A1_119639 - L1_119613.bastion_settings.battle_max_rating_time) * L1_119613.bastion_settings.battle_rating_speed / 100), L5_119643), L6_119644 - math.floor((A1_119639 - L1_119613.bastion_settings.battle_max_rating_time) * L1_119613.bastion_settings.battle_rating_speed / 100)
  L7_119645 = L8_119646
  return L7_119645
end

function L4_119616.is_loosed(A0_119648)
  local L1_119649
  L1_119649 = A0_119648.loose_battle
  L1_119649 = L1_119649 == 1
  return L1_119649
end

function L4_119616.set_loosed(A0_119650)
  local L1_119651
  A0_119650.loose_battle = 1
end

return L4_119616
