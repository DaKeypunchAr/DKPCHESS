extends Node

var moves : Array = []
var board: Array = []

class Player:
	var piece_type: Global.Piece;
	var white: bool = true;

var default_board: Array;

func _ready() -> void:
	default_board.push_back(Global.Piece.ROOK);
	default_board.push_back(Global.Piece.KNIGHT);
	default_board.push_back(Global.Piece.BISHOP);
	default_board.push_back(Global.Piece.QUEEN);
	default_board.push_back(Global.Piece.KING);
	default_board.push_back(Global.Piece.BISHOP);
	default_board.push_back(Global.Piece.KNIGHT);
	default_board.push_back(Global.Piece.ROOK);


func update_board(from_square: int, to_square: int):
	board[to_square] = board[from_square]
	board[from_square] = Global.Piece.EMPTY;
