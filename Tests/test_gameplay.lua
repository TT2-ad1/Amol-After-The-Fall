-- Minimal regression tests for the engine-agnostic gameplay modules.
package.path = "./Content/Scripts/?.lua;" .. package.path

local ZombieBrain = require("zombie_brain")
local SurvivalCombat = require("survival_combat")

local function check(condition, message)
    if not condition then error("FAIL: " .. message, 2) end
end

-- Player noise should cause a nearby idle infected to investigate.
local zombie = ZombieBrain.new({
    position = { x = 0, y = 0, z = 0 },
    home = { x = 0, y = 0, z = 0 },
    hearing_range = 20,
})
local intent = zombie:update(0.1, nil, false, {
    { position = { x = 5, y = 0, z = 0 }, loudness = 1 },
})
check(zombie.state == ZombieBrain.State.INVESTIGATE, "noise changes idle zombie to investigate")
check(intent.action == "move_to", "investigating zombie moves toward the noise")

-- Visible player should trigger chase, then an attack inside melee range.
local chaser = ZombieBrain.new({ position = { x = 0, y = 0, z = 0 } })
local player = { position = { x = 3, y = 0, z = 0 } }
intent = chaser:update(0.1, player, true, {})
check(chaser.state == ZombieBrain.State.CHASE, "visible player triggers chase")
check(intent.action == "move_to", "chasing zombie moves toward player")
chaser.position = { x = 2, y = 0, z = 0 }
intent = chaser:update(0.1, player, true, {})
check(intent.action == "attack", "zombie attacks within reach")
check(intent.damage == 12, "zombie attack damage is stable")

-- Damage should transition an infected to dead exactly once.
local dying = ZombieBrain.new({ health = 20 })
check(dying:take_damage(25) == true, "lethal damage reports death")
check(dying.state == ZombieBrain.State.DEAD, "lethal damage sets dead state")
check(dying:take_damage(10) == false, "dead zombie cannot die twice")

-- Sprint drains stamina; melee consumes stamina and respects cooldown.
local combat = SurvivalCombat.new()
combat:update(1.0, true)
check(combat.stamina < 100, "sprinting drains stamina")
local ok, attack = combat:try_melee()
check(ok == true, "melee can start with sufficient stamina")
check(attack.damage == 34, "melee damage is stable")
local second = combat:try_melee()
check(second == false, "melee cooldown prevents immediate repeat")

-- Player damage, invulnerability window, and healing.
check(combat:take_damage(30) == true, "player accepts damage")
check(combat.health == 70, "player health is reduced")
check(combat:take_damage(30) == false, "invulnerability blocks immediate follow-up damage")
combat:heal(20)
check(combat.health == 90, "healing restores health")

print("All AMOL gameplay logic tests passed.")
