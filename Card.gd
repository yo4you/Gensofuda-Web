class_name Card

extends Sprite2D
@export var Backside : Texture2D

func Flip():
	var tex = texture
	texture = Backside
	Backside = tex
