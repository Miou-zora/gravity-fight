extends Control


func set_stats_with_player(player: Player):
	$Panel/VBoxContainer/PlayerStats.text = "Player %o Stats" % player.player_id
	$Panel/VBoxContainer/PlayerScore.text = "Stages Win: %o" % player.game_stage_wins_nbr
	$Panel/VBoxContainer/PlayerKills.text = "Kills: %o" % player.game_enemies_killed_nbr
	$Panel/VBoxContainer/PlayerDeaths.text = "Deaths: %o" % player.game_death_nbr
