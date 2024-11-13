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
	if stage_settings.stage_end_condition == StageSettings.StageEndCondition.TIME_LIMIT:
		stage_timer.start(stage_settings.time_limit)
		stage_timer.connect("timeout", end_stage_by_kills)

func load_stage():
	# TODO Generate Players
	return

func spawn_player(player_id: int):
	# TODO
	return

func end_stage_by_kills():
	var max_kills = 0
	var max_kills_id = 0

	for player in players:
		if player.stage_enemies_killed_nbr > max_kills:
			max_kills = player.stage_enemies_killed_nbr
			max_kills_id = player.playerId
	end_stage(max_kills_id)

func end_stage(winned_id: int):
	for player in players:
		player.game_death_nbr += player.stage_death_nbr
		player.game_enemies_killed_nbr += player.stage_enemies_killed_nbr
		player.stage_death_nbr = 0
		player.stage_enemies_killed_nbr = 0
	GameManager.on_stage_end()

# Events
func _on_player_kill(killer_id: int, killed_id: int):
	assert(killer_id < len(players), "killer_id is out of scope")
	assert(killed_id < len(players), "killed_id is out of scope")
	self.players[killer_id].stage_enemies_killed_nbr += 1
	self.players[killed_id].stage_death_nbr += 1
	var death_nbr = self.players[killed_id].stage_death_nbr
	var enemies_killed_nbr = self.players[killed_id].stage_enemies_killed_nbr

	match self.stage_settings.game_mode:
		StageSettings.GameMode.FREE_FOR_ALL:
			match self.stage_settings.life_mode:
				StageSettings.LifeMode.ONE_LIFE:
					# TODO destoy killed ?
					players_standing_nbr -= 1
				StageSettings.LifeMode.MULTIPLE_LIVES:
					if death_nbr < self.stage_settings.lives_per_player:
						# TODO destroy killed ?
						spawn_player(killed_id)
					else:
						players_standing_nbr -= 1
				StageSettings.LifeMode.INFINITE_LIVES:
					spawn_player(killed_id)
			match self.stage_settings.stage_end_condition:
				StageSettings.StageEndCondition.LAST_STANDING:
					if players_standing_nbr <= 1:
						for player in self.players:
							if player.stage_death_nbr < stage_settings.lives_per_player:
								end_stage(player.playerId)
				StageSettings.StageEndCondition.KILL_LIMIT:
					if enemies_killed_nbr >= stage_settings.kill_limit:
						end_stage(killer_id)
		StageSettings.GameMode.TEAMS:
			# TODO
			return
	return
