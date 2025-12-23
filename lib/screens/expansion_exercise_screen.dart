import 'package:flutter/material.dart';
import 'dart:async';
import '../theme/app_colors.dart';
import 'reflection_screen.dart';

class ExpansionExerciseScreen extends StatefulWidget {
  const ExpansionExerciseScreen({super.key});

  @override
  State<ExpansionExerciseScreen> createState() => _ExpansionExerciseScreenState();
}

class _ExpansionExerciseScreenState extends State<ExpansionExerciseScreen> with TickerProviderStateMixin {
  int _stage = 0; // 0: Base, 1: Detail, 2: Emotion, 3: Complex
  int _secondsInStage = 0;
  bool _isPlaying = false;
  Timer? _timer;
  
  final List<String> _stages = ['Base', 'Detail', 'Emotion', 'Complex'];

  // Animations
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _startTimer();
      _pulseController.repeat(reverse: true);
    } else {
      _timer?.cancel();
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _secondsInStage++;
        if (_secondsInStage >= 10) {
          _secondsInStage = 0;
          if (_stage < 3) {
            _stage++;
          } else {
            _timer?.cancel();
            _isPlaying = false;
            _navigateToNext();
          }
        }
      });
    });
  }

  void _navigateToNext() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const ReflectionScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  int get _totalTime => _stage * 10 + _secondsInStage;
  String get _formattedTotalTime => '00:${_totalTime.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new),
                    onPressed: () => Navigator.of(context).pop(),
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  Column(
                    children: [
                      Text(
                        'STEP 3 OF 3',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: isDark ? Colors.grey[500] : Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Sentence Expansion',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white.withOpacity(0.9) : Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 48), // Spacer
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    // Goal Pill
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Build expressive range and flexibility',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Instructions
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: isDark ? Colors.grey[300] : Colors.grey[600],
                              height: 1.5,
                            ),
                        children: const [
                          TextSpan(text: 'Start with the sentence below.\n'),
                          TextSpan(
                            text: 'Every 10 seconds',
                            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                          ),
                          TextSpan(text: ', make it more detailed or expressive.'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Sentence Card
                    ScaleTransition(
                      scale: _pulseAnimation,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.1),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.1),
                              blurRadius: 30,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: -10,
                              left: -10,
                              child: Text(
                                '“',
                                style: TextStyle(
                                  fontSize: 64,
                                  height: 1,
                                  color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.1),
                                  fontFamily: 'Serif',
                                ),
                              ),
                            ),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 24.0),
                                child: Text(
                                  'I like technology.',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    height: 1.2,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: -10,
                              right: -10,
                              child: Transform.rotate(
                                angle: 3.14,
                                child: Text(
                                  '“',
                                  style: TextStyle(
                                    fontSize: 64,
                                    height: 1,
                                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.1),
                                    fontFamily: 'Serif',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Progress Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'PROGRESS',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                            letterSpacing: 1.0,
                          ),
                        ),
                        Text(
                          _formattedTotalTime,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Segmented Progress Bar
                    Row(
                      children: List.generate(4, (index) {
                        return Expanded(
                          child: Container(
                            height: 8,
                            margin: EdgeInsets.only(right: index < 3 ? 8.0 : 0),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.grey[800] : Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Stack(
                                children: [
                                  if (index < _stage)
                                    Container(color: AppColors.primary)
                                  else if (index == _stage)
                                    LayoutBuilder(
                                      builder: (context, constraints) {
                                        return Container(
                                          width: constraints.maxWidth * (_secondsInStage / 10),
                                          color: AppColors.primary,
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 8),
                    
                    // Stage Labels
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _stages.map((stage) {
                        return Text(
                          stage.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.grey[600] : Colors.grey[400],
                            letterSpacing: 0.5,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Footer Controls
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
              child: Column(
                children: [
                  AnimatedOpacity(
                    opacity: _isPlaying ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Simple bounce animation simulation
                        Icon(Icons.graphic_eq, color: AppColors.primary, size: 16),
                        const SizedBox(width: 8),
                        const Text(
                          'Listening...',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  GestureDetector(
                    onTap: _togglePlay,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isPlaying ? AppColors.error : AppColors.primary,
                        boxShadow: [
                          BoxShadow(
                            color: (_isPlaying ? AppColors.error : AppColors.primary).withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isPlaying ? Icons.stop : Icons.mic,
                        color: _isPlaying ? Colors.white : AppColors.textLightPrimary,
                        size: 40,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Tap to ${_isPlaying ? 'finish early' : 'start'}',
                    style: TextStyle(
                      color: isDark ? Colors.grey[600] : Colors.grey[400],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
