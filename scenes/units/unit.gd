class_name Unit extends Control

@export var movementRange:=3
@export var roadTravelCost:=0.75
@export var woodsTravelCost:=1.5
@export var waterUnit:=false
@export var redUnit:=false

var movementSelectors:Array[Button]

const movementDirections=[Vector2i.UP,Vector2i(1,-1),Vector2i.RIGHT,Vector2i(1,1),Vector2i.DOWN,Vector2i(-1,1),Vector2i.LEFT,Vector2i(-1,-1)]

func getCurrentTile()->TileData:
	return get_node('/root/main/Top tiles').get_cell_tile_data(Vector2i(position/32))

func getPossibleMoves()->Array[Vector2i]:
	var uncheckedSpaces=[[Vector2i(position/32),movementRange]]
	var posibleSpaces:Array[Vector2i]=[]
	while len(uncheckedSpaces)>0:
		var space=uncheckedSpaces.pop_front()
		var tileinfo:=TileInfo.fromTilemapPosition(space[0])
		var newRange=space[1]-getMovementCost(tileinfo)
		if newRange>=0 and not tileinfo.occupied:
			posibleSpaces.append(space[0])
			for direction in movementDirections:
				uncheckedSpaces.append([space[0]+direction,newRange])
	return posibleSpaces

func getMovementCost(tile:TileInfo)->float:
	if tile.woods:
		return woodsTravelCost
	if tile.road:
		return  roadTravelCost
	return 1.0

func showMoves()->void:
	for move in getPossibleMoves():
		var selector=preload("res://scenes/movement_selector.tscn").instantiate()
		selector.position=Vector2(move*32)-position
		selector.pressed.connect(movePressed.bind(move))
		movementSelectors.append(selector)
		add_child(selector)

func movePressed(destination:Vector2i):
	for moveSelector in movementSelectors:
		moveSelector.queue_free()
	position=destination*32
