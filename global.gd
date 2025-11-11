extends Node

@onready var WINDOW_SIZE: int = get_viewport().get_visible_rect().size.x;
@onready var BLOCK_SIZE: int = WINDOW_SIZE / 8;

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
