import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/first_aid_data.dart';
import '../utils/app_localizations.dart';
import '../services/saved_topics_service.dart';
import '../services/tts_service.dart';

class DetailPage extends StatefulWidget {
  final FirstAidTopic topic;

  const DetailPage({super.key, required this.topic});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _isSaved = false;
  final TTSService _ttsService = TTSService();
  bool _isPlaying = false;
  int _currentPlayingStep = -1; // -1 means overview/title, >0 means step index

  @override
  void initState() {
    super.initState();
    _checkIfSaved();
    _setupTts();
  }

  void _setupTts() {
    _ttsService.onStart = null;
    _ttsService.onCompletion = null;
    _ttsService.onStop = () {
      if (mounted) {
        setState(() {
          _isPlaying = false;
          _currentPlayingStep = -1;
        });
      }
    };
  }

  Future<void> _playInstructions() async {
    if (_isPlaying) {
      await _ttsService.stop();
      return;
    }

    // Set language based on current app locale
    String langCode = Localizations.localeOf(context).languageCode;
    await _ttsService.setLanguage(langCode);

    setState(() => _isPlaying = true);

    // Read Title and Overview
    setState(() => _currentPlayingStep = -1);
    await _ttsService
        .speak("${widget.topic.title}. Overview. ${widget.topic.description}");

    // Read Steps
    for (int i = 0; i < widget.topic.steps.length; i++) {
      if (!mounted || !_isPlaying) break; // Stop was pressed or unmounted
      setState(() => _currentPlayingStep = i);
      await _ttsService.speak("Step ${i + 1}. ${widget.topic.steps[i]}");
    }

    // Wait slightly after finishing before resetting UI completely (if not stopped manually)
    if (_isPlaying && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() {
          _isPlaying = false;
          _currentPlayingStep = -1;
        });
      }
    }
  }

  @override
  void dispose() {
    _ttsService.stop();
    super.dispose();
  }

  Future<void> _checkIfSaved() async {
    final isSaved = await SavedTopicsService.isTopicSaved(widget.topic.title);
    if (mounted) {
      setState(() {
        _isSaved = isSaved;
      });
    }
  }

  Future<void> _toggleSave() async {
    if (_isSaved) {
      await SavedTopicsService.removeTopic(widget.topic.title);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                AppLocalizations.of(context).translate('removed_from_saved')),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } else {
      await SavedTopicsService.saveTopic(widget.topic);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(AppLocalizations.of(context).translate('added_to_saved')),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
      }
    }
    setState(() {
      _isSaved = !_isSaved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            floating: false,
            pinned: true,
            stretch: true,
            backgroundColor: isDarkMode
                ? const Color(0xFF0F172A)
                : Theme.of(context).colorScheme.primary,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new,
                      color: Colors.white, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      _isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_outline_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                    onPressed: _toggleSave,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.blurBackground
              ],
              titlePadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              title: Text(
                widget.topic.title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    fontSize: 22,
                    shadows: [
                      const Shadow(
                          color: Colors.black54,
                          blurRadius: 15,
                          offset: Offset(0, 5))
                    ]),
              ),
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    widget.topic.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: const Icon(Icons.health_and_safety,
                          size: 80, color: Colors.white38),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Play Instructions Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: _isPlaying
                                ? Colors.redAccent
                                : Theme.of(context).colorScheme.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16))),
                        icon: Icon(
                            _isPlaying
                                ? Icons.stop_circle
                                : Icons.play_circle_fill,
                            size: 28),
                        label: Text(
                            _isPlaying
                                ? "Stop Instructions"
                                : "Play Instructions",
                            style: GoogleFonts.poppins(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        onPressed: _playInstructions,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Speed Control
                    Row(
                      children: [
                        Icon(Icons.speed, 
                            color: isDarkMode ? Colors.white70 : Colors.black54, 
                            size: 20),
                        const SizedBox(width: 8),
                        Text(
                          "Speed: ${_ttsService.currentRate.toStringAsFixed(1)}x",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode ? Colors.white70 : Colors.black87,
                          ),
                        ),
                        Expanded(
                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: Theme.of(context).colorScheme.primary,
                              inactiveTrackColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                              thumbColor: Theme.of(context).colorScheme.primary,
                              overlayColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                              trackHeight: 4.0,
                            ),
                            child: Slider(
                              value: _ttsService.currentRate,
                              min: 0.1,
                              max: 1.0,
                              divisions: 9, // 0.1, 0.2, ... 1.0
                              onChanged: (value) async {
                                await _ttsService.setSpeechRate(value);
                                setState(() {}); // Update the UI with new rate
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Description Card
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color:
                            isDarkMode ? const Color(0xFF1E293B) : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withOpacity(isDarkMode ? 0.3 : 0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primary
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.info_rounded,
                                    color:
                                        Theme.of(context).colorScheme.primary),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Overview",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF1E293B),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            widget.topic.description,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              height: 1.6,
                              color:
                                  isDarkMode ? Colors.white70 : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Steps Header
                    Row(children: [
                      Text(
                        AppLocalizations.of(context)
                            .translate('steps_to_follow'),
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: isDarkMode
                              ? Colors.white
                              : const Color(0xFF1E293B),
                        ),
                      ),
                      const Spacer(),
                      if (_isPlaying)
                        const Icon(Icons.record_voice_over,
                            color: Colors.redAccent)
                    ]),
                    const SizedBox(height: 30),

                    // Modern Timeline Steps
                    ...widget.topic.steps.asMap().entries.map((entry) {
                      int idx = entry.key + 1;
                      String step = entry.value;
                      bool isLast = entry.key == widget.topic.steps.length - 1;

                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors:
                                          _currentPlayingStep == entry.key &&
                                                  _isPlaying
                                              ? [
                                                  Colors.redAccent,
                                                  Colors.orangeAccent
                                                ]
                                              : isDarkMode
                                                  ? [
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                      Colors.tealAccent.shade700
                                                    ]
                                                  : [
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                      const Color(0xFF00B4DB)
                                                    ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withOpacity(0.4),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    "$idx",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                                if (!isLast)
                                  Expanded(
                                    child: Container(
                                      width: 2,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                  )
                                else
                                  const SizedBox(height: 24),
                              ],
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 30),
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    border: _currentPlayingStep == entry.key &&
                                            _isPlaying
                                        ? Border.all(
                                            color: Colors.redAccent, width: 2)
                                        : null,
                                    color: isDarkMode
                                        ? const Color(0xFF1E293B)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _currentPlayingStep ==
                                                    entry.key &&
                                                _isPlaying
                                            ? Colors.redAccent.withOpacity(0.3)
                                            : Colors.black.withOpacity(0.03),
                                        blurRadius: 15,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    step,
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      height: 1.6,
                                      fontWeight: FontWeight.w500,
                                      color: isDarkMode
                                          ? Colors.white.withOpacity(0.9)
                                          : const Color(0xFF334155),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
