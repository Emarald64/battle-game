class_name TileInfo

var land:bool
var road:bool
var woods:bool
var occupied:bool

@warning_ignore("shadowed_variable")
func _init(land:bool,road:bool,woods:bool,occupied:bool):
	self.land=land
	self.road=road
	self.woods=woods
	self.occupied=occupied

static func fromTilemapPosition(position:Vector2i)->TileInfo:
	var topTileIsNotNull=Global.main.get_node("Top Tiles").get_cell_tile_data(position)!=null
	return TileInfo.new(
			Global.main.get_node("Land Tiles").get_cell_tile_data(position).terrain==0,
			topTileIsNotNull and Global.main.get_node("Top Tiles").get_cell_tile_data(position).terrain==0,
			topTileIsNotNull and Global.main.get_node("Top Tiles").get_cell_tile_data(position).get_custom_data("Woods"),
			Global.main.redUnits.any(func (x:Unit):return Vector2i(x.position)==position) or Global.main.blueUnits.any(func (x:Unit):return Vector2i(x.position)==position))
