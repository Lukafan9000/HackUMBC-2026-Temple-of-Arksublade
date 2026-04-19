extends Node


var hp = 35

var max_hp = 35

var act = 1 #current act
var energy = 1;
var player_turn = true
var enemy_turn = 1

var str_stat = 0 
var dex_stat = 0
var con_stat = 0

var enemy_hp = 8
var playerAttack = 8+str_stat
var enemyAttack
 
var BossHP = 50
var BossATTACK = randi_range(-2,10)+1

var PLayerturn = true
var Isguarding = false
