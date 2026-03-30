import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/decision_result.dart';

class DecisionService extends ChangeNotifier {
  DecisionResult? currentResult;
  bool isLoading = false;
  String? errorMessage;


  final String _apiKey = '';

  Future<void> analyzeDecision(String decisionPrompt) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {

      final model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: _apiKey,
      );

      final prompt = '''
        Analyze the following decision: "$decisionPrompt".
        Please provide exactly 3 sections using markdown headers:
        
        ### Pros and Cons
        Provide a detailed list of pros and cons.
        
        ### Comparison Table
        Provide a markdown table comparing the main alternatives.
        
        ### SWOT Analysis
        Provide a SWOT (Strengths, Weaknesses, Opportunities, Threats) analysis.
        
        Do not include any introductory or concluding text. Only provide the sections with the ### headers.
      ''';

      final response = await model.generateContent([Content.text(prompt)]);

      if (response.text != null) {
        currentResult = _parseResponse(response.text!, decisionPrompt);
      } else {
        errorMessage = 'The AI returned an empty response.';
      }

    } catch (e) {
      errorMessage = 'Failed to analyze decision: $e';
      if (kDebugMode) print(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  DecisionResult _parseResponse(String text, String decision) {

    final parts = text.split('###');

    return DecisionResult(
      decision: decision,

      prosAndCons: parts.length > 1 ? parts[1].trim() : text,
      comparisonTable: parts.length > 2 ? parts[2].trim() : "No table provided.",
      swotAnalysis: parts.length > 3 ? parts[3].trim() : "No SWOT analysis provided.",
    );
  }
}