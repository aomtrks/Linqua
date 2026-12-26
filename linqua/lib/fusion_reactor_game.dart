import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'database_service.dart';
import 'word_model.dart';
import 'phrasal_verbs_data.dart';

enum BalloonPartType {
  verb,       // Ana Fiil (Mor)
  particle1,  // 1. Edat (Turuncu)
  particle2,  // 2. Edat - 3 kelimeliler için (Mavi/Cyan)
}

class _RawBalloonSeed {
  final String text;
  final BalloonPartType type;
  const _RawBalloonSeed(this.text, this.type);
}

class BalloonItem {
  final String id;
  final String text;
  final BalloonPartType type;
  final double baseAngle;

  const BalloonItem({
    required this.id,
    required this.text,
    required this.type,
    required this.baseAngle,
  });
}

// =============================================
// ANA OYUN EKRANI
// =============================================
class FusionReactorGameScreen extends StatefulWidget {
  const FusionReactorGameScreen({super.key});

  @override
  State<FusionReactorGameScreen> createState() => _FusionReactorGameScreenState();
}

class _FusionReactorGameScreenState extends State<FusionReactorGameScreen> with TickerProviderStateMixin {
  final DatabaseService _dbService = DatabaseService();
  final Random _random = Random();

  List<PhrasalVerb> _sessionVerbs = [];
  final Set<String> _addedToPoolInSession = {};

  int _currentStage = 0;
  PhrasalVerb? _currentTarget;
  List<BalloonItem> _activeBalloons = [];

  String? _slotVerb;
  String? _slotParticle1;
  String? _slotParticle2;
  final Set<String> _usedBalloonIds = {};

  bool _isFusing = false;
  bool _fuseSuccess = false;
  bool _isHintUsed = false;
  bool _isGameOver = false;
  
  // SKOR DEĞİŞKENİ
  int _score = 0;

  late AnimationController _continuousController;
  late AnimationController _shockwaveController;

  @override
  void initState() {
    super.initState();
    _continuousController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _shockwaveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _loadSavedScoreAndInitGame();
  }

  @override
  void dispose() {
    _continuousController.dispose();
    _shockwaveController.dispose();
    super.dispose();
  }

  // --- SKOR KAYIT SİSTEMİ ---
  Future<void> _loadSavedScoreAndInitGame() async {
    final prefs = await SharedPreferences.getInstance();
    
    setState(() {
      _score = prefs.getInt('fusion_reactor_score') ?? 0;
      
      _sessionVerbs = PhrasalVerbRepository.getRandomSet(5);
      _addedToPoolInSession.clear();
      _currentStage = 0;
      _isGameOver = false;
      _loadStage();
    });
  }

  Future<void> _saveScoreLocally() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('fusion_reactor_score', _score);
  }
  // --------------------------

  void _initGame() {
    setState(() {
      _sessionVerbs = PhrasalVerbRepository.getRandomSet(5);
      _addedToPoolInSession.clear();
      _currentStage = 0;
      _isGameOver = false;
      _loadStage();
    });
  }

  void _loadStage() {
    _currentTarget = _sessionVerbs[_currentStage];
    _slotVerb = null;
    _slotParticle1 = null;
    _slotParticle2 = null;
    _usedBalloonIds.clear();
    _isFusing = false;
    _fuseSuccess = false;
    _isHintUsed = false;
    _shockwaveController.reset();

    final List<PhrasalVerb> distractors = PhrasalVerbRepository.getDistractors(_currentTarget!, 4);
    final List<_RawBalloonSeed> seeds = [];

    seeds.add(_RawBalloonSeed(_currentTarget!.verb, BalloonPartType.verb));
    seeds.add(_RawBalloonSeed(_currentTarget!.particles[0], BalloonPartType.particle1));
    if (_currentTarget!.totalParts == 3) {
      seeds.add(_RawBalloonSeed(_currentTarget!.particles[1], BalloonPartType.particle2));
    }

    for (int i = 0; i < distractors.length && seeds.length < 8; i++) {
      seeds.add(_RawBalloonSeed(distractors[i].verb, BalloonPartType.verb));
      if (seeds.length < 8) {
        final bool useType2 = _currentTarget!.totalParts == 3 && i.isEven;
        seeds.add(_RawBalloonSeed(
          distractors[i].particles.first,
          useType2 ? BalloonPartType.particle2 : BalloonPartType.particle1,
        ));
      }
    }

    seeds.shuffle(_random);

    _activeBalloons = List<BalloonItem>.generate(seeds.length, (i) {
      return BalloonItem(
        id: 'b_${_currentStage}_$i',
        text: seeds[i].text,
        type: seeds[i].type,
        baseAngle: i * (2 * pi / seeds.length),
      );
    });
  }

  void _onBalloonDropped(BalloonItem item) {
    if (_isFusing || _currentTarget == null) return;

    setState(() {
      _usedBalloonIds.add(item.id);
      if (item.type == BalloonPartType.verb) {
        _slotVerb = item.text;
      } else if (item.type == BalloonPartType.particle1) {
        _slotParticle1 = item.text;
      } else if (item.type == BalloonPartType.particle2) {
        _slotParticle2 = item.text;
      }
    });

    _checkFusionCondition();
  }

  void _useHintAndSolve() {
    if (_isFusing || _currentTarget == null) return;

    setState(() {
      _isHintUsed = true;
      _slotVerb = _currentTarget!.verb;
      _slotParticle1 = _currentTarget!.particles[0];
      if (_currentTarget!.totalParts == 3) {
        _slotParticle2 = _currentTarget!.particles[1];
      }

      for (final b in _activeBalloons) {
        if (b.type == BalloonPartType.verb && b.text == _slotVerb) {
          _usedBalloonIds.add(b.id);
        } else if (b.type == BalloonPartType.particle1 && b.text == _slotParticle1) {
          _usedBalloonIds.add(b.id);
        } else if (b.type == BalloonPartType.particle2 && b.text == _slotParticle2) {
          _usedBalloonIds.add(b.id);
        }
      }
    });

    _checkFusionCondition(fromHint: true);
  }

  void _clearReactorSlots() {
    if (_isFusing) return;
    setState(() {
      _slotVerb = null;
      _slotParticle1 = null;
      _slotParticle2 = null;
      _usedBalloonIds.clear();
    });
  }

  Future<void> _checkFusionCondition({bool fromHint = false}) async {
    if (_currentTarget == null) return;

    final bool needsThree = _currentTarget!.totalParts == 3;
    final bool isReady = _slotVerb != null &&
        _slotParticle1 != null &&
        (!needsThree || _slotParticle2 != null);

    if (!isReady) return;

    final bool isCorrect = _slotVerb == _currentTarget!.verb &&
        _slotParticle1 == _currentTarget!.particles[0] &&
        (!needsThree || _slotParticle2 == _currentTarget!.particles[1]);

    setState(() {
      _isFusing = true;
      _fuseSuccess = isCorrect;
    });

    _shockwaveController.forward(from: 0.0);

    if (isCorrect) {
      if (!fromHint) {
        // GÜNCELLEME: Sadece ipucu kullanılmadığında ve tam olarak +5 puan verir
        setState(() {
          _score += 5;
        });
        _saveScoreLocally(); 
      }

      await Future.delayed(const Duration(milliseconds: 1200));
      if (!mounted) return;

      if (_currentStage < _sessionVerbs.length - 1) {
        setState(() {
          _currentStage++;
          _loadStage();
        });
      } else {
        setState(() => _isGameOver = true);
      }
    } else {
      await Future.delayed(const Duration(milliseconds: 950));
      if (!mounted) return;
      setState(() {
        _isFusing = false;
        _slotVerb = null;
        _slotParticle1 = null;
        _slotParticle2 = null;
        _usedBalloonIds.clear();
      });
    }
  }

  Future<void> _addToPool(PhrasalVerb v) async {
    if (_addedToPoolInSession.contains(v.fullText)) return;

    final newCard = WordCard(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      originalWord: v.fullText,
      translatedWord: v.meaningTr,
      capturedAt: DateTime.now(),
      meanings: [
        WordMeaning(
          partOfSpeech: "idiom",
          partOfSpeechTr: "Phrasal Verb",
          definitionEn: v.meaningEn,
          definitionTr: v.meaningTr,
        )
      ],
    );
    await _dbService.saveWord(newCard);

    if (mounted) {
      setState(() {
        _addedToPoolInSession.add(v.fullText);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('"${v.fullText}" kelime havuzuna eklendi!'),
          backgroundColor: Colors.teal.shade600,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  List<Color> _getBalloonColors(BalloonPartType type) {
    switch (type) {
      case BalloonPartType.verb:
        return const [Color(0xFFE0B0FF), Color(0xFF6A1B9A)];
      case BalloonPartType.particle1:
        return const [Color(0xFFFFCC80), Color(0xFFE65100)];
      case BalloonPartType.particle2:
        return const [Color(0xFF80DEEA), Color(0xFF00838F)];
    }
  }

  String _getBalloonRoleLabel(BalloonPartType type) {
    switch (type) {
      case BalloonPartType.verb:
        return "FİİL";
      case BalloonPartType.particle1:
        return "EDAT 1";
      case BalloonPartType.particle2:
        return "EDAT 2";
    }
  }

  Widget _buildDraggableBalloon(BalloonItem item, double size) {
    final List<Color> colors = _getBalloonColors(item.type);
    final String roleLabel = _getBalloonRoleLabel(item.type);

    final Widget balloonContent = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: colors,
          center: const Alignment(-0.35, -0.35),
          radius: 0.85,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.last.withOpacity(0.55),
            blurRadius: 14,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.45), width: 1.8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            roleLabel,
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                item.text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  shadows: [Shadow(color: Colors.black87, blurRadius: 4, offset: Offset(1, 1))],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    return Draggable<BalloonItem>(
      data: item,
      feedback: Material(
        color: Colors.transparent,
        child: Transform.scale(scale: 1.12, child: balloonContent),
      ),
      childWhenDragging: Opacity(opacity: 0.15, child: balloonContent),
      child: balloonContent,
    );
  }

  Widget _buildReactorCore(double coreSize) {
    final bool needsThree = _currentTarget?.totalParts == 3;

    return DragTarget<BalloonItem>(
      onWillAcceptWithDetails: (details) => !_isFusing,
      onAcceptWithDetails: (details) => _onBalloonDropped(details.data),
      builder: (context, candidateData, rejectedData) {
        final bool isHovered = candidateData.isNotEmpty;

        return GestureDetector(
          onTap: _clearReactorSlots,
          child: SizedBox(
            width: coreSize,
            height: coreSize,
            child: AnimatedBuilder(
              animation: Listenable.merge([_continuousController, _shockwaveController]),
              builder: (context, child) {
                return CustomPaint(
                  painter: ReactorPainter(
                    rotationValue: _continuousController.value,
                    shockwaveValue: _shockwaveController.value,
                    isFusing: _isFusing,
                    fuseSuccess: _fuseSuccess,
                    isHovered: isHovered,
                  ),
                  child: child,
                );
              },
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_slotVerb == null && _slotParticle1 == null && _slotParticle2 == null) ...[
                        const Icon(Icons.blur_circular_rounded, color: Colors.tealAccent, size: 28),
                        const SizedBox(height: 4),
                        const Text(
                          "REAKTÖR",
                          style: TextStyle(
                            color: Colors.white70,
                            letterSpacing: 1.8,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          needsThree ? "3 Parça Sürükle" : "2 Parça Sürükle",
                          style: const TextStyle(color: Colors.tealAccent, fontSize: 10, fontWeight: FontWeight.w600),
                        ),
                      ] else ...[
                        _buildSlotChip(_slotVerb ?? "Fiil ?", const Color(0xFFE0B0FF)),
                        const SizedBox(height: 4),
                        _buildSlotChip(_slotParticle1 ?? "Edat 1 ?", const Color(0xFFFFCC80)),
                        if (needsThree) ...[
                          const SizedBox(height: 4),
                          _buildSlotChip(_slotParticle2 ?? "Edat 2 ?", const Color(0xFF80DEEA)),
                        ],
                      ]
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSlotChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.65),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.8), width: 1.2),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildGameArea() {
    final bool needsThree = _currentTarget?.totalParts == 3;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "ETAP: ${_currentStage + 1}/${_sessionVerbs.length}",
                style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.tealAccent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.tealAccent, width: 1.2),
                ),
                child: Text(
                  "SKOR: $_score",
                  style: const TextStyle(color: Colors.tealAccent, fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),

        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF101426).withOpacity(0.85),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.tealAccent.withOpacity(0.45), width: 1.5),
            boxShadow: [
              BoxShadow(color: Colors.tealAccent.withOpacity(0.08), blurRadius: 16, spreadRadius: 2),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "İSTENEN ANLAM",
                    style: TextStyle(color: Colors.tealAccent, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.8),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: needsThree ? Colors.cyan.withOpacity(0.25) : Colors.purple.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      needsThree ? "3 KELİMELİ" : "2 KELİMELİ",
                      style: TextStyle(
                        color: needsThree ? Colors.cyanAccent : Colors.purpleAccent.shade100,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                _currentTarget?.meaningEn ?? "",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                _currentTarget?.meaningTr ?? "",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade300, fontSize: 13),
              ),
              if (_isHintUsed && _currentTarget != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.amberAccent),
                  ),
                  child: Text(
                    "Cevap: ${_currentTarget!.fullText.toUpperCase()}",
                    style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.w900, fontSize: 13),
                  ),
                ),
              ],
            ],
          ),
        ),

        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double arenaW = constraints.maxWidth;
              final double arenaH = constraints.maxHeight;
              final double minDim = min(arenaW, arenaH);

              final double centerDx = arenaW / 2;
              final double centerDy = arenaH / 2;

              final double coreSize = (minDim * 0.40).clamp(135.0, 175.0);
              final double balloonSize = (minDim * 0.19).clamp(64.0, 78.0);
              final double orbitRadius = (minDim / 2) - (balloonSize / 2) - 12;

              return SizedBox(
                width: arenaW,
                height: arenaH,
                child: AnimatedBuilder(
                  animation: _continuousController,
                  builder: (context, _) {
                    final double phase = _continuousController.value * 2 * pi;

                    return Stack(
                      fit: StackFit.expand,
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          left: centerDx - (coreSize / 2),
                          top: centerDy - (coreSize / 2),
                          width: coreSize,
                          height: coreSize,
                          child: _buildReactorCore(coreSize),
                        ),

                        for (int i = 0; i < _activeBalloons.length; i++)
                          if (!_usedBalloonIds.contains(_activeBalloons[i].id))
                            Builder(
                              builder: (context) {
                                final BalloonItem item = _activeBalloons[i];
                                final double currentAngle = item.baseAngle + sin(phase + i) * 0.08;
                                final double floatOffsetY = cos(phase * 2 + i * 1.3) * 7.0;

                                final double x = centerDx + cos(currentAngle) * orbitRadius - (balloonSize / 2);
                                final double y = centerDy + sin(currentAngle) * orbitRadius - (balloonSize / 2) + floatOffsetY;

                                return Positioned(
                                  left: x,
                                  top: y,
                                  width: balloonSize,
                                  height: balloonSize,
                                  child: _buildDraggableBalloon(item, balloonSize),
                                );
                              },
                            ),

                        Positioned(
                          right: 16,
                          bottom: 12,
                          child: ElevatedButton.icon(
                            onPressed: _isFusing ? null : _useHintAndSolve,
                            icon: const Icon(Icons.lightbulb_rounded, color: Colors.amberAccent, size: 20),
                            label: const Text(
                              "İpucu",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1A1E36).withOpacity(0.9),
                              foregroundColor: Colors.amberAccent,
                              side: const BorderSide(color: Colors.amberAccent, width: 1.2),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 6,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGameOverScreen() {
    return Container(
      color: Colors.black.withOpacity(0.85),
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF181926),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.tealAccent.withOpacity(0.35), width: 1.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_rounded, color: Colors.tealAccent, size: 56),
              const SizedBox(height: 12),
              const Text(
                "REAKSİYON TAMAM!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.tealAccent),
              ),
              const SizedBox(height: 4),
              Text(
                "Toplam Skor: $_score",
                style: const TextStyle(fontSize: 15, color: Colors.white70, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: _sessionVerbs.map((v) {
                      final bool isAdded = _addedToPoolInSession.contains(v.fullText);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      v.fullText,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      v.meaningTr,
                                      style: TextStyle(color: Colors.grey.shade300, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton.icon(
                                onPressed: isAdded ? null : () => _addToPool(v),
                                icon: Icon(
                                  isAdded ? Icons.check_rounded : Icons.add_circle_outline_rounded,
                                  size: 16,
                                ),
                                label: Text(
                                  isAdded ? "Eklendi" : "Havuza Ekle",
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isAdded ? Colors.grey.shade800 : Colors.tealAccent.shade700,
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor: Colors.teal.withOpacity(0.25),
                                  disabledForegroundColor: Colors.tealAccent,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  elevation: 0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _initGame,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text("Yeni Simülasyon", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Phrasal Reaktörü", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (!_isGameOver && (_slotVerb != null || _slotParticle1 != null || _slotParticle2 != null))
            IconButton(
              icon: const Icon(Icons.restart_alt_rounded, color: Colors.orangeAccent),
              tooltip: "Reaktörü Temizle",
              onPressed: _clearReactorSlots,
            ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned.fill(child: StarrySkyBackground()),
          SafeArea(
            child: _isGameOver ? _buildGameOverScreen() : _buildGameArea(),
          ),
        ],
      ),
    );
  }
}

// =============================================
// YILDIZLI GÖKYÜZÜ ÇİZİM MOTORU
// =============================================
class StarrySkyBackground extends StatefulWidget {
  const StarrySkyBackground({super.key});

  @override
  State<StarrySkyBackground> createState() => _StarrySkyBackgroundState();
}

class _StarrySkyBackgroundState extends State<StarrySkyBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 25))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => CustomPaint(
          painter: StarrySkyPainter(_controller.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class StarrySkyPainter extends CustomPainter {
  final double animationValue;

  StarrySkyPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(const Color(0xFF060712), BlendMode.srcOver);

    final Random rng = Random(42);
    final Paint paint = Paint();

    for (int i = 0; i < 120; i++) {
      final double x = rng.nextDouble() * size.width;
      final double startY = rng.nextDouble() * size.height;
      final double speed = rng.nextDouble() * 0.4 + 0.2;
      final double y = (startY + (animationValue * size.height * speed)) % size.height;
      final double radius = rng.nextDouble() * 1.4 + 0.4;

      final double twinkle = (sin((animationValue * 2 * pi * 3) + i) + 1) / 2;
      paint.color = Colors.white.withOpacity(0.25 + (twinkle * 0.55));
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(StarrySkyPainter oldDelegate) => oldDelegate.animationValue != animationValue;
}

// =============================================
// REAKTÖR VE ŞOK DALGASI ÇİZİM MOTORU
// =============================================
class ReactorPainter extends CustomPainter {
  final double rotationValue;
  final double shockwaveValue;
  final bool isFusing;
  final bool fuseSuccess;
  final bool isHovered;

  ReactorPainter({
    required this.rotationValue,
    required this.shockwaveValue,
    required this.isFusing,
    required this.fuseSuccess,
    required this.isHovered,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double baseRadius = size.width * 0.42;

    Color themeColor = Colors.tealAccent;
    if (isFusing) {
      themeColor = fuseSuccess ? Colors.greenAccent : Colors.redAccent;
    } else if (isHovered) {
      themeColor = Colors.cyanAccent;
    }

    final double pulse = sin(rotationValue * 2 * pi * 6) * 4.0;

    final Paint glowPaint = Paint()
      ..color = themeColor.withOpacity(isHovered ? 0.38 : 0.22)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 22);
    canvas.drawCircle(center, baseRadius + pulse, glowPaint);

    final Paint arcPaint = Paint()
      ..color = themeColor.withOpacity(0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final Rect outerArcRect = Rect.fromCircle(center: center, radius: baseRadius * 0.96);
    for (int i = 0; i < 3; i++) {
      final double startAngle = (rotationValue * 2 * pi * 2) + (i * 2 * pi / 3);
      canvas.drawArc(outerArcRect, startAngle, pi / 2.5, false, arcPaint);
    }

    final Rect innerArcRect = Rect.fromCircle(center: center, radius: baseRadius * 0.84);
    arcPaint.color = themeColor.withOpacity(0.4);
    for (int i = 0; i < 2; i++) {
      final double startAngle = -(rotationValue * 2 * pi * 3) + (i * pi);
      canvas.drawArc(innerArcRect, startAngle, pi / 2, false, arcPaint);
    }

    final Paint corePaint = Paint()
      ..color = const Color(0xFF04050C)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, baseRadius * 0.76, corePaint);

    final Paint borderPaint = Paint()
      ..color = themeColor.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = isHovered ? 3.5 : 2.0;
    canvas.drawCircle(center, baseRadius * 0.76, borderPaint);

    if (isFusing && shockwaveValue > 0) {
      final double waveRadius = baseRadius * (0.8 + shockwaveValue * 0.8);
      final Paint wavePaint = Paint()
        ..color = themeColor.withOpacity((1.0 - shockwaveValue).clamp(0.0, 1.0))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.0 * (1.0 - shockwaveValue);
      canvas.drawCircle(center, waveRadius, wavePaint);

      final Paint particlePaint = Paint()
        ..color = themeColor.withOpacity((1.0 - shockwaveValue).clamp(0.0, 1.0))
        ..style = PaintingStyle.fill;

      for (int i = 0; i < 10; i++) {
        final double angle = i * (2 * pi / 10) + (shockwaveValue * pi / 3);
        final double dist = baseRadius * 0.75 + (shockwaveValue * 45);
        canvas.drawCircle(
          center + Offset(cos(angle) * dist, sin(angle) * dist),
          3.5 * (1.0 - shockwaveValue * 0.5),
          particlePaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant ReactorPainter oldDelegate) {
    return oldDelegate.rotationValue != rotationValue ||
        oldDelegate.shockwaveValue != shockwaveValue ||
        oldDelegate.isFusing != isFusing ||
        oldDelegate.isHovered != isHovered;
  }
}