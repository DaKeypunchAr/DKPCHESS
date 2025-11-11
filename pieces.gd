extends Sprite2D

signal try_move(move: Global.Move);
var location: Vector2i;

func _ready() -> void:
	const SPRITE_SIZE = 16.0;
	var s := Global.BLOCK_SIZE / SPRITE_SIZE;
	self.scale = Vector2(s, s);

func setup_piece(pos: Vector2i, type: Global.Piece, white: bool) -> void:
	setup_position(pos);
	setup_type(type);
	setup_color(white);

func setup_position(pos: Vector2i) -> void:
	location = pos;
	self.position = Vector2((pos.x + 0.5) * Global.BLOCK_SIZE,
						(8 - (pos.y + 0.5)) * Global.BLOCK_SIZE)

func setup_color(white: bool) -> void:
	self.modulate = Color.BROWN if not white else Color.CADET_BLUE;

func setup_type(type: Global.Piece) -> void:
	var animation: String;
	if type == Global.Piece.EMPTY:
		animation = "empty"
	elif type == Global.Piece.PAWN:
		animation = "pawn";
	elif type == Global.Piece.ROOK:
		animation = "rook";
	elif type == Global.Piece.KNIGHT:
		animation = "knight";
	elif type == Global.Piece.BISHOP:
		animation = "bishop";
	elif type == Global.Piece.QUEEN:
		animation = "queen";
	elif type == Global.Piece.KING:
		animation = "king";
	else:
		push_warning("Unknown piece type!");
	
	%Sprite.animation = animation;

var track_mouse: bool = false;
var mouse_in: bool = false;

func _on_mouse_entered() -> void:
	mouse_in = true;

func _on_mouse_exited() -> void:
	mouse_in = false;

func _physics_process(_delta: float) -> void:
	if mouse_in and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and not Global.already_tracking:
		track_mouse = true;
		Global.already_tracking = true;
	if track_mouse:
		self.position = get_global_mouse_position()
		if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			track_mouse = false
			Global.already_tracking = false;
			var end_pos := Vector2i(int(self.position.x / Global.BLOCK_SIZE), 7 - int(self.position.y / Global.BLOCK_SIZE));
			if end_pos != location:
				try_move.emit(Global.Move.new(location.y * 8 + location.x, end_pos.y * 8 + end_pos.x));
			else:
				setup_position(location);
