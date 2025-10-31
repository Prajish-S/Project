
import 'package:flutter/material.dart';


class GovernmentScheme {
  final String name;
  final String description;

  GovernmentScheme({required this.name, required this.description});
}

class SchemeResultsScreen extends StatelessWidget {
  SchemeResultsScreen({super.key});


  final List<GovernmentScheme> _eligibleSchemes = [
    GovernmentScheme(
      name: 'Pradhan Mantri Jan Dhan Yojana',
      description: 'National Mission for Financial Inclusion to ensure access to financial services.',
    ),
    GovernmentScheme(
      name: 'Atal Pension Yojana',
      description: 'A pension scheme for citizens of India focused on the unorganised sector workers.',
    ),
    GovernmentScheme(
      name: 'Mudra Yojana',
      description: 'Provides loans up to 10 lakh to the non-corporate, non-farm small/micro enterprises.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eligible Schemes'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _eligibleSchemes.length,
                itemBuilder: (context, index) {
                  final scheme = _eligibleSchemes[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(scheme.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text(scheme.description, style: TextStyle(fontSize: 14, color: Colors.grey[700])),
                          const SizedBox(height: 16),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: const Text('Apply Now'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.picture_as_pdf),
          label: const Text('Download PDF Summary'),
          onPressed: () => _showFeatureComingSoon(context),
          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          icon: const Icon(Icons.volume_up),
          label: const Text('Listen to Audio Summary'),
          onPressed: () => _showFeatureComingSoon(context),
           style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
         const SizedBox(height: 10),
        ElevatedButton.icon(
          icon: const Icon(Icons.location_on),
          label: const Text('Find Nearest CSC Center'),
          onPressed: () => _showFeatureComingSoon(context),
           style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
        ),
      ],
    );
  }

  void _showFeatureComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('This feature is coming soon!')),
    );
  }
}
