extends Node2D

const GRID_SIZE: Vector2i = Vector2i(20, 15)
const CELL_SIZE: int = 32
const MOVE_INTERVAL: float = 0.15
const BOARD_COLOR: Color = Color(0.08, 0.08, 0.1)
const SNAKE_COLOR: Color = Color(0.1, 0.8, 0.3)
const SNAKE_HEAD_COLOR: Color = Color(0.2, 1.0, 0.5)
const FOOD_COLOR: Color = Color(0.9, 0.2, 0.2)

var snake: Array[Vector2i] = []
var direction: Vector2i = Vector2i.RIGHT
var next_direction: Vector2i = Vector2i.RIGHT
var food: Vector2i = Vector2i.ZERO
var move_timer: float = 0.0
var is_game_over: bool = false

var rng := RandomNumberGenerator.new()


func _ready() -> void:
	rng.randomize()
	reset_game()


func reset_game() -> void:
	var start := Vector2i(GRID_SIZE.x / 2, GRID_SIZE.y / 2)
	direction = Vector2i.RIGHT
	next_direction = direction
	snake.clear()
	for i in range(3):
		snake.append(start - direction * i)

	move_timer = 0.0
	is_game_over = false
	spawn_food()
	queue_redraw()


func spawn_food() -> void:
	if snake.size() >= GRID_SIZE.x * GRID_SIZE.y:
		is_game_over = true
		return

	var candidate := Vector2i.ZERO
	while true:
		candidate.x = rng.randi_range(0, GRID_SIZE.x - 1)
		candidate.y = rng.randi_range(0, GRID_SIZE.y - 1)
		if not candidate in snake:
			food = candidate
			break


func _process(delta: float) -> void:
	if is_game_over:
		return

	move_timer += delta
	while move_timer >= MOVE_INTERVAL and not is_game_over:
		move_timer -= MOVE_INTERVAL
		move_snake()


func move_snake() -> void:
	direction = next_direction
	var new_head := snake[0] + direction

	if not is_inside_board(new_head) or new_head in snake:
		is_game_over = true
		queue_redraw()
		return

	snake.insert(0, new_head)

	if new_head == food:
		spawn_food()
	else:
		snake.pop_back()

	queue_redraw()


func is_inside_board(cell: Vector2i) -> bool:
	return cell.x >= 0 and cell.x < GRID_SIZE.x and cell.y >= 0 and cell.y < GRID_SIZE.y


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			Key.KEY_W, Key.KEY_UP:
				try_set_direction(Vector2i.UP)
			Key.KEY_S, Key.KEY_DOWN:
				try_set_direction(Vector2i.DOWN)
			Key.KEY_A, Key.KEY_LEFT:
				try_set_direction(Vector2i.LEFT)
			Key.KEY_D, Key.KEY_RIGHT:
				try_set_direction(Vector2i.RIGHT)
			Key.KEY_R:
				reset_game()


func try_set_direction(new_dir: Vector2i) -> void:
	if new_dir == Vector2i.ZERO:
		return
	if new_dir == -direction:
		return
	next_direction = new_dir


func _draw() -> void:
	var board_size := Vector2(GRID_SIZE.x * CELL_SIZE, GRID_SIZE.y * CELL_SIZE)
	draw_rect(Rect2(Vector2.ZERO, board_size), BOARD_COLOR, true)

	var cell_size := Vector2(CELL_SIZE, CELL_SIZE)
	var food_pos := Vector2(food.x, food.y) * CELL_SIZE
	draw_rect(Rect2(food_pos, cell_size), FOOD_COLOR, true)

	for i in range(snake.size()):
		var segment := snake[i]
		var segment_pos := Vector2(segment.x, segment.y) * CELL_SIZE
		var color := SNAKE_HEAD_COLOR if i == 0 else SNAKE_COLOR
		draw_rect(Rect2(segment_pos, cell_size), color, true)
