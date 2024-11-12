extends Node

# Stage configuration
var stage_settings : StageSettings

# Stage state
var players : Array[Player]
var players_standing_nbr : int

@onready
var stage_timer := $StageTimer

func _ready():
	self.stage_settings = GameManager.game_settings.stage_settings
	self.players = GameManager.players
	self.players_standing_nbr = len(self.players)
	load_stage()

func load_stage():
	# Generate Players
	return

func spawn_player(player_id: int):
	return

func end_stage(winned_id: int):
	return

# Events
func on_player_kill(killer_id: int, killed_id: int):
	self.players[killer_id].enemies_killed_nbr += 1
	self.players[killed_id].death_nbr += 1
	var death_nbr = self.players[killed_id].death_nbr

	match stage_settings.game_mode:
		stage_settings.GameMode.FREE_FOR_ALL:
			if death_nbr < stage_settings.lives_per_player:
				# destroy killed ?
				spawn_player(killed_id)
				return
			else:
				players_standing_nbr -= 1
				if stage_settings.stage_end_condition == StageSettings.StageEndCondition.LAST_STANDING and players_standing_nbr <= 1 :
					for player in self.players:
						if player.death_nbr < stage_settings.lives_per_player:
							end_stage(player.id)
							return
		stage_settings.GameMode.TEAMS:
			return
	return
