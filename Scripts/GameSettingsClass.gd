# This class holds the customizable game rule settings
extends Object
class_name GameSettings

# Enumerations for different game options

# Game end conditions
enum GameEndCondition { 
	SCORE_BASED,      # Game ends when a set score is reached
	FIXED_STAGES,     # Game ends after a predetermined number of stages
	USER_INPUT        # Game ends when manually triggered (e.g., by the user)
}

# Default game settings

# Stage number limit for ending the game (used if game_end_condition is FIXED_STAGES)
var stages_limit: int = -1

# Game end condition (e.g., based on score or fixed number of stages)
var game_end_condition: GameEndCondition = GameEndCondition.SCORE_BASED

# Score limit for ending the game (used if game_end_condition is SCORE_BASED)
var score_limit: int = 100

# Store settings about the how should be generated each stage
var stage_settings: StageSettings
