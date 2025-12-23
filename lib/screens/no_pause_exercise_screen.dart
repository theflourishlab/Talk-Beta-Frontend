import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../theme/app_colors.dart';
import 'clarity_exercise_screen.dart';

class NoPauseExerciseScreen extends StatefulWidget {
  const NoPauseExerciseScreen({super.key});

  @override
  State<NoPauseExerciseScreen> createState() => _NoPauseExerciseScreenState();
}

class _NoPauseExerciseScreenState extends State<NoPauseExerciseScreen> with TickerProviderStateMixin {
  static const int _totalSeconds = 60;
  int _secondsRemaining = _totalSeconds;
  Timer? _timer;
  bool _isPlaying = false;
  bool _showTooltip = false;

  // Visualizer Animations
  late List<AnimationController> _visualizerControllers;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _visualizerControllers = List.generate(5, (index) {
      return AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 600 + _random.nextInt(400)),
      );
    });
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _startTimer();
      for (var controller in _visualizerControllers) {
        controller.repeat(reverse: true);
      }
    } else {
      _timer?.cancel();
      for (var controller in _visualizerControllers) {
        controller.stop();
        controller.reset();
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _timer?.cancel();
          _isPlaying = false;
          _navigateToNext();
        }
      });
    });
  }

  void _navigateToNext() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const ClarityExerciseScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in _visualizerControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  String get _formattedTime {
    int m = _secondsRemaining ~/ 60;
    int s = _secondsRemaining % 60;
    return '0$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.of(context).pop(),
                        color: isDark ? Colors.white : Colors.black,
                      ),
                      Column(
                        children: [
                          Text(
                            'STEP 1 OF 3',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                              color: isDark ? Colors.grey[500] : Colors.grey[400],
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'No-Pause Flow',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white.withOpacity(0.9) : Colors.black,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.info_outline),
                        onPressed: () => setState(() => _showTooltip = !_showTooltip),
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ],
                  ),
                ),

                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          'Train continuous speech without stopping.',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                height: 1.1,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Speak continuously for 60 seconds. Do not stop, restart, or apologize. Flow matters more than correctness.',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: isDark ? Colors.grey[400] : Colors.grey[600],
                                height: 1.5,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),

                        AspectRatio(
                          aspectRatio: 4 / 3,
                          child: Container(
                            width: double.infinity,
                            // aspectRatio: 4 / 3, // Removed undefined parameter
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/no_pause_prompt.jpg'),
                              fit: BoxFit.cover,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.9),
                                      Colors.black.withOpacity(0.4),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(24.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: const [
                                        Icon(Icons.light_mode, color: AppColors.primary, size: 18),
                                        SizedBox(width: 6),
                                        Text(
                                          'TODAY\'S PROMPT',
                                          style: TextStyle(
                                            color: AppColors.primary,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 1.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'Describe your day so far',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        height: 1.1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        ),
                        const SizedBox(height: 40),

                        // Timer
                        Text(
                          _formattedTime,
                          style: TextStyle(
                            fontSize: 64,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -2,
                            color: _secondsRemaining <= 10 ? AppColors.error : (isDark ? Colors.white : Colors.black),
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        Text(
                          'REMAINING',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            color: isDark ? Colors.grey[500] : Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Visualizer
                        SizedBox(
                          height: 48,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: List.generate(5, (index) {
                              return AnimatedBuilder(
                                animation: _visualizerControllers[index],
                                builder: (context, child) {
                                  double heightPercent = _isPlaying 
                                      ? 0.2 + (_visualizerControllers[index].value * 0.6) 
                                      : 0.2;
                                  return Container(
                                    width: 6,
                                    height: 48 * heightPercent,
                                    margin: const EdgeInsets.symmetric(horizontal: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  );
                                },
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),

                // Footer
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Theme.of(context).scaffoldBackgroundColor,
                        Theme.of(context).scaffoldBackgroundColor.withOpacity(0.0),
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 64,
                        child: ElevatedButton(
                          onPressed: _togglePlay,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isPlaying ? AppColors.error : AppColors.primary,
                            foregroundColor: _isPlaying ? Colors.white : AppColors.textLightPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 8,
                            shadowColor: (_isPlaying ? AppColors.error : AppColors.primary).withOpacity(0.4),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(_isPlaying ? Icons.stop : Icons.mic, size: 28),
                              const SizedBox(width: 12),
                              Text(
                                _isPlaying ? 'Stop Speaking' : 'Start Speaking',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Audio is processed locally for privacy.',
                        style: TextStyle(
                          color: isDark ? Colors.grey[600] : Colors.grey[400],
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Tooltip Overlay
          if (_showTooltip)
            Positioned(
              top: 100,
              right: 16,
              child: Container(
                width: 250,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Text(
                  'Tip: Don\'t worry about making sense. Just keep the sound coming. It trains your brain to bypass the internal editor.',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
