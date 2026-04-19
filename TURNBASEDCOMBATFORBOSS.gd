extends Node

func _ready() -> void:
	return
	#reset boss()
	#

func PLayerturn():
	pass
	#go to the player UI here
	#the UI will call player actions 
func PLayerActions():
	#if player chosses to attack:
		#AttackPressed()
	#if player choses to heal:
		#playerheal()
		#continue for the rest of the plaher actions
	if Global.BossHP >0:
		BossTurn()
	elif Global.BossHP < 1:
		pass
		#end game

func AttackPressed():
	Global.BossHP = Global.BossHP-Global.PlayerATTACK
	
var bossActions = 0 #0 is attack, 1 is heal
func BossTurn():
	bossActions = randi_range(0,3)
	if bossActions == 1:
		Bossheal()
		print("Boss is healing!")
	else:
		Global.hp -=  Global.BossATTACK
		print(Global.hp)
	if Global.hp < 1:
		pass
		#put a more definitive lose screen to the game later
	if Global.hp >0:
		PLayerturn()
	elif Global.hp <0:
		pass 
		#player death
func Bossheal():
	Global.BossHP += 5
	print(Global.BossHP)
