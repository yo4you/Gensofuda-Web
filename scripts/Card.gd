class_name Card

extends Sprite2D
@export var Backside : Texture2D

var FaceUp = true
var Rotation = 0
var Option = false

func Flip():
	FaceUp = not FaceUp
	var tex = texture
	texture = Backside
	Backside = tex

func Rotate():
	rotate(deg_to_rad(90))
