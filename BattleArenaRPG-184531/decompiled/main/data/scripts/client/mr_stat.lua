local L0_92794, L2_92796, L3_92797 = require, "loader.version", nil
L0_92794 = L0_92794(L2_92796)
L2_92796 = {}
L3_92797 = 846

function L2_92796.login_user(A0_92798, A1_92799, A2_92800)
  if Application[3].LoginMyStatUser then
    local L3_92801, L4_92802 = application.app.LoginMyStatUser, application.app, A1_92799
    local L5_92803 = A1_92799, A2_92800
    L3_92801(L4_92802, L5_92803, A2_92800)
    local L6_92804 = A2_92800
  end
end

function L2_92796.add_metric(A0_92805, A1_92806, A2_92807, A3_92808, A4_92809)
  if A3_92808 == 0 then
    A3_92808 = require("client.context").instance.model.user.team.level
  end
  application.app:AddMetricMyStat(A1_92806, A2_92807, A3_92808, A4_92809)
  local L5_92810 = log.debug, "MRGS AddMetric"
  local L6_92811 = "MRGS AddMetric", "metric"
  local L7_92812 = "metric", A1_92806
  local L8_92813 = A1_92806, "val"
  local L9_92814 = "val", A2_92807
  local L10_92815 = A2_92807, "lvl"
  local L11_92816 = "lvl", A3_92808
  local L12_92817 = A3_92808, "object"
  local L13_92818 = "object", A4_92809
  L5_92810(L6_92811, L7_92812, L8_92813, L9_92814, L10_92815, L11_92816, L12_92817, L13_92818, A4_92809)
  local L14_92819 = A4_92809
end

function L2_92796.stat_tutorial_start(A0_92820)
  local L3_92821 = A0_92820.add_metric, A0_92820, L2_92796, 1
  local L4_92822 = A0_92820, L2_92796, 1, 0
  local L5_92823 = L2_92796, 1, 0, 10
  L3_92821(L4_92822, L5_92823, 1, 0, 10)
  local L6_92824 = 1
end

function L2_92796.stat_hard_tutorial_done(A0_92825)
  local L3_92826 = A0_92825.add_metric, A0_92825, L2_92796, 1
  local L4_92827 = A0_92825, L2_92796, 1, 0
  local L5_92828 = L2_92796, 1, 0, 20
  L3_92826(L4_92827, L5_92828, 1, 0, 20)
  local L6_92829 = 1
end

function L2_92796.stat_whole_tutorial_done(A0_92830)
  local L3_92831 = A0_92830.add_metric, A0_92830, L2_92796, 1
  local L4_92832 = A0_92830, L2_92796, 1, 0
  local L5_92833 = L2_92796, 1, 0, 30
  L3_92831(L4_92832, L5_92833, 1, 0, 30)
  local L6_92834 = 1
end

function L2_92796.stat_guild_achieved(A0_92835)
  local L3_92836 = A0_92835.add_metric, A0_92835, L2_92796, 1
  local L4_92837 = A0_92835, L2_92796, 1, 0
  local L5_92838 = L2_92796, 1, 0, 40
  L3_92836(L4_92837, L5_92838, 1, 0, 40)
  local L6_92839 = 1
end

function L2_92796.stat_arena_started(A0_92840)
  local L3_92841 = A0_92840.add_metric, A0_92840, L2_92796, 1
  local L4_92842 = A0_92840, L2_92796, 1, 0
  local L5_92843 = L2_92796, 1, 0, 50
  L3_92841(L4_92842, L5_92843, 1, 0, 50)
  local L6_92844 = 1
end

function L2_92796.stat_isometric_tutorial_start(A0_92845)
  local L3_92846 = A0_92845.add_metric, A0_92845, L2_92796, 1
  local L4_92847 = A0_92845, L2_92796, 1, 0
  local L5_92848 = L2_92796, 1, 0, 1
  L3_92846(L4_92847, L5_92848, 1, 0, 1)
  local L6_92849 = 1
end

return L2_92796
