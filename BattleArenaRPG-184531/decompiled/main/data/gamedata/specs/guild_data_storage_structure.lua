local L0_71928, L1_71929, L2_71930, L3_71931, L4_71932, L5_71933
L0_71928 = Constants
local L1_71929, L16_71944 = require, nil
L2_71930 = {}
L2_71930.type = "struct"
L3_71931 = {}
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {
  L16_71944,
  "activity_points"
}
L16_71944 = "expedition_coins"
L4_71932.fields = L5_71933
L3_71931.resources = L4_71932
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {
  L16_71944,
  "name_disabled"
}
L16_71944 = "rename_count"
L4_71932.fields = L5_71933
L3_71931.stat = L4_71932
L2_71930.fields = L3_71931
L2_71930.class = "model.guild_main"
main = L2_71930
L2_71930 = {}
L2_71930.type = "map"
L2_71930.key_def = "expedition_stage_lines"
L3_71931 = {}
L4_71932 = {L5_71933}
L5_71933 = "level"
L3_71931.fields = L4_71932
L2_71930.struct = L3_71931
L3_71931 = {}
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {
  L16_71944,
  "last_id",
  "last_line",
  "last_level",
  "started_at",
  "finished_at",
  "map_offset",
  "canceled",
  "counter",
  "coins_limit"
}
L16_71944 = "unlocked"
L4_71932.fields = L5_71933
L3_71931.info = L4_71932
L4_71932 = {}
L4_71932.type = "map"
L3_71931.bonus_chest_members = L4_71932
L2_71930.extra_fields = L3_71931
L2_71930.class = "model.guild_expedition"
expedition = L2_71930
L2_71930 = {}
L2_71930.type = "extmap"
L2_71930.key_def = "units"
L3_71931 = {}
L4_71932 = {
  L5_71933,
  L16_71944,
  "stars",
  "type"
}
L5_71933 = "level"
L16_71944 = "rank"
L3_71931.fields = L4_71932
L3_71931.class = "model.guild_expedition_stat_hero"
L2_71930.struct = L3_71931
L3_71931 = {}
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {
  L16_71944,
  "level",
  "damage_taken",
  "attacks"
}
L16_71944 = "power"
L4_71932.fields = L5_71933
L3_71931.info = L4_71932
L2_71930.extra_fields = L3_71931
L2_71930.class = "model.guild_expedition_stat"
expedition_stat = L2_71930
expedition_defender = L2_71930

function L3_71931(A0_71945)
  if A0_71945.def.unit_type == L0_71928.unit_type.pet then
    return L1_71929("model.spaceport_opponent_pet")
  end
  return L1_71929("model.spaceport_opponent_hero")
end

L4_71932 = {}
L4_71932.type = "extmap"
L4_71932.key_def = "units"
L5_71933 = {}
L16_71944 = extend_list
local L7_71935 = {
  L9_71937,
  L10_71938,
  L11_71939,
  L12_71940,
  L13_71941,
  "is_dead",
  "id"
}, "size_mod"
local L9_71937 = "size_mod", "hp_mod", "pd_mod"
local L10_71938 = "hp_mod", "pd_mod", "hp_percent"
local L11_71939 = "pd_mod", "hp_percent", "mp_percent"
local L12_71940 = "hp_percent", "mp_percent", "is_dead"
local L13_71941 = "mp_percent", "is_dead", "id"
local L14_71942 = "is_dead"
L9_71937 = L0_71928.hero_fields
L16_71944 = L16_71944(L7_71935, L9_71937)
L5_71933.fields = L16_71944
L16_71944 = {}
L16_71944.field = "id"
L16_71944.class = L3_71931
L5_71933.class_select = L16_71944
L4_71932.struct = L5_71933
L5_71933 = {}
L16_71944 = {}
L16_71944.type = "map"
L5_71933.stat = L16_71944
L16_71944 = {}
L16_71944.type = "struct"
L7_71935 = {L9_71937, L10_71938}
L9_71937 = "defender"
L10_71938 = "collected_coins"
L16_71944.fields = L7_71935
L5_71933.info = L16_71944
L4_71932.extra_fields = L5_71933
L4_71932.class = "model.guild_expedition_opponent"
expedition_opponent = L4_71932
L4_71932 = {}
L4_71932.type = "map"
L5_71933 = {}
L16_71944 = {
  L7_71935,
  L9_71937,
  L10_71938,
  L11_71939
}
L7_71935 = "cells"
L9_71937 = "state"
L10_71938 = "locked_to"
L11_71939 = "locked_by"
L5_71933.fields = L16_71944
L4_71932.struct = L5_71933
L4_71932.class = "model.map.expedition_map"
expedition_map = L4_71932
L4_71932 = {}
L4_71932.type = "extmap"
L5_71933 = {}
L16_71944 = {}
L16_71944.type = "map"
L5_71933.stat = L16_71944
L16_71944 = {}
L16_71944.type = "struct"
L7_71935 = {
  L9_71937,
  L10_71938,
  L11_71939,
  L12_71940,
  L13_71941
}
L9_71937 = "item_id"
L10_71938 = "count"
L11_71939 = "requested_at"
L12_71940 = "taken"
L13_71941 = "expire_at"
L16_71944.fields = L7_71935
L5_71933.info = L16_71944
L4_71932.extra_fields = L5_71933
L4_71932.class = "model.red_envelope"
red_envelope = L4_71932
L4_71932 = {}
L4_71932.type = "extmap"
L5_71933 = {}
L16_71944 = {}
L16_71944.type = "map"
L5_71933.stat = L16_71944
L4_71932.extra_fields = L5_71933
L4_71932.class = "model.guild.battle_pass.guild_battle_pass"
battle_pass = L4_71932
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {}
L16_71944 = {}
L16_71944.type = "struct"
L7_71935 = {
  L9_71937,
  L10_71938,
  L11_71939,
  L12_71940,
  L13_71941,
  L14_71942,
  "withdraw",
  "last_withdraw",
  "wait_oponent"
}
L9_71937 = "clanwar_season"
L10_71938 = "try_clanwar_approve_season"
L11_71939 = "clanwar_approve_season"
L12_71940 = "opponents"
L13_71941 = "phase"
L14_71942 = "phase_is_hight"
L16_71944.fields = L7_71935
L5_71933.info = L16_71944
L4_71932.fields = L5_71933
L4_71932.class = "model.guild.clanwar.clanwar"
clanwar = L4_71932
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {}
L16_71944 = {}
L16_71944.type = "set"
L5_71933.members = L16_71944
L16_71944 = {}
L16_71944.type = "set"
L5_71933.squads = L16_71944
L16_71944 = {}
L16_71944.type = "set"
L5_71933.squads_dimention = L16_71944
L16_71944 = {}
L16_71944.type = "set"
L5_71933.leaders = L16_71944
L4_71932.fields = L5_71933
L4_71932.class = "model.guild.clanwar.division_member"
clanwar_divisions = L4_71932
L4_71932 = {}
L4_71932.type = "extmap"
L4_71932.key_def = "clanwar_map_configs"
L5_71933 = {}
L16_71944 = {
  L7_71935,
  L9_71937,
  L10_71938,
  L11_71939,
  L12_71940,
  L13_71941
}
L7_71935 = "defenders"
L9_71937 = "state"
L10_71938 = "points"
L11_71939 = "killed"
L12_71940 = "locked_to"
L13_71941 = "locked_by"
L5_71933.fields = L16_71944
L5_71933.class = "model.guild.clanwar.map_zone"
L4_71932.struct = L5_71933
L4_71932.class = "model.guild.clanwar.map"
clanwar_map_divisions = L4_71932
L4_71932 = {}
L4_71932.type = "extmap"
L4_71932.key_def = "clanwar_map_configs"
L5_71933 = {}
L16_71944 = {
  L7_71935,
  L9_71937,
  L10_71938,
  L11_71939,
  L12_71940,
  L13_71941
}
L7_71935 = "defenders"
L9_71937 = "state"
L10_71938 = "points"
L11_71939 = "killed"
L12_71940 = "locked_to"
L13_71941 = "locked_by"
L5_71933.fields = L16_71944
L5_71933.class = "model.guild.clanwar.map_zone"
L4_71932.struct = L5_71933
L4_71932.class = "model.guild.clanwar.enemy_map"
clanwar_enemy_map_divisions = L4_71932
L4_71932 = {}
L4_71932.type = "map"
L5_71933 = {}
L16_71944 = {
  L7_71935,
  L9_71937,
  L10_71938,
  L11_71939,
  L12_71940,
  L13_71941,
  L14_71942,
  "team_id"
}
L7_71935 = "zone_id"
L9_71937 = "division_id"
L10_71938 = "result"
L11_71939 = "points"
L12_71940 = "at"
L13_71941 = "attacker_uid"
L14_71942 = "defender_uid"
L5_71933.fields = L16_71944
L4_71932.struct = L5_71933
L4_71932.class = "model.guild.clanwar.history"
clanwar_history = L4_71932
L4_71932 = {}
L4_71932.type = "struct"
L5_71933 = {}
L16_71944 = {}
L16_71944.type = "set"
L5_71933.heroes = L16_71944
L16_71944 = {}
L16_71944.type = "set"
L5_71933.titans = L16_71944
L4_71932.fields = L5_71933
L4_71932.class = "model.guild.clanwar.defenders"
clanwar_defenders = L4_71932
