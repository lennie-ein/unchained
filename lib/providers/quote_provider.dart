import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quote_model.dart';
import '../services/quote_service.dart';

final quoteServiceProvider = Provider<QuoteService>((ref) {
  return QuoteService();
});

final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final quoteService = ref.watch(quoteServiceProvider);
  return await quoteService.fetchQuotes();
});

final randomQuoteProvider = FutureProvider<Quote>((ref) async {
  final quoteService = ref.watch(quoteServiceProvider);
  return await quoteService.fetchRandomQuote();
});

final currentQuoteIndexProvider = StateProvider<int>((ref) => 0);

final currentQuoteProvider = Provider<Quote?>((ref) {
  final quotesAsync = ref.watch(quotesProvider);
  final currentIndex = ref.watch(currentQuoteIndexProvider);

  return quotesAsync.when(
    data: (quotes) {
      if (quotes.isEmpty) return null;
      return quotes[currentIndex % quotes.length];
    },
    loading: () => null,
    error: (_, __) => null,
  );
});
