extends Node
class_name EventBusCore

enum Faction {
	HUMAN,
	HYDRON,
	XYLON,
	NEUTRAL,
}

enum QuestState {
	LOCKED,
	ACTIVE,
	COMPLETED,
	FAILED,
}

# Combat & Health
signal damage_applied(target: Node, amount: float, source: Node, faction: Faction)
signal enemy_died(enemy: Node, enemy_id: StringName, faction: Faction)
signal player_died()

# Level & Interaction
signal zone_entered(zone_id: StringName, body: Node)
signal interacted(target: Node, interact_id: StringName)
signal gameplay_input_lock_changed(locked: bool)

# Mission / Quest Flow
signal quest_started(quest_id: StringName)
signal quest_objective_updated(quest_id: StringName, objective_id: StringName, current: int, target: int)
signal quest_completed(quest_id: StringName)

# Dialogue Flow
signal dialogue_started(dialogue_id: StringName, speaker_id: StringName)
signal dialogue_ended(dialogue_id: StringName)
signal dialogue_action_triggered(action_id: StringName, payload: Dictionary)
