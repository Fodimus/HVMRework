-- Reconstructed local names. External names and the original spelling of phisical are preserved.
local pulse_times = {0.1, 1.73, 3.4}

local function apply_pulse(buff)
    local ultimate = buff.caster.abilities.HeroAnubis_ult
    local center = buff.unit.position
    for target in buff.caster.battle:foreach_alive_unit(ultimate:affected_camp()) do
        local max_range = ultimate.def.script_args[1] or 100
        local distance = Engine.calc_distance_linear(target.position, center)
        if distance >= ultimate.min_range and distance <= max_range then
            local damage_applied = target:take_damage({
                amount = buff.power,
                damage_type = Constants.damage_type.phisical,
                field = "hp",
                source = buff.caster
            })
            if damage_applied then
                target:add_effect({def = Defs.effects.by_name.hit})
            end
        end
    end
end

local function on_effect(original, skill, target, arg)
    local applied, result = original(skill, target, arg)
    if applied then
        if target and target:is_alive() then
            local sphere = {def = Defs.effects.by_name.HeroAnubis_Sp1_MagicSphere}
            target:add_effect(sphere)
        end
    end
    return applied, result
end

local function update_buff(original, buff, dt)
    buff.attack_timer = buff.attack_timer + dt
    if buff.attack_timer >= buff.time then
        buff.attack_count = buff.attack_count + 1
        buff.time = pulse_times[buff.attack_count] or math.huge
        apply_pulse(buff)
    end
    original(buff, dt)
end

local function create_buff(original, skill, target)
    local buff = original(skill, target)
    buff.attack_timer = 0
    buff.attack_count = 1
    buff.time = pulse_times[1]
    local power = skill:power(skill.unit, target)
    buff.power = power
    buff.update = override_method(buff.update, update_buff)
    return buff
end

ability:register_additional_effect(Defs.effects.by_name.hit)
ability:register_additional_effect(Defs.effects.by_name.HeroAnubis_Sp1_MagicSphere)
ability.create_buff = override_method(ability.create_buff, create_buff)
ability.take_effect_on = override_method(ability.take_effect_on, on_effect)
