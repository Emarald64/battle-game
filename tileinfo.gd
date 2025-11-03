class_name TileInfo

var land:bool
var road:bool

@warning_ignore("shadowed_variable")
func _init(land:bool,road:bool):
	self.land=land
	self.road=road
