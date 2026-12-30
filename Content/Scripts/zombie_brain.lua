-- AMOL: AFTER THE FALL - engine-agnostic zombie decision core.
-- Scene adapter supplies positions, line-of-sight and movement/attack callbacks.

local ZombieBrain = {}
ZombieBrain.__index = ZombieBrain

ZombieBrain.State = {
    IDLE = "idle",
    INVESTIGATE = "investigate",
    CHASE = "chase",
    ATTACK = "attack",
    SEARCH = "search",
    RETURN = "return",
    DEAD = "dead",
}

local function distance2(a, b)
    local x = a.x - b.x
    local z = a.z - b.z
    return x * x + z * z
end

function ZombieBrain.new(config)
    config = config or {}
    return setmetatable({
        state = ZombieBrain.State.IDLE,
        position = config.position or { x = 0, y = 0, z = 0 },
        home = config.home or config.position or { x = 0, y = 0, z = 0 },
        last_seen = nil,
        investigate_target = nil,
        health = config.health or 100,
        walk_speed = config.walk_speed or 1.15,
        chase_speed = config.chase_speed or 1.85,
        sight_range = config.sight_range or 17.0,
        hearing_range = config.hearing_range or 24.0,
        attack_range = config.attack_range or 1.55,
        attack_cooldown = 0,
        forget_after = config.forget_after or 7.0,
        memory = 0,
        seed = config.seed or 1,
    }, ZombieBrain)
end

-- Perception is explicit so the Wicked Engine adapter can use its own raycasts/audio events.
function ZombieBrain:perceive(player, can_see_player, noise_events)
    if not player then return end
    local d2 = distance2(self.position, player.position)
    if can_see_player and d2 <= self.sight_range * self.sight_range then
        self.last_seen = { x = player.position.x, y = player.position.y, z = player.position.z }
        self.memory = self.forget_after
        self.state = ZombieBrain.State.CHASE
        return
    end
    if noise_events then
        for _, noise in ipairs(noise_events) do
            if distance2(self.position, noise.position) <= self.hearing_range * self.hearing_range then
                self.investigate_target = { x = noise.position.x, y = noise.position.y, z = noise.position.z }
                if self.state ~= ZombieBrain.State.CHASE and self.state ~= ZombieBrain.State.ATTACK then
                    self.state = ZombieBrain.State.INVESTIGATE
                end
                break
            end
        end
    end
end

-- Returns an intent record. The adapter applies navigation, animation and damage in-engine.
function ZombieBrain:update(dt, player, can_see_player, noise_events)
    if self.state == ZombieBrain.State.DEAD then return { action = "none" } end
    self.attack_cooldown = math.max(0, self.attack_cooldown - dt)
    self:perceive(player, can_see_player, noise_events)

    if self.state == ZombieBrain.State.CHASE or self.state == ZombieBrain.State.ATTACK then
        if player then
            local d2 = distance2(self.position, player.position)
            if d2 <= self.attack_range * self.attack_range then
                self.state = ZombieBrain.State.ATTACK
                if self.attack_cooldown <= 0 then
                    self.attack_cooldown = 1.35
                    return { action = "attack", damage = 12, target = player }
                end
                return { action = "face", target = player.position }
            end
        end
        if self.last_seen then
            self.memory = math.max(0, self.memory - dt)
            if self.memory <= 0 then self.state = ZombieBrain.State.SEARCH end
            return { action = "move_to", target = self.last_seen, speed = self.chase_speed }
        end
    end

    if self.state == ZombieBrain.State.INVESTIGATE and self.investigate_target then
        if distance2(self.position, self.investigate_target) < 1.4 * 1.4 then
            self.state = ZombieBrain.State.SEARCH
            self.memory = 2.5
            return { action = "look_around" }
        end
        return { action = "move_to", target = self.investigate_target, speed = self.walk_speed }
    end

    if self.state == ZombieBrain.State.SEARCH then
        self.memory = math.max(0, self.memory - dt)
        if self.memory <= 0 then
            self.last_seen = nil
            self.investigate_target = nil
            self.state = ZombieBrain.State.RETURN
        end
        return { action = "search" }
    end

    if self.state == ZombieBrain.State.RETURN then
        if distance2(self.position, self.home) < 1.8 * 1.8 then
            self.state = ZombieBrain.State.IDLE
            return { action = "idle" }
        end
        return { action = "move_to", target = self.home, speed = self.walk_speed }
    end

    return { action = "idle" }
end

function ZombieBrain:take_damage(amount)
    if self.state == ZombieBrain.State.DEAD then return false end
    self.health = math.max(0, self.health - math.max(0, amount or 0))
    if self.health <= 0 then
        self.state = ZombieBrain.State.DEAD
        return true
    end
    return false
end

return ZombieBrain
