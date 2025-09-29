import 'dart:io';
import 'dart:math';

void main() {
  bool playAgain = true;
  while (playAgain) {
    print('Выберите режим игры:');
    print('1. Друг против друга');
    print('2. Против робота');
    int mode = int.parse(stdin.readLineSync()!);

    if (mode != 1 && mode != 2) {
      print('Неверный выбор. Запускаем режим "Против робота".');
      mode = 2;
    }

    print('Введите размер поля (N x N, например, 3):');
    int size = int.parse(stdin.readLineSync()!);
    if (size < 3) size = 3;

    List<List<String>> board = List.generate(size, (i) => List.filled(size, ' '));

    Random random = Random();
    String currentPlayer = random.nextBool() ? 'X' : 'O';
    bool isHumanVsBot = (mode == 2);

    if (isHumanVsBot) {
      currentPlayer = 'X';
    }

    print('Первым ходит: $currentPlayer');

    while (true) {
      printBoard(board);

      if (isHumanVsBot && currentPlayer == 'O') {
        makeBotMove(board);
        currentPlayer = 'X';
      } else {
        print('Ход игрока $currentPlayer. Введите строку и столбец (через пробел):');
        List<String> input = stdin.readLineSync()!.split(' ');
        int row = int.parse(input[0]) - 1;
        int col = int.parse(input[1]) - 1;

        if (row < 0 || row >= size || col < 0 || col >= size || board[row][col] != ' ') {
          print('Некорректный ход! Попробуйте снова.');
          continue;
        }

        board[row][col] = currentPlayer;
        currentPlayer = (currentPlayer == 'X') ? 'O' : 'X';
      }

      if (checkWin(board, 'X')) {
        printBoard(board);
        print('Победил X!');
        break;
      }
      if (checkWin(board, 'O')) {
        printBoard(board);
        print('Победил O!');
        break;
      }

      if (isBoardFull(board)) {
        printBoard(board);
        print('Ничья!');
        break;
      }
    }

    print('Хотите сыграть ещё раз? (y/n)');
    String answer = stdin.readLineSync()!.toLowerCase();
    playAgain = (answer == 'y' || answer == 'yes');
  }
}

void printBoard(List<List<String>> board) {
  print('');
  for (int i = 0; i < board.length; i++) {
    print(' ' + board[i].join(' | '));
    if (i < board.length - 1) print('' + ('--' * board.length) + '-' * (board.length - 1));
  }
  print('');
}

bool checkWin(List<List<String>> board, String player) {
  int n = board.length;

  for (int i = 0; i < n; i++) {
    bool rowWin = true, colWin = true;
    for (int j = 0; j < n; j++) {
      if (board[i][j] != player) rowWin = false;
      if (board[j][i] != player) colWin = false;
    }
    if (rowWin || colWin) return true;
  }

  bool diag1 = true, diag2 = true;
  for (int i = 0; i < n; i++) {
    if (board[i][i] != player) diag1 = false;
    if (board[i][n - 1 - i] != player) diag2 = false;
  }

  return diag1 || diag2;
}

bool isBoardFull(List<List<String>> board) {
  for (var row in board) {
    for (var cell in row) {
      if (cell == ' ') return false;
    }
  }
  return true;
}

void makeBotMove(List<List<String>> board) {
  List<List<int>> emptyCells = [];
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      if (board[i][j] == ' ') {
        emptyCells.add([i, j]);
      }
    }
  }

  if (emptyCells.isNotEmpty) {
    Random rand = Random();
    List<int> move = emptyCells[rand.nextInt(emptyCells.length)];
    board[move[0]][move[1]] = 'O';
    print('Робот сделал ход: ${move[0] + 1} ${move[1] + 1}');
  }
}