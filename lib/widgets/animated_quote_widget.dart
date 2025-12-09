import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quote_model.dart';
import '../providers/quote_provider.dart';
import 'quote_card.dart';

class AnimatedQuoteWidget extends ConsumerStatefulWidget {
  final Duration duration;

  const AnimatedQuoteWidget({
    super.key,
    this.duration = const Duration(seconds: 10),
  });

  @override
  ConsumerState<AnimatedQuoteWidget> createState() => _AnimatedQuoteWidgetState();
}

class _AnimatedQuoteWidgetState extends ConsumerState<AnimatedQuoteWidget> {
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(widget.duration, (timer) {
      setState(() {
        _currentIndex++;
      });
      ref.read(currentQuoteIndexProvider.notifier).state = _currentIndex;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _nextQuote() {
    setState(() {
      _currentIndex++;
    });
    ref.read(currentQuoteIndexProvider.notifier).state = _currentIndex;
    _timer?.cancel();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final quotesAsync = ref.watch(quotesProvider);

    return quotesAsync.when(
      data: (quotes) {
        if (quotes.isEmpty) {
          return const SizedBox();
        }

        final currentQuote = quotes[_currentIndex % quotes.length];

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.0, 0.1),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: QuoteCard(
            key: ValueKey<int>(_currentIndex),
            quote: currentQuote,
            onRefresh: _nextQuote,
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => QuoteCard(
        quote: Quote(
          text: 'Every day is a new beginning. Take a deep breath and start again.',
          author: 'Unknown',
        ),
        onRefresh: _nextQuote,
      ),
    );
  }
}
