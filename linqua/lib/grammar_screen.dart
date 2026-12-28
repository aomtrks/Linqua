import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'grammar_data.dart';
import 'database_service.dart';
import 'word_model.dart';

class GrammarScreen extends StatefulWidget {
  const GrammarScreen({super.key});

  @override
  State<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends State<GrammarScreen> {
  final Set<String> _selectedLevels = {};
  final Set<String> _expandedFolders = {"A1-A2"};
  final Set<String> _expandedTopics = {};

  void _toggleLevelFilter(String levelCode) {
    setState(() {
      if (_selectedLevels.contains(levelCode)) {
        _selectedLevels.remove(levelCode);
      } else {
        _selectedLevels.add(levelCode);
        _expandedFolders.add(levelCode);
      }
    });
  }

  void _resetFilters() {
    setState(() {
      _selectedLevels.clear();
    });
  }

  void _toggleFolder(String levelCode) {
    setState(() {
      if (_expandedFolders.contains(levelCode)) {
        _expandedFolders.remove(levelCode);
      } else {
        _expandedFolders.add(levelCode);
      }
    });
  }

  void _toggleTopic(String topicId) {
    setState(() {
      if (_expandedTopics.contains(topicId)) {
        _expandedTopics.remove(topicId);
      } else {
        _expandedTopics.add(topicId);
      }
    });
  }

  List<GrammarLevelFolder> get _filteredFolders {
    if (_selectedLevels.isEmpty) return kGrammarCurriculum;
    return kGrammarCurriculum
        .where((folder) => _selectedLevels.contains(folder.levelCode))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final folders = _filteredFolders;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F111A) : const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text(
          "Grammar Kütüphanesi",
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.3),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFilterHeader(isDark),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              itemCount: folders.length,
              itemBuilder: (context, index) {
                return _buildLevelFolderCard(folders[index], isDark);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterHeader(bool isDark) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1D2D) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.filter_list_rounded,
                size: 18,
                color: isDark ? Colors.white70 : Colors.grey.shade700,
              ),
              const SizedBox(width: 8),
              Text(
                "SEVİYE FİLTRESİ",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                  color: isDark ? Colors.white70 : Colors.grey.shade700,
                ),
              ),
              const Spacer(),
              if (_selectedLevels.isNotEmpty)
                InkWell(
                  onTap: _resetFilters,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: Row(
                      children: [
                        Icon(Icons.restart_alt_rounded, size: 15, color: Colors.red.shade400),
                        const SizedBox(width: 4),
                        Text(
                          "Filtreyi Sıfırla",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kGrammarCurriculum.map((folder) {
              final bool isSelected = _selectedLevels.contains(folder.levelCode);

              return GestureDetector(
                onTap: () => _toggleLevelFilter(folder.levelCode),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? folder.primaryColor
                        : (isDark ? const Color(0xFF25293E) : Colors.grey.shade100),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? folder.primaryColor
                          : (isDark ? Colors.white12 : Colors.grey.shade300),
                      width: 1.5,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: folder.primaryColor.withOpacity(0.35),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            )
                          ]
                        : [],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isSelected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                        size: 16,
                        color: isSelected
                            ? Colors.white
                            : (isDark ? Colors.white60 : Colors.grey.shade600),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        folder.levelCode,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: isSelected
                              ? Colors.white
                              : (isDark ? Colors.white : Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelFolderCard(GrammarLevelFolder folder, bool isDark) {
    final bool isExpanded = _expandedFolders.contains(folder.levelCode);
    final int totalSubTopics = folder.topics.fold(0, (sum, t) => sum + t.subTopics.length);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181B28) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isExpanded
              ? folder.primaryColor.withOpacity(0.6)
              : (isDark ? Colors.white10 : Colors.grey.shade200),
          width: isExpanded ? 1.8 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.3)
                : folder.primaryColor.withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => _toggleFolder(folder.levelCode),
            borderRadius: BorderRadius.vertical(
              top: const Radius.circular(18),
              bottom: Radius.circular(isExpanded ? 0 : 18),
            ),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [folder.primaryColor, folder.secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  top: const Radius.circular(18),
                  bottom: Radius.circular(isExpanded ? 0 : 18),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      isExpanded ? Icons.folder_open_rounded : Icons.folder_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                folder.levelCode,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                "${folder.topics.length} Ana Ünite • $totalSubTopics Başlık",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          folder.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          folder.subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: folder.topics.map((topic) {
                  return _buildTopicAccordion(topic, folder, isDark);
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopicAccordion(GrammarTopic topic, GrammarLevelFolder folder, bool isDark) {
    final bool isTopicOpen = _expandedTopics.contains(topic.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF212538) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isTopicOpen
              ? folder.primaryColor.withOpacity(0.5)
              : (isDark ? Colors.white10 : Colors.grey.shade200),
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => _toggleTopic(topic.id),
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: folder.primaryColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(topic.icon, color: folder.primaryColor, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          topic.title,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          topic.description,
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? Colors.white60 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: folder.primaryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "${topic.subTopics.length}",
                      style: TextStyle(
                        color: folder.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    isTopicOpen ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                    color: isDark ? Colors.white54 : Colors.grey.shade600,
                  ),
                ],
              ),
            ),
          ),
          if (isTopicOpen)
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF171A29) : Colors.white,
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
              ),
              child: Column(
                children: topic.subTopics.asMap().entries.map((entry) {
                  final int idx = entry.key;
                  final GrammarSubTopic sub = entry.value;

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GrammarArticleScreen(
                            folder: folder,
                            topic: topic,
                            subTopic: sub,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: isDark ? Colors.white10 : Colors.grey.shade100,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: folder.primaryColor.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              "${idx + 1}",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: folder.primaryColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sub.title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  sub.subtitle,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: isDark ? Colors.white54 : Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.menu_book_rounded,
                            size: 18,
                            color: folder.primaryColor,
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 13,
                            color: isDark ? Colors.white38 : Colors.grey.shade400,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// BLOG / MAKALE TARZI GRAMER OKUMA EKRANI (OVERFLOW GİDERİLDİ)
// ============================================================================
class GrammarArticleScreen extends StatefulWidget {
  final GrammarLevelFolder folder;
  final GrammarTopic topic;
  final GrammarSubTopic subTopic;

  const GrammarArticleScreen({
    super.key,
    required this.folder,
    required this.topic,
    required this.subTopic,
  });

  @override
  State<GrammarArticleScreen> createState() => _GrammarArticleScreenState();
}

class _GrammarArticleScreenState extends State<GrammarArticleScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  final DatabaseService _dbService = DatabaseService();
  final Set<String> _savedExamples = {};

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.48);
    await _flutterTts.speak(text);
  }

  Future<void> _saveExampleToPool(GrammarExample ex) async {
    if (_savedExamples.contains(ex.en)) return;

    final card = WordCard(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      originalWord: ex.en,
      translatedWord: ex.tr,
      capturedAt: DateTime.now(),
      meanings: [
        WordMeaning(
          partOfSpeech: "grammar",
          partOfSpeechTr: widget.subTopic.title,
          definitionEn: widget.subTopic.formula,
          definitionTr: (ex.note ?? widget.subTopic.subtitle).replaceAll('**', ''),
        )
      ],
    );

    await _dbService.saveWord(card);
    if (mounted) {
      setState(() => _savedExamples.add(ex.en));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Örnek cümle kelime havuzuna eklendi!"),
          backgroundColor: widget.folder.primaryColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // Metin içindeki **bold** ifadeleri temizleyip kalınlaştıran yardımcı fonksiyon
  Widget _buildFormattedText(String rawText, TextStyle baseStyle, Color highlightColor) {
    if (!rawText.contains('**')) {
      return Text(rawText, style: baseStyle);
    }

    final List<String> parts = rawText.split('**');
    final List<TextSpan> spans = [];

    for (int i = 0; i < parts.length; i++) {
      if (i.isOdd) {
        spans.add(
          TextSpan(
            text: parts[i],
            style: baseStyle.copyWith(
              fontWeight: FontWeight.w900,
              color: highlightColor,
            ),
          ),
        );
      } else {
        spans.add(TextSpan(text: parts[i], style: baseStyle));
      }
    }

    return RichText(text: TextSpan(children: spans));
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final sub = widget.subTopic;
    final color = widget.folder.primaryColor;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0E1018) : const Color(0xFFF6F8FC),
      body: CustomScrollView(
        slivers: [
          // TAŞMA (OVERFLOW) SORUNU ÇÖZÜLMÜŞ SLIVER APP BAR
          SliverAppBar(
            expandedHeight: 230,
            pinned: true,
            backgroundColor: widget.folder.secondaryColor,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [widget.folder.primaryColor, widget.folder.secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 48, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.28),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                widget.folder.levelCode,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.schedule_rounded, color: Colors.white.withOpacity(0.85), size: 14),
                            const SizedBox(width: 4),
                            Text(
                              sub.readingTime,
                              style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Flexible(
                          child: Text(
                            sub.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              height: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          sub.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.88),
                            fontSize: 13,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${widget.folder.title}  ›  ${widget.topic.title}",
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionCard(
                    isDark: isDark,
                    title: "Konu Özeti & Mantığı",
                    icon: Icons.article_rounded,
                    accentColor: color,
                    child: _buildFormattedText(
                      sub.summary,
                      TextStyle(
                        fontSize: 15.5,
                        height: 1.65,
                        color: isDark ? Colors.white.withOpacity(0.88) : const Color(0xFF2D3748),
                      ),
                      isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: color.withOpacity(isDark ? 0.15 : 0.08),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: color.withOpacity(0.45), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.functions_rounded, color: color, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              "YAPI FORMÜLÜ",
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.w900,
                                fontSize: 12,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          sub.formula,
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w900,
                            fontFamily: 'monospace',
                            height: 1.45,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionCard(
                    isDark: isDark,
                    title: "Temel Kurallar ve Kullanım",
                    icon: Icons.verified_rounded,
                    accentColor: color,
                    child: Column(
                      children: sub.keyRules.map((rule) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 6),
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildFormattedText(
                                  rule,
                                  TextStyle(
                                    fontSize: 14.5,
                                    height: 1.5,
                                    color: isDark ? Colors.white70 : Colors.black87,
                                  ),
                                  color,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(isDark ? 0.12 : 0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.amber.shade600, width: 1.2),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lightbulb_rounded, color: Colors.amber.shade700, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildFormattedText(
                            sub.proTip,
                            TextStyle(
                              fontSize: 13.5,
                              height: 1.5,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.amber.shade100 : Colors.brown.shade900,
                            ),
                            isDark ? Colors.amberAccent : Colors.deepOrange.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Icon(Icons.format_quote_rounded, color: color, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        "Örnek Cümleler (${sub.examples.length})",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...sub.examples.map((ex) => _buildExampleCard(ex, color, isDark)),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required bool isDark,
    required String title,
    required IconData icon,
    required Color accentColor,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181B28) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: accentColor, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _buildExampleCard(GrammarExample ex, Color accentColor, bool isDark) {
    final bool isSaved = _savedExamples.contains(ex.en);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181B28) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
          width: 1.0,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 5,
                color: accentColor,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              ex.en,
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: Icon(Icons.volume_up_rounded, color: accentColor, size: 22),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () => _speak(ex.en),
                            tooltip: "Dinle",
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        ex.tr,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white70 : Colors.grey.shade700,
                        ),
                      ),
                      if (ex.note != null) ...[
                        const SizedBox(height: 8),
                        _buildFormattedText(
                          "• ${ex.note!}",
                          TextStyle(
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                            color: accentColor,
                            fontWeight: FontWeight.w600,
                          ),
                          accentColor,
                        ),
                      ],
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: isSaved ? null : () => _saveExampleToPool(ex),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: isSaved
                                  ? Colors.grey.withOpacity(0.2)
                                  : accentColor.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isSaved ? Icons.check_rounded : Icons.add_task_rounded,
                                  size: 14,
                                  color: isSaved ? Colors.grey : accentColor,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  isSaved ? "Havuza Eklendi" : "Cümleyi Havuza Ekle",
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.bold,
                                    color: isSaved ? Colors.grey : accentColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}