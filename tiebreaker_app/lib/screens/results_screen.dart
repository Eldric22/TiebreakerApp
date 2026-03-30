import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final result = Provider.of<DecisionService>(context).currentResult;


    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('No Data')),
        body: const Center(child: Text('No analysis results found.')),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Analysis Results'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Pros/Cons'),
              Tab(text: 'Comparison'),
              Tab(text: 'SWOT'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Markdown(data: result.prosAndCons),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Markdown(data: result.comparisonTable),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Markdown(data: result.swotAnalysis), // Fixed spelling
            ),
          ],
        ),
      ),
    );
  }
}