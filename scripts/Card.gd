class_name Card

extends CanvasItem
@export var Backside : Texture2D

var ID = 0

var FaceUp = true
var Rotation = 0
var Option = false

func Flip():
	FaceUp = not FaceUp
	var tex =  get("texture")
	set("texture", Backside)
	Backside = tex

func Rotate():
	call("rotate", deg_to_rad(90))
