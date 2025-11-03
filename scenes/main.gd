extends Node2D

@export var blueUnits:Array[Unit]=[]
var redUnits:Array[Unit]=[]

func _ready() -> void:
	Global.main=self
	$Unit.showMoves()
