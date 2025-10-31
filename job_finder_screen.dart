import 'package:flutter/material.dart';
import 'package:people_assist/screens/job_results_screen.dart';

class JobFinderScreen extends StatefulWidget {
  const JobFinderScreen({super.key});

  @override
  State<JobFinderScreen> createState() => _JobFinderScreenState();
}

class _JobFinderScreenState extends State<JobFinderScreen> {
  final _formKey = GlobalKey<FormState>();


  String? _experienceLevel;
  String? _workType;
  bool _willingToTravel = false;

  final List<String> _experienceLevels = ['Fresher', '1-2 Years', '3-5 Years', '5+ Years'];
  final List<String> _workTypes = ['Full-time', 'Part-time', 'Contract'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Finder'),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle('Your Skills & Preferences'),
              _buildTextFormField(label: 'Skill / Trade (e.g., Tailor, Electrician)'),
              const SizedBox(height: 16),
              _buildTextFormField(label: 'Location (Pincode or Area)'),
              const SizedBox(height: 16),
              _buildDropdown(_experienceLevel, _experienceLevels, 'Experience Level', (val) => setState(() => _experienceLevel = val)),
              const SizedBox(height: 16),
              _buildDropdown(_workType, _workTypes, 'Preferred Work Type', (val) => setState(() => _workType = val)),
              const SizedBox(height: 24),

              _buildSectionTitle('Additional Details'),
              _buildSwitch('Willing to Travel?', _willingToTravel, (val) => setState(() => _willingToTravel = val)),
              const SizedBox(height: 16),
              _buildTextFormField(label: 'Age (Optional)', keyboardType: TextInputType.number, isRequired: false),
              const SizedBox(height: 16),
              _buildTextFormField(label: 'Mobile Number (Optional)', keyboardType: TextInputType.phone, isRequired: false),
              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => JobResultsScreen()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Find Jobs', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
      ),
    );
  }

  Widget _buildTextFormField({required String label, TextInputType keyboardType = TextInputType.text, bool isRequired = true}) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[100],
      ),
      keyboardType: keyboardType,
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return 'Please enter $label';
        }
        return null;
      },
    );
  }

  Widget _buildDropdown(String? value, List<String> items, String label, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[100],
      ),
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (value) => value == null ? 'Please select a $label' : null,
    );
  }

  Widget _buildSwitch(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
      secondary: Icon(value ? Icons.check_circle : Icons.radio_button_unchecked, color: Theme.of(context).primaryColor),
      contentPadding: EdgeInsets.zero,
    );
  }
}