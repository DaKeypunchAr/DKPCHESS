extends Node

class Piece:
	func _init(type: Global.Piece, white_color: bool) -> void:
		self.piece_type = type;
		self.white = white_color;

	var piece_type: Global.Piece;
	var white: bool = true;

var default_board: Array;

var board: Array;
var moves: Array;

var legal_moves: Array;

func generate_default_board() -> void:
	default_board.push_back(Piece.new(Global.Piece.ROOK, true));
	default_board.push_back(Piece.new(Global.Piece.KNIGHT, true));
	default_board.push_back(Piece.new(Global.Piece.BISHOP, true));
	default_board.push_back(Piece.new(Global.Piece.QUEEN, true));
	default_board.push_back(Piece.new(Global.Piece.KING, true));
	default_board.push_back(Piece.new(Global.Piece.BISHOP, true));
	default_board.push_back(Piece.new(Global.Piece.KNIGHT, true));
	default_board.push_back(Piece.new(Global.Piece.ROOK, true));
	
	for i in range(0, 8):
		default_board.push_back(Piece.new(Global.Piece.PAWN, true));
	
	for i in range(0, 32):
		default_board.push_back(Piece.new(Global.Piece.EMPTY, true));
	
	for i in range(0, 8):
		default_board.push_back(Piece.new(Global.Piece.PAWN, false));
	
	default_board.push_back(Piece.new(Global.Piece.ROOK, false));
	default_board.push_back(Piece.new(Global.Piece.KNIGHT, false));
	default_board.push_back(Piece.new(Global.Piece.BISHOP, false));
	default_board.push_back(Piece.new(Global.Piece.QUEEN, false));
	default_board.push_back(Piece.new(Global.Piece.KING, false));
	default_board.push_back(Piece.new(Global.Piece.BISHOP, false));
	default_board.push_back(Piece.new(Global.Piece.KNIGHT, false));
	default_board.push_back(Piece.new(Global.Piece.ROOK, false));

func _ready() -> void:
	generate_default_board();
	board = default_board;

func update_board(move: Global.Move) -> void:
	if not move in legal_moves:
		return;
	board[move.to_square] = board[move.from_square]
	board[move.from_square] = Piece.new(Global.Piece.EMPTY, true);
	moves.push_back(move);
	calc_legal_moves();

func calc_legal_moves() -> void:
	pass
