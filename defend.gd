extends Node

@onready var BossBar = $RIGHTROOM/TextureRect/Enemycontainer/Sprite2D2/ProgressBar/Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func on_Attack_pressed():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	print("I work")
	if Global.PLayerturn == true:
		Global.Isguarding = true 
		if Global.hp < 35:
			Global.hp += randi_range(1,5)
			if Global.hp > 35:
				Global.hp = 35
		Global.PLayerturn == false
		BossTurn()

var bossActions = 0
func BossTurn():
	bossActions = randi_range(0,3)
	if bossActions == 1:
		Bossheal()
		print("Boss is healing!")
	else:
		if Global.BossHP > 0 and Global.Isguarding == false:
			Global.hp -=  Global.BossATTACK
		if Global.BossHP > 0 and Global.Isguarding == true:
			Global.hp -=  Global.BossATTACK/2
		if Global.hp < 0:
			Global.hp = 0 
			$"../../../../Button".show()
			$".".disabled = true
			$".".disabled = true
		print(Global.hp)
	if Global.hp < 1:
		pass
func Bossheal():
	Global.BossHP += 5
	print(Global.BossHP)
func _on_defend_pressed():
	if $"../Defend".is_pressed():
		print("hello world")
	
