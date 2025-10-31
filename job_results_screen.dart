
import 'package:flutter/material.dart';


class JobOpening {
  final String title;
  final String company;
  final String location;

  JobOpening({required this.title, required this.company, required this.location});
}

class JobResultsScreen extends StatelessWidget {
  JobResultsScreen({super.key});


  final List<JobOpening> _jobOpenings = [
    JobOpening(
      title: 'Electrician',
      company: 'Sparky Services Inc.',
      location: 'Coimbatore',
    ),
    JobOpening(
      title: 'Tailor',
      company: 'Stitch Perfect',
      location: 'Tiruppur',
    ),
    JobOpening(
      title: 'Welder',
      company: 'MetalWorks Ltd.',
      location: 'Chennai',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Jobs'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _jobOpenings.length,
        itemBuilder: (context, index) {
          final job = _jobOpenings[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(job.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(job.company, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey[800])),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(job.location, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('View Details'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
