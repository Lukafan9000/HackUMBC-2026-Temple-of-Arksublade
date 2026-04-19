extends Node

@onready var BossBar = $RIGHTROOM/TextureRect/Enemycontainer/Sprite2D2/ProgressBar/Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.BossHP = 50
func on_Attack_pressed():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	#print("I work")
	if Global.PLayerturn == true:
		#print("helloworld")
		Global.BossHP -= Global.playerAttack
		print(Global.playerAttack)
		if Global.BossHP < 0:
			Global.BossHP = 0
			get_tree().change_scene_to_file("res://finalboss.tscn")
		Global.player_turn = 0
		print(Global.enemy_hp)
		$"../../../../RIGHTROOM/TextureRect/Enemycontainer/Sprite2D2/ProgressBar/Label".text = str(Global.BossHP)
		Global.PLayerturn == false
		BossTurn()

var bossActions = 0
func BossTurn():
	bossActions = randi_range(0,3)
	if bossActions == 1:
		Bossheal()
		#print("Boss is healing!")
	else:
		if Global.BossHP > 0:
			Global.hp -=  Global.BossATTACK
		if Global.hp < 0:
			Global.hp = 0 
			$"../../../../Button".show()
			$".".disabled = true
			$"../Defend".disabled = true
		#print(Global.hp)
	if Global.hp < 1:
		pass
func Bossheal():
	Global.BossHP += randi_range(3,5)
	print(Global.playerAttack)

	
