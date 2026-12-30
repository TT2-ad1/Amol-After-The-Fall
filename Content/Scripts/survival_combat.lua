-- AMOL: AFTER THE FALL - compact survival/combat rules.
-- Engine adapter handles input, animation, hit detection, UI and audio.

local SurvivalCombat = {}
SurvivalCombat.__index = SurvivalCombat

function SurvivalCombat.new()
    return setmetatable({
        health = 100,
        max_health = 100,
        stamina = 100,
        max_stamina = 100,
        stamina_regen = 17,
        sprint_drain = 22,
        melee_cost = 18,
        melee_cooldown = 0,
        invulnerability = 0,
        dead = false,
    }, SurvivalCombat)
end

function SurvivalCombat:update(dt, sprinting)
    self.melee_cooldown = math.max(0, self.melee_cooldown - dt)
    self.invulnerability = math.max(0, self.invulnerability - dt)
    if sprinting and not self.dead then
        self.stamina = math.max(0, self.stamina - self.sprint_drain * dt)
    else
        self.stamina = math.min(self.max_stamina, self.stamina + self.stamina_regen * dt)
    end
end

function SurvivalCombat:can_sprint()
    return not self.dead and self.stamina >= 5
end

function SurvivalCombat:try_melee()
    if self.dead or self.melee_cooldown > 0 or self.stamina < self.melee_cost then
        return false, nil
    end
    self.stamina = self.stamina - self.melee_cost
    self.melee_cooldown = 0.62
    return true, { damage = 34, reach = 1.9, arc_degrees = 95 }
end

function SurvivalCombat:take_damage(amount)
    if self.dead or self.invulnerability > 0 then return false end
    self.health = math.max(0, self.health - math.max(0, amount or 0))
    self.invulnerability = 0.55
    if self.health <= 0 then self.dead = true end
    return true
end

function SurvivalCombat:heal(amount)
    if self.dead then return end
    self.health = math.min(self.max_health, self.health + math.max(0, amount or 0))
end

return SurvivalCombat
