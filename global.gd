extends Node

@onready var WINDOW_SIZE: int = int(get_viewport().get_visible_rect().size.x);
@onready var BLOCK_SIZE: int = int(get_viewport().get_visible_rect().size.x / 8);

enum Piece {
	PAWN,
	ROOK,
	KNIGHT,
	BISHOP,
	KING,
	QUEEN,
	EMPTY
}

var already_tracking: bool = false;

class Move:
	func _init(from_square: int, to_square: int) -> void:
		if from_square == to_square:
			push_error("Invalid move!");
		self.from_square = from_square;
		self.to_square = to_square;
	
	var from_square: int;
	var to_square: int;
