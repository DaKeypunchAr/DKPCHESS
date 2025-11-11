extends Node2D

@export var PIECE_SCENE : PackedScene;

func _ready() -> void:
	# setup background
	$Chessbg.scale.x = Global.BLOCK_SIZE;
	$Chessbg.scale.y = Global.BLOCK_SIZE;
	$Chessbg.position = Vector2(Global.WINDOW_SIZE/2, Global.WINDOW_SIZE/2);
	
	# setup pieces
	for x in range(0, 8):
		var black_pawn = PIECE_SCENE.instantiate();
		var white_pawn = PIECE_SCENE.instantiate();
		
		black_pawn.setup_piece(Vector2i(x, 6), Global.Piece.PAWN, false);
		white_pawn.setup_piece(Vector2i(x, 1), Global.Piece.PAWN, true);
		
		add_child(black_pawn);
		add_child(white_pawn);
	
	var home_row = [
		Global.Piece.ROOK,
		Global.Piece.KNIGHT,
		Global.Piece.BISHOP,
		Global.Piece.QUEEN,
		Global.Piece.KING,
		Global.Piece.BISHOP,
		Global.Piece.KNIGHT,
		Global.Piece.ROOK
	];
	
	for x in range(0, 8):
		var black_piece = PIECE_SCENE.instantiate();
		var white_piece = PIECE_SCENE.instantiate();
		
		black_piece.setup_piece(Vector2i(x, 7), home_row[x], false);
		white_piece.setup_piece(Vector2i(x, 0), home_row[x], true);
		
		add_child(black_piece);
		add_child(white_piece);
