extends Node2D

@export var PIECE_SCENE : PackedScene;

var instantiated_pieces: Array = [];

func _ready() -> void:
	# setup background
	$Chessbg.scale.x = Global.BLOCK_SIZE;
	$Chessbg.scale.y = Global.BLOCK_SIZE;
	$Chessbg.position = Vector2(Global.WINDOW_SIZE/2.0, Global.WINDOW_SIZE/2.0);

	reload_board();

func try_move(move: Global.Move):
	$Board.update_board(move);
	reload_board();

func reload_board() -> void:
	for piece in instantiated_pieces:
		piece.queue_free();
	
	instantiated_pieces = []
	
	var i := 0;
	for piece in $Board.board:
		var type: Global.Piece = piece.piece_type;
		
		if type != Global.Piece.EMPTY:
			var instance := PIECE_SCENE.instantiate();
			instance.setup_piece(Vector2i(i % 8, int(i / 8.0)), type, piece.white);
			instance.try_move.connect(try_move);
			add_child(instance);
			instantiated_pieces.push_back(instance);
		
		i = i + 1;
