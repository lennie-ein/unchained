import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote_model.dart';

class QuoteService {
  static const String zenQuotesApiUrl = 'https://zenquotes.io/api/quotes';
  static const String typesFitApiUrl = 'https://type.fit/api/quotes';

  Future<List<Quote>> fetchQuotes() async {
    try {
      final response = await http.get(Uri.parse(typesFitApiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Quote.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load quotes');
      }
    } catch (e) {
      return _getFallbackQuotes();
    }
  }

  Future<Quote> fetchRandomQuote() async {
    try {
      final quotes = await fetchQuotes();
      if (quotes.isNotEmpty) {
        quotes.shuffle();
        return quotes.first;
      }
      return _getFallbackQuotes().first;
    } catch (e) {
      return _getFallbackQuotes().first;
    }
  }

  List<Quote> _getFallbackQuotes() {
    return [
      Quote(
        text: 'Every day is a new beginning. Take a deep breath and start again.',
        author: 'Unknown',
      ),
      Quote(
        text: 'You are stronger than your struggles.',
        author: 'Unknown',
      ),
      Quote(
        text: 'One day at a time. You can do this.',
        author: 'Unknown',
      ),
      Quote(
        text: 'Progress, not perfection.',
        author: 'Unknown',
      ),
      Quote(
        text: 'The only way out is through.',
        author: 'Robert Frost',
      ),
      Quote(
        text: 'Recovery is not a race. You do not have to feel guilty if it takes you longer than you thought.',
        author: 'Unknown',
      ),
      Quote(
        text: 'Fall seven times, stand up eight.',
        author: 'Japanese Proverb',
      ),
      Quote(
        text: 'You are worth the effort it takes to recover.',
        author: 'Unknown',
      ),
      Quote(
        text: 'Courage does not always roar. Sometimes courage is the quiet voice at the end of the day saying, I will try again tomorrow.',
        author: 'Mary Anne Radmacher',
      ),
      Quote(
        text: 'The greatest glory in living lies not in never falling, but in rising every time we fall.',
        author: 'Nelson Mandela',
      ),
    ];
  }
}
