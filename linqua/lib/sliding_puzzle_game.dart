import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameBlock {
  final String id;
  int x;
  int y;
  final int width;
  final Color color;

  GameBlock({
    required this.id,
    required this.x,
    required this.y,
    required this.width,
    required this.color,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'x': x,
    'y': y,
    'width': width,
    'color': color.value,
  };

  factory GameBlock.fromJson(Map<String, dynamic> json) => GameBlock(
    id: json['id'],
    x: json['x'],
    y: json['y'],
    width: json['width'],
    color: Color(json['color']),
  );
}

class SlidingPuzzleGameScreen extends StatefulWidget {
  const SlidingPuzzleGameScreen({super.key});

  @override
  State<SlidingPuzzleGameScreen> createState() => _SlidingPuzzleGameScreenState();
}

class _SlidingPuzzleGameScreenState extends State<SlidingPuzzleGameScreen> {
  final int _cols = 8;
  final int _playableRows = 10; 
  final int _totalRows = 11; 
  
  List<GameBlock> _blocks = []; 
  List<GameBlock> _nextRowBlocks = []; 
  
  int _score = 0;
  int _bestScore = 0;
  bool _isGameOver = false;
  bool _isProcessing = false;

  int _bombCount = 1; 
  bool _isBombModeActive = false;
  int _rowsSpawned = 0; 

  final List<Color> _blockColors = [
    Colors.teal.shade400,
    Colors.amber.shade500,
    Colors.blue.shade400,
    Colors.purple.shade400,
    Colors.red.shade400,
    Colors.green.shade400,
  ];

  GameBlock? _draggedBlock;
  double _dragOffset = 0;
  int _minDragX = 0;
  int _maxDragX = 7;

  @override
  void initState() {
    super.initState();
    _loadGameState();
  }

  Future<void> _saveGameState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('sliding_best_score', _bestScore);
    
    if (_isGameOver) {
      await prefs.remove('sliding_saved_game');
      return;
    }

    Map<String, dynamic> gameState = {
      'score': _score,
      'bombCount': _bombCount,
      'rowsSpawned': _rowsSpawned,
      'blocks': _blocks.map((b) => b.toJson()).toList(),
      'nextRowBlocks': _nextRowBlocks.map((b) => b.toJson()).toList(),
    };
    
    await prefs.setString('sliding_saved_game', jsonEncode(gameState));
  }

  Future<void> _loadGameState() async {
    final prefs = await SharedPreferences.getInstance();
    _bestScore = prefs.getInt('sliding_best_score') ?? 0;
    
    String? savedData = prefs.getString('sliding_saved_game');
    
    if (savedData != null) {
      try {
        Map<String, dynamic> gameState = jsonDecode(savedData);
        setState(() {
          _score = gameState['score'];
          _bombCount = gameState['bombCount'];
          _rowsSpawned = gameState['rowsSpawned'];
          
          Iterable bList = gameState['blocks'];
          _blocks = List<GameBlock>.from(bList.map((m) => GameBlock.fromJson(m)));
          
          Iterable nList = gameState['nextRowBlocks'];
          _nextRowBlocks = List<GameBlock>.from(nList.map((m) => GameBlock.fromJson(m)));
          
          _isGameOver = false;
          _isProcessing = false;
        });
      } catch (e) {
        _initFreshGame(); 
      }
    } else {
      _initFreshGame();
    }
  }

  void _initFreshGame() {
    setState(() {
      _score = 0;
      _bombCount = 1;
      _isBombModeActive = false;
      _rowsSpawned = 0;
      _isGameOver = false;
      _isProcessing = false;
      _blocks.clear();
      _nextRowBlocks.clear();
      
      _blocks.addAll(_createRowBlocks(9));
      _blocks.addAll(_createRowBlocks(8));
      _blocks.addAll(_createRowBlocks(7));
      
      _nextRowBlocks = _createRowBlocks(_playableRows);
      
      _applyGravityAndClearsSync(); 
    });
    _saveGameState();
  }

  Future<void> _onRestartRequested() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('sliding_saved_game');
    _initFreshGame();
  }

  List<GameBlock> _createRowBlocks(int yPos) {
    _rowsSpawned++;
    List<GameBlock> newBlocks = [];
    int totalGaps;
    int maxWidth;
    
    bool isEasyWave = (_score < 6000) ? (_rowsSpawned % 6 == 0) : (_rowsSpawned % 10 == 0);

    if (isEasyWave) {
      totalGaps = 2; 
      maxWidth = 2; 
    } else {
      if (_score < 1500) {
        totalGaps = Random().nextInt(2) + 2; 
        maxWidth = 2; 
      } else if (_score < 3500) {
        totalGaps = Random().nextInt(2) + 1; 
        maxWidth = 3;
      } else if (_score < 6000) {
        totalGaps = 1; 
        maxWidth = 4; 
      } else {
        totalGaps = 1;
        maxWidth = 4; 
      }
    }

    List<int> gapIndices = [];
    int firstGap = Random().nextInt(_cols - 1); 
    gapIndices.add(firstGap);

    if (totalGaps == 2) {
      int secondGap = Random().nextInt(_cols);
      if (!gapIndices.contains(secondGap)) gapIndices.add(secondGap);
    }

    if (!isEasyWave && maxWidth >= 3 && gapIndices.length == 1 && _score < 6000) {
      if (firstGap < _cols - 1) {
        gapIndices.add(firstGap + 1); 
      }
    }

    int currentWidth = 0;
    int startX = -1;

    for (int i = 0; i < _cols; i++) {
      if (gapIndices.contains(i)) {
        if (currentWidth > 0) {
          newBlocks.addAll(_buildSegment(startX, yPos, currentWidth, maxWidth));
          currentWidth = 0;
        }
      } else {
        if (currentWidth == 0) startX = i;
        currentWidth++;
      }
    }
    
    if (currentWidth > 0) {
      newBlocks.addAll(_buildSegment(startX, yPos, currentWidth, maxWidth));
    }
    
    return newBlocks;
  }

  List<GameBlock> _buildSegment(int x, int y, int width, int maxW) {
    List<GameBlock> segmentBlocks = [];
    int remaining = width;
    int currX = x;
    while (remaining > 0) {
      int w = remaining > maxW ? maxW : remaining;
      
      if (w > 2 && Random().nextBool()) w -= 1;
      
      segmentBlocks.add(
        GameBlock(
          id: DateTime.now().microsecondsSinceEpoch.toString() + Random().nextInt(10000).toString(),
          x: currX,
          y: y,
          width: w,
          color: _blockColors[Random().nextInt(_blockColors.length)],
        )
      );
      
      currX += w;
      remaining -= w;
    }
    return segmentBlocks;
  }

  bool _isCellOccupied(int x, int y, {GameBlock? ignoreBlock}) {
    for (var b in _blocks) {
      if (b == ignoreBlock) continue;
      if (b.y == y && x >= b.x && x < b.x + b.width) return true;
    }
    return false;
  }

  List<int> _getFullRows() {
    List<int> fullRows = [];
    for (int y = 0; y < _playableRows; y++) {
      int occupiedCount = 0;
      for (int x = 0; x < _cols; x++) {
        if (_isCellOccupied(x, y)) occupiedCount++;
      }
      if (occupiedCount == _cols) fullRows.add(y);
    }
    return fullRows;
  }

  bool _applyGravityLoop() {
    bool movedAny = false;
    bool localMoved;
    do {
      localMoved = false;
      _blocks.sort((a, b) => b.y.compareTo(a.y)); 
      
      for (var block in _blocks) {
        if (block.y >= _playableRows - 1) continue; 
        
        bool canFall = true;
        for (int x = block.x; x < block.x + block.width; x++) {
          if (_isCellOccupied(x, block.y + 1)) {
            canFall = false;
            break;
          }
        }
        
        if (canFall) {
          block.y += 1;
          localMoved = true;
          movedAny = true;
        }
      }
    } while (localMoved); 
    
    return movedAny;
  }

  Future<void> _onBlockTappedForBomb(GameBlock block) async {
    if (!_isBombModeActive || _bombCount <= 0 || _isProcessing) return;

    setState(() {
      _blocks.remove(block);
      _bombCount--;
      _isBombModeActive = false;
      _isProcessing = true;
    });

    await Future.delayed(const Duration(milliseconds: 150));
    await _resolveGravityAndClearsAsync();
    
    // Bomba sonrası tek satır kaldı mı kontrolü
    Set<int> uniqueRows = _blocks.map((b) => b.y).toSet();
    if (uniqueRows.length <= 1) {
      _spawnRowAndPushUp();
      await Future.delayed(const Duration(milliseconds: 250));
      await _resolveGravityAndClearsAsync();
    }
    
    setState(() {
      _isProcessing = false;
    });
    
    _saveGameState();
  }

  Future<void> _onTurnEnd(GameBlock block, int newX) async {
    if (block.x == newX) return; 
    
    setState(() {
      block.x = newX;
      _isProcessing = true; 
    });
    
    await Future.delayed(const Duration(milliseconds: 200));
    await _resolveGravityAndClearsAsync();
    
    if (_isGameOver) {
      _saveGameState();
      return;
    }
    
    // Satırı ekle ve yukarı it
    _spawnRowAndPushUp();
    await Future.delayed(const Duration(milliseconds: 250));
    
    // Taşma sonrası oluşabilecek silinme ve düşmeleri çöz (Affedici mekanizma)
    await _resolveGravityAndClearsAsync();
    
    // 1. ÖLÜM KONTROLÜ: Eğer düşmeler sonrası hala dışarıda blok varsa oyun biter
    if (_blocks.any((b) => b.y < 0)) {
      setState(() {
        _isGameOver = true;
        _isProcessing = false;
      });
      _saveGameState();
      return;
    }
    
    // 2. OTOMATİK DOLDURMA: Eğer aktif alanda sadece 1 satır kaldıysa hemen bir tane daha ekle
    Set<int> uniqueRows = _blocks.map((b) => b.y).toSet();
    if (uniqueRows.length <= 1) {
      _spawnRowAndPushUp();
      await Future.delayed(const Duration(milliseconds: 250));
      await _resolveGravityAndClearsAsync();
      
      // İkinci itmeden sonra da taşma varsa (Çok nadir ihtimal)
      if (_blocks.any((b) => b.y < 0)) {
        setState(() {
          _isGameOver = true;
        });
      }
    }
    
    setState(() {
      _isProcessing = false; 
    });
    
    _saveGameState(); 
  }

  Future<void> _resolveGravityAndClearsAsync() async {
    bool changed;
    do {
      changed = false;
      
      bool moved = _applyGravityLoop();
      if (moved) {
        setState(() {});
        await Future.delayed(const Duration(milliseconds: 250)); 
        changed = true;
      }
      
      List<int> fullRows = _getFullRows();
      if (fullRows.isNotEmpty) {
        setState(() {
          int oldScore = _score;
          _blocks.removeWhere((b) => fullRows.contains(b.y));
          _score += fullRows.length * 120;
          
          if ((_score ~/ 5000) > (oldScore ~/ 5000)) {
            _bombCount++;
          }

          if (_score > _bestScore) {
            _bestScore = _score;
          }
        });
        
        await Future.delayed(const Duration(milliseconds: 150)); 
        changed = true;
      }
      
    } while (changed);
  }

  void _spawnRowAndPushUp() {
    setState(() {
      for (var b in _blocks) {
        b.y -= 1;
      }
      for (var b in _nextRowBlocks) {
        b.y = _playableRows - 1; 
        _blocks.add(b);
      }
      _nextRowBlocks = _createRowBlocks(_playableRows);
    });
  }

  void _applyGravityAndClearsSync() {
    bool changed;
    do {
      changed = false;
      if (_applyGravityLoop()) changed = true;
      
      List<int> fullRows = _getFullRows();
      if (fullRows.isNotEmpty) {
         _blocks.removeWhere((b) => fullRows.contains(b.y));
         changed = true;
      }
    } while (changed);
  }

  void _calculateDragLimits(GameBlock b) {
    int limitLeft = 0;
    for (var other in _blocks) {
      if (other == b || other.y != b.y) continue;
      if (other.x < b.x) {
        int rightEdge = other.x + other.width;
        if (rightEdge > limitLeft) limitLeft = rightEdge;
      }
    }
    _minDragX = limitLeft;

    int limitRight = _cols - b.width;
    for (var other in _blocks) {
      if (other == b || other.y != b.y) continue;
      if (other.x > b.x) {
        int maxStartX = other.x - b.width;
        if (maxStartX < limitRight) limitRight = maxStartX;
      }
    }
    _maxDragX = limitRight;
  }

  Widget _buildBlockWidget({
    required GameBlock block,
    required double cellWidth,
    required bool isDragging,
    required bool isPreview,
  }) {
    return AnimatedPositioned(
      key: ValueKey(block.id), 
      duration: isDragging ? Duration.zero : const Duration(milliseconds: 250),
      curve: Curves.easeOutQuad,
      left: (block.x * cellWidth) + (isDragging ? _dragOffset : 0),
      top: block.y * cellWidth,
      width: block.width * cellWidth,
      height: cellWidth,
      child: GestureDetector(
        onTap: () {
          if (_isBombModeActive && !isPreview) {
            _onBlockTappedForBomb(block);
          }
        },
        onHorizontalDragStart: _isProcessing || _isGameOver || isPreview || _isBombModeActive ? null : (details) {
          setState(() {
            _draggedBlock = block;
            _dragOffset = 0;
            _calculateDragLimits(block);
          });
        },
        onHorizontalDragUpdate: _isProcessing || _isGameOver || isPreview || _isBombModeActive ? null : (details) {
          if (_draggedBlock == block) {
            setState(() {
              _dragOffset += details.delta.dx;
              double maxPixelOffset = (_maxDragX - block.x) * cellWidth;
              double minPixelOffset = (_minDragX - block.x) * cellWidth;
              
              if (_dragOffset > maxPixelOffset) _dragOffset = maxPixelOffset;
              if (_dragOffset < minPixelOffset) _dragOffset = minPixelOffset;
            });
          }
        },
        onHorizontalDragEnd: _isProcessing || _isGameOver || isPreview || _isBombModeActive ? null : (details) {
          if (_draggedBlock == block) {
            int gridShift = (_dragOffset / cellWidth).round();
            int targetX = block.x + gridShift;
            
            setState(() {
              _draggedBlock = null;
              _dragOffset = 0;
            });
            
            _onTurnEnd(block, targetX);
          }
        },
        child: Opacity(
          opacity: isPreview ? 0.4 : 1.0, 
          child: Container(
            margin: const EdgeInsets.all(2), 
            decoration: BoxDecoration(
              color: block.color,
              borderRadius: BorderRadius.circular(8), 
              boxShadow: _isBombModeActive && !isPreview ? [
                BoxShadow(
                  color: Colors.redAccent.withOpacity(0.8),
                  blurRadius: 8,
                  spreadRadius: 2,
                )
              ] : (isPreview ? [] : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ]),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.2),
                    Colors.transparent,
                  ],
                )
              ),
              child: _isBombModeActive && !isPreview 
                ? const Center(child: Icon(Icons.crisis_alert_rounded, color: Colors.white70, size: 20))
                : null,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text("Sliding Puzzle", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _isProcessing ? null : _onRestartRequested,
            tooltip: "Yeniden Başla",
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildScoreBox("SCORE", _score, isDark),
                
                GestureDetector(
                  onTap: () {
                    if (_bombCount > 0 && !_isProcessing && !_isGameOver) {
                      setState(() {
                        _isBombModeActive = !_isBombModeActive;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: _isBombModeActive 
                          ? Colors.red.shade500 
                          : (_bombCount > 0 ? Colors.red.withOpacity(0.15) : (isDark ? Colors.white10 : Colors.grey.shade200)),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _bombCount > 0 ? Colors.red.shade400 : Colors.transparent, 
                        width: 2
                      ),
                      boxShadow: _isBombModeActive ? [
                        BoxShadow(color: Colors.red.shade300, blurRadius: 10, spreadRadius: 2)
                      ] : [],
                    ),
                    child: Column(
                      children: [
                        Text("BOMB", style: TextStyle(
                          fontSize: 12, 
                          fontWeight: FontWeight.bold, 
                          color: _isBombModeActive ? Colors.white : (_bombCount > 0 ? Colors.red.shade700 : Colors.grey.shade500)
                        )),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.local_fire_department_rounded, 
                              size: 20, 
                              color: _isBombModeActive ? Colors.white : (_bombCount > 0 ? Colors.red.shade600 : Colors.grey.shade400)
                            ),
                            const SizedBox(width: 4),
                            Text(_bombCount.toString(), style: TextStyle(
                              fontSize: 20, 
                              fontWeight: FontWeight.w900, 
                              color: _isBombModeActive ? Colors.white : (_bombCount > 0 ? Colors.red.shade700 : Colors.grey.shade500)
                            )),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                _buildScoreBox("BEST", _bestScore, isDark, isBest: true),
              ],
            ),
          ),
          
          Expanded(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double maxWidth = constraints.maxWidth * 0.9;
                  double cellWidth = maxWidth / _cols;
                  double gridHeight = cellWidth * _totalRows; 

                  return Container(
                    width: maxWidth,
                    height: gridHeight,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white10 : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _isBombModeActive ? Colors.red.shade400 : (isDark ? Colors.white24 : Colors.grey.shade400), 
                        width: _isBombModeActive ? 3 : 2
                      ),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ...List.generate(_totalRows, (y) => List.generate(_cols, (x) {
                          bool isPreviewZone = y == _playableRows;
                          return Positioned(
                            left: x * cellWidth,
                            top: y * cellWidth,
                            width: cellWidth,
                            height: cellWidth,
                            child: Container(
                              decoration: BoxDecoration(
                                color: isPreviewZone 
                                    ? (isDark ? Colors.black26 : Colors.black12) 
                                    : null,
                                border: Border.all(color: isDark ? Colors.black12 : Colors.white54, width: 0.5),
                              ),
                            ),
                          );
                        })).expand((e) => e),

                        Positioned(
                          top: _playableRows * cellWidth,
                          left: 0,
                          right: 0,
                          height: 2,
                          child: Container(
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white30 : Colors.black26,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 4,
                                  offset: const Offset(0, -2)
                                )
                              ]
                            ),
                          ),
                        ),

                        if (_draggedBlock != null)
                          Positioned(
                            left: _draggedBlock!.x * cellWidth,
                            top: _draggedBlock!.y * cellWidth,
                            width: _draggedBlock!.width * cellWidth,
                            height: cellWidth,
                            child: Container(
                              margin: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: _draggedBlock!.color.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: _draggedBlock!.color.withOpacity(0.5), 
                                  width: 2,
                                  style: BorderStyle.solid,
                                ),
                              ),
                            ),
                          ),

                        ..._blocks.map((block) {
                          return _buildBlockWidget(
                            block: block,
                            cellWidth: cellWidth,
                            isDragging: block == _draggedBlock,
                            isPreview: false,
                          );
                        }),
                        
                        ..._nextRowBlocks.map((block) {
                          return _buildBlockWidget(
                            block: block,
                            cellWidth: cellWidth,
                            isDragging: false,
                            isPreview: true,
                          );
                        }),

                        if (_isGameOver)
                          Container(
                            color: Colors.black87,
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.sentiment_dissatisfied_rounded, color: Colors.white, size: 64),
                                const SizedBox(height: 16),
                                const Text("OYUN BİTTİ", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 2)),
                                const SizedBox(height: 24),
                                ElevatedButton.icon(
                                  onPressed: _onRestartRequested,
                                  icon: const Icon(Icons.refresh_rounded),
                                  label: const Text("Tekrar Oyna", style: TextStyle(fontSize: 18)),
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                                    backgroundColor: Theme.of(context).colorScheme.primary,
                                    foregroundColor: Colors.white,
                                  ),
                                )
                              ],
                            ),
                          )
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildScoreBox(String label, int value, bool isDark, {bool isBest = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: isBest 
            ? Colors.amber.withOpacity(0.15) 
            : (isDark ? Colors.white10 : Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isBest ? Colors.amber.shade600 : Colors.transparent, width: 2),
      ),
      child: Column(
        children: [
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isBest ? Colors.amber.shade700 : Colors.grey.shade500)),
          const SizedBox(height: 4),
          Text(value.toString(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Theme.of(context).colorScheme.primary)),
        ],
      ),
    );
  }
}