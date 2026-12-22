class_name Card

extends CanvasItem
@export var Backside : Texture2D
@export var Option = false
@export var ID = 0

var FaceUp = true
var Rotation = 0

func Flip():
	FaceUp = not FaceUp
	var tex =  get("texture")
	set("texture", Backside)
	Backside = tex

func Rotate():
	call("rotate", deg_to_rad(90))
