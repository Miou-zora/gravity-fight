# This class holds the customizable game rule settings
extends Object
class_name GameSettings

# Enumerations for different game options

# Game mode options
enum GameMode { 
	FREE_FOR_ALL, # Each player is on their own
	TEAMS         # Players are divided into teams
}

# Life configuration options
enum LifeMode { 
	ONE_LIFE,        # Each player has only one life
	MULTIPLE_LIVES,  # Each player or team has a set number of lives
	INFINITE_LIVES   # Players have unlimited lives
}

# Stage end conditions
enum StageEndCondition { 
	LAST_STANDING,   # Stage ends when only one player/team remains
	KILL_LIMIT,      # Stage ends when a certain number of kills is reached
	TIME_LIMIT,      # Stage ends when the time limit is reached
	USER_INPUT       # Stage ends when triggered manually (e.g., by the user)
}

# Game end conditions
enum GameEndCondition { 
	SCORE_BASED,      # Game ends when a set score is reached
	FIXED_STAGES,     # Game ends after a predetermined number of stages
	USER_INPUT        # Game ends when manually triggered (e.g., by the user)
}

# Default game settings

# Game mode (Free-for-all or Teams)
var game_mode: GameMode = GameMode.FREE_FOR_ALL

# Life mode (One life, X lives per player, X lives per team, or infinite lives)
var life_mode: LifeMode = LifeMode.INFINITE_LIVES

# Number of lives per player (used if life_mode is MULTIPLE_LIVES)
var lives_per_player: int = 1

# Number of lives per team (used if life_mode is MULTIPLE_LIVES and in team mode)
var lives_per_team: int = 5

# Time limit for each stage (in seconds; -1 means infinite time)
var time_limit: float = -1.0

# Maximum number of stages in the game (-1 means infinite stages)
var max_stages: int = -1

# Stage end condition (e.g., last standing, kill limit)
var stage_end_condition: StageEndCondition = StageEndCondition.LAST_STANDING

# Game end condition (e.g., based on score or fixed number of stages)
var game_end_condition: GameEndCondition = GameEndCondition.SCORE_BASED

# Kill limit for ending a stage (used if stage_end_condition is KILL_LIMIT)
var kill_limit: int = 10

# Score limit for ending the game (used if game_end_condition is SCORE_BASED)
var score_limit: int = 100

# Setters for changing game settings

# Set the game mode (Free-for-all or Teams)
func set_game_mode(mode: GameMode):
	game_mode = mode

# Set the life mode and associated lives per player or team
func set_life_mode(mode: LifeMode, lives: int = 1, team_lives: int = 5):
	life_mode = mode
	lives_per_player = lives
	lives_per_team = team_lives

# Set the time limit for each stage (-1 for infinite time)
func set_time_limit(seconds: float):
	time_limit = seconds

# Set the stage end condition and associated kill limit (if applicable)
func set_stage_end_condition(condition: StageEndCondition, kills: int = 10):
	stage_end_condition = condition
	kill_limit = kills

# Set the game end condition and associated score limit (if applicable)
func set_game_end_condition(condition: GameEndCondition, score: int = 100):
	game_end_condition = condition
	score_limit = score
