import 'dart:math';
import 'package:flutter/material.dart';

// =============================================
// VERİ YAPILARI
// =============================================
enum WoodType {
  pine(Color(0xFFE5C07B)),
  oak(Color(0xFF8B5A2B)),
  birch(Color(0xFFF5DEB3)),
  mahogany(Color(0xFF7B1818)),
  walnut(Color(0xFF5D4037)),
  cherry(Color(0xFFD2691E)),
  maple(Color(0xFFFFA07A)),
  ebony(Color(0xFF3C3C3C)),
  ash(Color(0xFFB0C4DE));

  final Color color;
  const WoodType(this.color);
}

enum BoosterType {
  hammer(icon: Icons.hardware, label: "KIR", cost: 15),
  swap(icon: Icons.swap_horiz, label: "DEĞİŞTİR", cost: 20),
  paint(icon: Icons.format_color_fill, label: "BOYA", cost: 10),
  tong(icon: Icons.pan_tool_alt, label: "TAŞI", cost: 15);

  final IconData icon;
  final String label;
  final int cost;
  
  const BoosterType({
    required this.icon,
    required this.label,
    required this.cost,
  });
}

class LogPlate {
  final String id;
  List<WoodType> slices;

  LogPlate({required this.id, required this.slices});

  int countOf(WoodType type) => slices.where((s) => s == type).length;
  bool get isFull => slices.length >= 6;
  bool get isEmpty => slices.isEmpty;
  bool get isComplete =>
      slices.length == 6 && slices.every((s) => s == slices.first);
  Set<WoodType> get uniqueColors => slices.toSet();

  int removeColor(WoodType color, int count) {
    int removed = 0;
    slices.removeWhere((s) {
      if (s == color && removed < count) {
        removed++;
        return true;
      }
      return false;
    });
    return removed;
  }

  LogPlate clone() => LogPlate(
        id: id,
        slices: List<WoodType>.from(slices),
      );
}

// =============================================
// ANA OYUN EKRANI
// =============================================
class LogSortingGameScreen extends StatefulWidget {
  const LogSortingGameScreen({super.key});

  @override
  State<LogSortingGameScreen> createState() => _LogSortingGameScreenState();
}

class _LogSortingGameScreenState extends State<LogSortingGameScreen> {
  static const int _cols = 4;
  static const int _rows = 5;
  static const int _maxCapacity = 6;
  static const int _difficultyColors = 6;

  late List<List<LogPlate?>> _grid;
  List<LogPlate?> _queue = [null, null, null];

  int _score = 0;
  int _highScore = 0;
  int _movesMade = 0;
  int _coins = 5;
  
  bool _isProcessing = false;
  bool _isGameOver = false;

  BoosterType? _activeBooster;
  Point<int>? _firstSelection; 
  
  bool get _isBoosterMode => _activeBooster != null;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  // =============================================
  // OYUN BAŞLATMA
  // =============================================
  void _initGame() {
    _grid = List.generate(_rows, (_) => List.generate(_cols, (_) => null));
    _score = 0;
    _movesMade = 0;
    _isGameOver = false;
    _isProcessing = false;
    _activeBooster = null;
    _firstSelection = null;

    _fillInitialBoard();
    _runFullCascadeSync(_allFilledCells()); 
    _generateNewQueueSet();
    setState(() {});
  }

  void _fillInitialBoard() {
    int filledSlots = (_rows * _cols * 0.5).round();
    List<Point<int>> positions = [];
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        positions.add(Point(r, c));
      }
    }
    positions.shuffle(_random);

    for (int i = 0; i < filledSlots && i < positions.length; i++) {
      final pos = positions[i];
      _grid[pos.x][pos.y] = _generateInitialPlate();
    }
  }

  LogPlate _generateInitialPlate() {
    final availableTypes = WoodType.values.sublist(0, _difficultyColors);
    int sliceCount = _random.nextInt(3) + 2; 

    List<WoodType> slices = [];
    WoodType mainColor = availableTypes[_random.nextInt(availableTypes.length)];
    int mainCount = _random.nextInt(sliceCount) + 1;
    for (int i = 0; i < mainCount; i++) slices.add(mainColor);

    while (slices.length < sliceCount) {
      slices.add(availableTypes[_random.nextInt(availableTypes.length)]);
    }
    slices.shuffle(_random);

    return LogPlate(
      id: 'init_${_random.nextInt(100000)}',
      slices: slices,
    );
  }

  void _generateNewQueueSet() {
    _queue = List.generate(3, (_) => _generateQueuePlate());
  }

  // =============================================
  // PITY SİSTEMİ (Akıllı Üretim)
  // =============================================
  LogPlate _generateQueuePlate() {
    final availableTypes = WoodType.values.sublist(0, _difficultyColors);
    Map<WoodType, int> globalNeed = {};
    int emptySlots = 0;

    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        LogPlate? p = _grid[r][c];
        if (p == null || p.isEmpty) {
          emptySlots++;
          continue;
        }
        for (var color in p.uniqueColors) {
          int needed = _maxCapacity - p.countOf(color);
          if (needed > 0) {
            globalNeed[color] = (globalNeed[color] ?? 0) + needed;
          }
        }
      }
    }

    WoodType selectedType;
    int sliceCount;
    double pityChance = emptySlots <= 3 ? 0.65 : 0.45;

    if (globalNeed.isNotEmpty && _random.nextDouble() < pityChance) {
      var sortedNeeds = globalNeed.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));

      int range = min(3, sortedNeeds.length);
      selectedType = sortedNeeds[_random.nextInt(range)].key;

      int totalNeeded = globalNeed[selectedType] ?? 3;
      sliceCount = min(totalNeeded, _random.nextInt(3) + 1);
    } else {
      selectedType = availableTypes[_random.nextInt(availableTypes.length)];
      sliceCount = _random.nextInt(3) + 1;
    }

    List<WoodType> slices = List.generate(sliceCount, (_) => selectedType);

    if (_random.nextDouble() < 0.40 && slices.length < 4) {
      WoodType secondType =
          availableTypes[_random.nextInt(availableTypes.length)];
      if (secondType != selectedType) {
        int maxAdd = min(_random.nextInt(2) + 1, 4 - slices.length);
        for (int i = 0; i < maxAdd; i++) slices.add(secondType);
      }
    }
    slices.shuffle(_random);

    return LogPlate(
      id: '${DateTime.now().microsecondsSinceEpoch}_${_random.nextInt(10000)}',
      slices: slices,
    );
  }

  // =============================================
  // MERGE (BİRLEŞTİRME) ALGORİTMASI 
  // =============================================

  Future<bool> _tryMergeCellAsync(int r, int c, Set<Point<int>> cascadeQueue) async {
    LogPlate? plate = _grid[r][c];
    if (plate == null || plate.isEmpty) return false;

    final neighbors = _getNeighbors(r, c);
    bool anyMerged = false;

    for (var n in neighbors) {
      LogPlate? neighbor = _grid[n.x][n.y];
      if (neighbor == null || neighbor.isEmpty) continue;

      Set<WoodType> shared = plate.uniqueColors.intersection(neighbor.uniqueColors);
      if (shared.isEmpty) continue;

      for (var color in shared) {
        int plateCount = plate.countOf(color);
        int neighborCount = neighbor.countOf(color);
        if (plateCount == 0 || neighborCount == 0) continue;

        LogPlate target, source;
        int targetR, targetC, sourceR, sourceC;

        int plateSpace = _maxCapacity - plate.slices.length;
        int neighborSpace = _maxCapacity - neighbor.slices.length;

        bool plateCanComplete = (plateCount + neighborCount >= _maxCapacity) && plateSpace >= neighborCount;
        bool neighborCanComplete = (neighborCount + plateCount >= _maxCapacity) && neighborSpace >= plateCount;

        if (plateCanComplete && !neighborCanComplete) {
          target = plate; source = neighbor; targetR = r; targetC = c; sourceR = n.x; sourceC = n.y;
        } else if (neighborCanComplete && !plateCanComplete) {
          target = neighbor; source = plate; targetR = n.x; targetC = n.y; sourceR = r; sourceC = c;
        } else if (plateCount >= neighborCount) {
          target = plate; source = neighbor; targetR = r; targetC = c; sourceR = n.x; sourceC = n.y;
        } else {
          target = neighbor; source = plate; targetR = n.x; targetC = n.y; sourceR = r; sourceC = c;
        }

        int spaceInTarget = _maxCapacity - target.slices.length;
        if (spaceInTarget <= 0) continue;

        int sourceColorCount = source.countOf(color);
        int amountToMove = min(spaceInTarget, sourceColorCount);
        if (amountToMove <= 0) continue;

        for (int i = 0; i < amountToMove; i++) {
          await Future.delayed(const Duration(milliseconds: 300)); 
          source.removeColor(color, 1);
          target.slices.add(color);
          if (mounted) setState(() {});
          await Future.delayed(const Duration(milliseconds: 150)); 
        }

        if (source.isEmpty) {
          _grid[sourceR][sourceC] = null;
        }

        cascadeQueue.add(Point(targetR, targetC));
        if (_grid[sourceR][sourceC] != null) {
          cascadeQueue.add(Point(sourceR, sourceC));
        }

        for (var nn in _getNeighbors(targetR, targetC)) {
          if (_grid[nn.x][nn.y] != null && !_grid[nn.x][nn.y]!.isEmpty) {
            cascadeQueue.add(nn);
          }
        }

        anyMerged = true;
        break;
      }
      if (anyMerged) break;
    }
    return anyMerged;
  }

  bool _tryMergeCellSync(int r, int c, Set<Point<int>> cascadeQueue) {
    LogPlate? plate = _grid[r][c];
    if (plate == null || plate.isEmpty) return false;

    final neighbors = _getNeighbors(r, c);
    bool anyMerged = false;

    for (var n in neighbors) {
      LogPlate? neighbor = _grid[n.x][n.y];
      if (neighbor == null || neighbor.isEmpty) continue;

      Set<WoodType> shared = plate.uniqueColors.intersection(neighbor.uniqueColors);
      if (shared.isEmpty) continue;

      for (var color in shared) {
        int plateCount = plate.countOf(color);
        int neighborCount = neighbor.countOf(color);
        if (plateCount == 0 || neighborCount == 0) continue;

        LogPlate target, source;
        int targetR, targetC, sourceR, sourceC;

        int plateSpace = _maxCapacity - plate.slices.length;
        int neighborSpace = _maxCapacity - neighbor.slices.length;

        bool plateCanComplete = (plateCount + neighborCount >= _maxCapacity) && plateSpace >= neighborCount;
        bool neighborCanComplete = (neighborCount + plateCount >= _maxCapacity) && neighborSpace >= plateCount;

        if (plateCanComplete && !neighborCanComplete) {
          target = plate; source = neighbor; targetR = r; targetC = c; sourceR = n.x; sourceC = n.y;
        } else if (neighborCanComplete && !plateCanComplete) {
          target = neighbor; source = plate; targetR = n.x; targetC = n.y; sourceR = r; sourceC = c;
        } else if (plateCount >= neighborCount) {
          target = plate; source = neighbor; targetR = r; targetC = c; sourceR = n.x; sourceC = n.y;
        } else {
          target = neighbor; source = plate; targetR = n.x; targetC = n.y; sourceR = r; sourceC = c;
        }

        int spaceInTarget = _maxCapacity - target.slices.length;
        if (spaceInTarget <= 0) continue;

        int sourceColorCount = source.countOf(color);
        int amountToMove = min(spaceInTarget, sourceColorCount);
        if (amountToMove <= 0) continue;

        source.removeColor(color, amountToMove);
        for(int i = 0; i < amountToMove; i++) target.slices.add(color);

        if (source.isEmpty) {
          _grid[sourceR][sourceC] = null;
        }

        cascadeQueue.add(Point(targetR, targetC));
        if (_grid[sourceR][sourceC] != null) {
          cascadeQueue.add(Point(sourceR, sourceC));
        }

        for (var nn in _getNeighbors(targetR, targetC)) {
          if (_grid[nn.x][nn.y] != null && !_grid[nn.x][nn.y]!.isEmpty) {
            cascadeQueue.add(nn);
          }
        }

        anyMerged = true;
        break;
      }
      if (anyMerged) break;
    }
    return anyMerged;
  }

  bool _checkCompletions(Set<Point<int>> cascadeQueue) {
    bool cleared = false;
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        LogPlate? p = _grid[r][c];
        if (p != null && p.isComplete) {
          _grid[r][c] = null;
          _score += 250;
          _coins += 1;
          if (_score > _highScore) _highScore = _score;
          cleared = true;

          for (var nn in _getNeighbors(r, c)) {
            if (_grid[nn.x][nn.y] != null && !_grid[nn.x][nn.y]!.isEmpty) {
              cascadeQueue.add(nn);
            }
          }
        }
      }
    }
    return cleared;
  }

  void _runFullCascadeSync(List<Point<int>> initialCells) {
    Set<Point<int>> cascadeQueue = {};
    for (var cell in initialCells) {
      cascadeQueue.add(cell);
      for (var nn in _getNeighbors(cell.x, cell.y)) {
        if (_grid[nn.x][nn.y] != null && !_grid[nn.x][nn.y]!.isEmpty) {
          cascadeQueue.add(nn);
        }
      }
    }

    int maxIter = 200;
    while (cascadeQueue.isNotEmpty && maxIter > 0) {
      maxIter--;
      Point<int> current = cascadeQueue.first;
      cascadeQueue.remove(current);

      if (!_isValidCell(current.x, current.y)) continue;
      if (_grid[current.x][current.y] == null) continue;

      _tryMergeCellSync(current.x, current.y, cascadeQueue);
      _checkCompletions(cascadeQueue);
    }
    Set<Point<int>> finalQ = {};
    _checkCompletions(finalQ);
  }

  Future<void> _runAnimatedCascade(List<Point<int>> initialCells) async {
    Set<Point<int>> cascadeQueue = {};
    for (var cell in initialCells) {
      cascadeQueue.add(cell);
      for (var nn in _getNeighbors(cell.x, cell.y)) {
        if (_grid[nn.x][nn.y] != null && !_grid[nn.x][nn.y]!.isEmpty) {
          cascadeQueue.add(nn);
        }
      }
    }

    int maxIter = 200;
    while (cascadeQueue.isNotEmpty && maxIter > 0 && mounted) {
      maxIter--;
      Point<int> current = cascadeQueue.first;
      cascadeQueue.remove(current);

      if (!_isValidCell(current.x, current.y)) continue;
      if (_grid[current.x][current.y] == null) continue;

      bool merged = await _tryMergeCellAsync(current.x, current.y, cascadeQueue);
      bool cleared = _checkCompletions(cascadeQueue);

      if ((merged || cleared) && mounted) {
        setState(() {});
        await Future.delayed(const Duration(milliseconds: 150));
      }
    }
    Set<Point<int>> finalQ = {};
    if (_checkCompletions(finalQ) && mounted) {
      setState(() {});
    }
  }

  // =============================================
  // YARDIMCI FONKSİYONLAR
  // =============================================
  List<Point<int>> _getNeighbors(int r, int c) {
    List<Point<int>> n = [];
    if (r > 0) n.add(Point(r - 1, c));
    if (r < _rows - 1) n.add(Point(r + 1, c));
    if (c > 0) n.add(Point(r, c - 1));
    if (c < _cols - 1) n.add(Point(r, c + 1));
    return n;
  }

  bool _isValidCell(int r, int c) =>
      r >= 0 && r < _rows && c >= 0 && c < _cols;

  List<Point<int>> _allFilledCells() {
    List<Point<int>> cells = [];
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        if (_grid[r][c] != null && !_grid[r][c]!.isEmpty) {
          cells.add(Point(r, c));
        }
      }
    }
    return cells;
  }

  // =============================================
  // OYUN MEKANİĞİ
  // =============================================
  Future<void> _onPlateDropped(int r, int c, int queueIndex) async {
    if (_isProcessing || _isGameOver) return;
    if (_grid[r][c] != null || _queue[queueIndex] == null) return;

    setState(() {
      _isProcessing = true;
      _grid[r][c] = _queue[queueIndex];
      _queue[queueIndex] = null; 
      _movesMade++;
    });

    if (_queue.every((plate) => plate == null)) {
      _generateNewQueueSet();
    }

    if (mounted) setState(() {});

    await _runAnimatedCascade([Point(r, c)]);

    if (mounted) {
      setState(() => _isProcessing = false);
      _checkGameOverCondition();
    }
  }

  void _checkGameOverCondition() {
    if (_isProcessing) return;

    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        if (_grid[r][c] == null || _grid[r][c]!.isEmpty) return;
      }
    }

    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        LogPlate? plate = _grid[r][c];
        if (plate == null || plate.isFull) continue;

        for (var n in _getNeighbors(r, c)) {
          LogPlate? neighbor = _grid[n.x][n.y];
          if (neighbor == null) return;
          if (neighbor.isFull) continue;

          Set<WoodType> shared =
              plate.uniqueColors.intersection(neighbor.uniqueColors);

          for (var color in shared) {
            int pSpace = _maxCapacity - plate.slices.length;
            int nCount = neighbor.countOf(color);
            if (pSpace > 0 && nCount > 0) return;

            int nSpace = _maxCapacity - neighbor.slices.length;
            int pCount = plate.countOf(color);
            if (nSpace > 0 && pCount > 0) return;
          }
        }
      }
    }
    setState(() => _isGameOver = true);
  }

  // =============================================
  // BOOSTER SİSTEMİ
  // =============================================
  void _activateBooster(BoosterType booster) {
    if (_coins < booster.cost || _isProcessing || _isGameOver) return;

    if (_activeBooster == booster) {
      _cancelBooster();
      return;
    }
    setState(() {
      _activeBooster = booster;
      _firstSelection = null; 
    });
  }

  void _cancelBooster() => setState(() {
        _activeBooster = null;
        _firstSelection = null;
      });

  void _showFeedback(String message, {bool isError = true}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor:
            isError ? Colors.red.shade800 : Colors.green.shade700,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Future<void> _useBoosterOnCell(int r, int c) async {
    if (!_isBoosterMode || _isProcessing || _isGameOver) return;

    LogPlate? plate = _grid[r][c];
    bool isEmpty = plate == null || plate.isEmpty;
    BoosterType usedBooster = _activeBooster!;

    if (_firstSelection != null && _firstSelection!.x == r && _firstSelection!.y == c) {
      _cancelBooster();
      return;
    }

    if (usedBooster == BoosterType.swap || usedBooster == BoosterType.tong) {
      if (_firstSelection == null) {
        if (isEmpty) {
          _showFeedback("Önce dolu bir tabak seçmelisin!");
          return;
        }
        setState(() => _firstSelection = Point(r, c));
        return;
      } else {
        if (usedBooster == BoosterType.swap && isEmpty) {
          _showFeedback("Yer değiştirmek için DOLU bir tabak seçmelisin!");
          return;
        }
        if (usedBooster == BoosterType.tong && !isEmpty) {
          _showFeedback("Taşımak için BOŞ bir alan seçmelisin!");
          return;
        }
      }
    } else {
      if (isEmpty) {
        _showFeedback("Bu işlem için dolu bir tabak seçmelisin!");
        return;
      }
    }

    if (_coins < usedBooster.cost) {
      _showFeedback("Yeterli coin yok!");
      _cancelBooster();
      return;
    }

    setState(() {
      _isProcessing = true;
      _coins -= usedBooster.cost;
    });

    List<Point<int>> cascadeTargets = [];

    switch (usedBooster) {
      case BoosterType.hammer:
        _grid[r][c] = null;
        _score += 50;
        for (var nn in _getNeighbors(r, c)) {
          if (_grid[nn.x][nn.y] != null) cascadeTargets.add(nn);
        }
        break;

      case BoosterType.paint:
        Map<WoodType, int> counts = {};
        for (var s in plate!.slices) {
          counts[s] = (counts[s] ?? 0) + 1;
        }
        WoodType dominant =
            counts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
        plate.slices = List.generate(plate.slices.length, (_) => dominant);
        _score += 30;
        cascadeTargets.add(Point(r, c));
        break;

      case BoosterType.swap:
        LogPlate? temp = _grid[_firstSelection!.x][_firstSelection!.y];
        _grid[_firstSelection!.x][_firstSelection!.y] = _grid[r][c];
        _grid[r][c] = temp;
        
        cascadeTargets.add(Point(_firstSelection!.x, _firstSelection!.y));
        cascadeTargets.add(Point(r, c));
        break;

      case BoosterType.tong:
        _grid[r][c] = _grid[_firstSelection!.x][_firstSelection!.y];
        _grid[_firstSelection!.x][_firstSelection!.y] = null;
        
        cascadeTargets.add(Point(r, c));
        break;
    }

    _cancelBooster();
    setState(() {}); 

    if (cascadeTargets.isNotEmpty) {
      await _runAnimatedCascade(cascadeTargets);
    }

    if (mounted) {
      setState(() => _isProcessing = false);
      _checkGameOverCondition();
    }
  }

  // =============================================
  // UI YARDIMCILARI VE RENKLENDİRMELER
  // =============================================
  Color _getCellHighlightColor(int r, int c) {
    if (!_isBoosterMode) return Colors.transparent;

    LogPlate? plate = _grid[r][c];
    bool isEmpty = plate == null || plate.isEmpty;

    if (_activeBooster == BoosterType.hammer || _activeBooster == BoosterType.paint) {
      return !isEmpty ? Colors.red.withOpacity(0.2) : Colors.transparent;
    }

    if (_activeBooster == BoosterType.swap) {
      return !isEmpty ? Colors.amber.withOpacity(0.2) : Colors.transparent;
    }

    if (_activeBooster == BoosterType.tong) {
      if (_firstSelection == null) {
        return !isEmpty ? Colors.amber.withOpacity(0.2) : Colors.transparent;
      } else {
        return isEmpty ? Colors.green.withOpacity(0.2) : Colors.transparent;
      }
    }

    return Colors.transparent;
  }

  Color _getCellBorderColor(int r, int c) {
    if (!_isBoosterMode) return Colors.black12;

    LogPlate? plate = _grid[r][c];
    bool isEmpty = plate == null || plate.isEmpty;

    if (_activeBooster == BoosterType.hammer || _activeBooster == BoosterType.paint) {
      return !isEmpty ? Colors.red.withOpacity(0.6) : Colors.black12;
    }

    if (_activeBooster == BoosterType.swap) {
      return !isEmpty ? Colors.amber.withOpacity(0.6) : Colors.black12;
    }

    if (_activeBooster == BoosterType.tong) {
      if (_firstSelection == null) {
        return !isEmpty ? Colors.amber.withOpacity(0.6) : Colors.black12;
      } else {
        return isEmpty ? Colors.green.withOpacity(0.6) : Colors.black12;
      }
    }

    return Colors.black12;
  }

  Widget _buildBoosterBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.brown.shade700, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: BoosterType.values.map((booster) {
          bool isActive = _activeBooster == booster;
          bool canAfford = _coins >= booster.cost;

          return GestureDetector(
            onTap: () => _activateBooster(booster),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isActive
                    ? Colors.amber.withOpacity(0.3)
                    : canAfford
                        ? Colors.brown.shade800.withOpacity(0.6)
                        : Colors.grey.shade800.withOpacity(0.4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isActive
                      ? Colors.amber
                      : canAfford
                          ? Colors.brown.shade600
                          : Colors.grey.shade700,
                  width: isActive ? 2.5 : 1,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(booster.icon,
                      color: canAfford ? Colors.white : Colors.grey.shade600,
                      size: 22),
                  const SizedBox(height: 2),
                  Text(booster.label,
                      style: TextStyle(
                          color: canAfford
                              ? Colors.white70
                              : Colors.grey.shade600,
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                  Text("${booster.cost}",
                      style: TextStyle(
                          color: canAfford
                              ? Colors.amber.shade300
                              : Colors.grey.shade700,
                          fontSize: 11,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade900,
      appBar: AppBar(
        title: const Text("Kütük Ustası",
            style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 20)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade700, width: 1),
            ),
            child: Row(children: [
              Icon(Icons.monetization_on,
                  color: Colors.amber.shade400, size: 18),
              const SizedBox(width: 4),
              Text("$_coins",
                  style: TextStyle(
                      color: Colors.amber.shade300,
                      fontWeight: FontWeight.bold,
                      fontSize: 16)),
            ]),
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _isProcessing ? null : _initGame,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStatCard("SKOR", "$_score", Colors.amber),
                const SizedBox(width: 8),
                _buildStatCard(
                    "REKOR", "$_highScore", Colors.orange.shade300),
                const SizedBox(width: 8),
                _buildStatCard("HAMLE", "$_movesMade", Colors.white70),
              ],
            ),
          ),
          
          _buildBoosterBar(),

          if (_isBoosterMode)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade400, width: 1.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.touch_app,
                      color: Colors.amber.shade300, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    _firstSelection == null 
                        ? "${_activeBooster?.label} için ilk hedefi seçin" 
                        : "İkinci hedefi seçin",
                    style: TextStyle(
                        color: Colors.amber.shade200,
                        fontWeight: FontWeight.bold,
                        fontSize: 14),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _cancelBooster,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.close,
                          color: Colors.red.shade300, size: 16),
                    ),
                  ),
                ],
              ),
            ),

          Expanded(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double maxAvailableWidth = constraints.maxWidth;
                  double maxAvailableHeight = constraints.maxHeight;

                  double cellWidth = min(
                    maxAvailableWidth / _cols, 
                    maxAvailableHeight / _rows
                  ) * 0.95; 

                  double gridWidth = cellWidth * _cols;
                  double gridHeight = cellWidth * _rows;

                  return Container(
                    width: gridWidth,
                    height: gridHeight,
                    decoration: BoxDecoration(
                      color: Colors.brown.shade800.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.brown.shade600, width: 4),
                    ),
                    child: Stack(
                      children: [
                        ...List.generate(
                            _rows,
                            (r) => List.generate(_cols, (c) {
                                  bool isFirstSelected = _firstSelection != null && _firstSelection!.x == r && _firstSelection!.y == c;
                                  return Positioned(
                                    left: c * cellWidth,
                                    top: r * cellWidth,
                                    width: cellWidth,
                                    height: cellWidth,
                                    child: DragTarget<int>(
                                      onWillAccept: (data) =>
                                          data != null &&
                                          !_isBoosterMode &&
                                          _grid[r][c] == null &&
                                          !_isProcessing &&
                                          !_isGameOver &&
                                          _queue[data] != null,
                                      onAccept: (queueIndex) =>
                                          _onPlateDropped(r, c, queueIndex),
                                      builder: (context, candidateData, rejectedData) {
                                        bool isHovered = candidateData.isNotEmpty;
                                        return GestureDetector(
                                          onTap: _isBoosterMode && !_isProcessing
                                              ? () => _useBoosterOnCell(r, c)
                                              : null,
                                          child: Padding(
                                            padding: const EdgeInsets.all(6.0),
                                            child: AnimatedContainer(
                                              duration: const Duration(milliseconds: 300),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: isHovered
                                                    ? Colors.white.withOpacity(0.3)
                                                    : _getCellHighlightColor(r, c),
                                                border: Border.all(
                                                  color: isHovered
                                                      ? Colors.amber.shade300
                                                      : (isFirstSelected ? Colors.cyanAccent : _getCellBorderColor(r, c)),
                                                  width: (isHovered || isFirstSelected || _isBoosterMode) ? 3 : 2,
                                                ),
                                                // YANMA EFEKTİ (Glow)
                                                boxShadow: isFirstSelected 
                                                    ? [
                                                        BoxShadow(
                                                          color: Colors.cyanAccent.withOpacity(0.8),
                                                          blurRadius: 15,
                                                          spreadRadius: 3,
                                                        )
                                                      ]
                                                    : [],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                })).expand((e) => e),

                        ...List.generate(
                            _rows,
                            (r) => List.generate(_cols, (c) {
                                  LogPlate? plate = _grid[r][c];
                                  if (plate == null || plate.isEmpty) {
                                    return const SizedBox.shrink();
                                  }
                                  return Positioned(
                                    left: c * cellWidth,
                                    top: r * cellWidth,
                                    width: cellWidth,
                                    height: cellWidth,
                                    child: GestureDetector(
                                      onTap: _isBoosterMode && !_isProcessing
                                          ? () => _useBoosterOnCell(r, c)
                                          : null,
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: CustomPaint(
                                          painter: LogPainter(
                                              plate.slices, _maxCapacity),
                                        ),
                                      ),
                                    ),
                                  );
                                })).expand((e) => e),

                        if (_isGameOver)
                          Container(
                            color: Colors.black.withOpacity(0.85),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text("ORMAN DOLDU!",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  Text("Son Skor: $_score",
                                      style: const TextStyle(
                                          color: Colors.amber,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold)),
                                  Text("Rekor: $_highScore",
                                      style: TextStyle(
                                          color: Colors.orange.shade300,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 12),
                                  const Text("Yapılacak geçerli hamle kalmadı.",
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 16)),
                                  const SizedBox(height: 24),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade700,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 24, vertical: 12),
                                    ),
                                    onPressed: _initGame,
                                    icon: const Icon(Icons.play_arrow_rounded,
                                        color: Colors.white),
                                    label: const Text("Yeniden Başla",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Kuyruk
          Container(
            height: 120,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.brown.shade800,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.brown.shade600, width: 3),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, -5))
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(_queue.length, (index) {
                LogPlate? plate = _queue[index];
                if (plate == null) {
                  return Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.2),
                      border: Border.all(
                          color: Colors.brown.shade700, width: 2),
                    ),
                  );
                }
                return Draggable<int>(
                  data: index,
                  maxSimultaneousDrags:
                      (_isProcessing || _isBoosterMode) ? 0 : 1,
                  feedback: Material(
                    color: Colors.transparent,
                    child: SizedBox(
                      width: 90,
                      height: 90,
                      child: CustomPaint(
                          painter: LogPainter(plate.slices, _maxCapacity)),
                    ),
                  ),
                  childWhenDragging: SizedBox(
                    width: 80,
                    height: 80,
                    child: Opacity(
                      opacity: 0.3,
                      child: CustomPaint(
                          painter: LogPainter(plate.slices, _maxCapacity)),
                    ),
                  ),
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: CustomPaint(
                        painter: LogPainter(plate.slices, _maxCapacity)),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.brown.shade700, width: 1.5),
      ),
      child: Column(children: [
        Text(label,
            style: TextStyle(
                color: Colors.white.withOpacity(0.6),
                fontSize: 11,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                color: valueColor,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
      ]),
    );
  }
}

// =============================================
// OPTİMİZE ÇİZİM MOTORU
// =============================================
class LogPainter extends CustomPainter {
  final List<WoodType> slices;
  final int maxCapacity;

  LogPainter(this.slices, this.maxCapacity);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final basePaint = Paint()
      ..color = Colors.brown.shade300
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, basePaint);

    final baseBorderPaint = Paint()
      ..color = Colors.brown.shade600
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius, baseBorderPaint);

    if (slices.isEmpty) return;

    final double sweepAngle = (2 * pi) / maxCapacity;
    final Rect rect = Rect.fromCircle(center: center, radius: radius * 0.9);
    final int drawCount = min(slices.length, maxCapacity);

    final fillPaint = Paint()..style = PaintingStyle.fill;
    final strokePaint1 = Paint()
      ..color = Colors.black.withOpacity(0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    
    final innerRect = Rect.fromCircle(center: center, radius: radius * 0.25);

    for (int i = 0; i < drawCount; i++) {
      fillPaint.color = slices[i].color;

      canvas.drawArc(rect, i * sweepAngle - pi / 2, sweepAngle, true, fillPaint);
      canvas.drawArc(rect, i * sweepAngle - pi / 2, sweepAngle, true, strokePaint1);
      canvas.drawArc(innerRect, i * sweepAngle - pi / 2, sweepAngle, false, strokePaint1);
    }

    fillPaint.color = Colors.brown.shade400.withOpacity(0.3);
    final strokePaint2 = Paint()
      ..color = Colors.black.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    for (int i = drawCount; i < maxCapacity; i++) {
      canvas.drawArc(rect, i * sweepAngle - pi / 2, sweepAngle, true, fillPaint);
      canvas.drawArc(rect, i * sweepAngle - pi / 2, sweepAngle, true, strokePaint2);
    }

    final centerPaint = Paint()
      ..color = Colors.brown.shade200
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius * 0.22, centerPaint);

    final centerBorderPaint = Paint()
      ..color = Colors.brown.shade600
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(center, radius * 0.22, centerBorderPaint);
  }

  @override
  bool shouldRepaint(covariant LogPainter oldDelegate) {
    if (oldDelegate.slices.length != slices.length) return true;
    for (int i = 0; i < slices.length; i++) {
      if (oldDelegate.slices[i] != slices[i]) return true;
    }
    return false;
  }
}