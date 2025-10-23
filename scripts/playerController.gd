extends CharacterBody2D

@export var vel = 50
var moveDir = Vector2.ZERO

@onready var animTree = $AnimationTree

func _ready():
	animTree.active = true

func validateInput():
	moveDir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = moveDir * vel
	
func animatePlayer():
	animTree["parameters/Walk/blend_position"] = moveDir

func _physics_process(_delta):
	validateInput()
	animatePlayer()
	move_and_slide()	
