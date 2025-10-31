
import 'package:flutter/material.dart';
import 'package:people_assist/screens/scheme_results_screen.dart';

class SchemeFinderScreen extends StatefulWidget {
  const SchemeFinderScreen({super.key});

  @override
  State<SchemeFinderScreen> createState() => _SchemeFinderScreenState();
}

class _SchemeFinderScreenState extends State<SchemeFinderScreen> {
  final _formKey = GlobalKey<FormState>();


  String? _gender;
  String? _educationLevel;
  String? _casteCategory;
  bool _hasDisability = false;
  bool _isWidow = false;
  bool _isSenior = false;
  bool _isOrphan = false;

  final List<String> _genders = ['Male', 'Female', 'Others'];
  final List<String> _educationLevels = ['10th Pass', '12th Pass', 'Graduate', 'Post-Graduate'];
  final List<String> _casteCategories = ['SC', 'ST', 'OBC', 'General'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scheme Finder'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionTitle('Personal Details'),
              _buildTextFormField(label: 'Age', keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              _buildDropdown(_gender, _genders, 'Gender', (val) => setState(() => _gender = val)),
              const SizedBox(height: 16),
               _buildTextFormField(label: 'State (e.g., Tamil Nadu)'),
              const SizedBox(height: 16),
              _buildTextFormField(label: 'District (e.g., Coimbatore)'),
              const SizedBox(height: 24),

              _buildSectionTitle('Socio-Economic Details'),
              _buildDropdown(_educationLevel, _educationLevels, 'Education Level', (val) => setState(() => _educationLevel = val)),
              const SizedBox(height: 16),
              _buildTextFormField(label: 'Annual Income (e.g., 50000)', keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              _buildDropdown(_casteCategory, _casteCategories, 'Caste Category', (val) => setState(() => _casteCategory = val)),
              const SizedBox(height: 24),

              _buildSectionTitle('Special Categories'),
              _buildSwitch('Disability Status', _hasDisability, (val) => setState(() => _hasDisability = val)),
              _buildCheckbox('Widow', _isWidow, (val) => setState(() => _isWidow = val!)),
              _buildCheckbox('Senior Citizen', _isSenior, (val) => setState(() => _isSenior = val!)),
              _buildCheckbox('Orphan', _isOrphan, (val) => setState(() => _isOrphan = val!)),
              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SchemeResultsScreen()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Find Eligible Schemes', style: TextStyle(fontSize: 16)),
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

  Widget _buildTextFormField({required String label, TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[100],
      ),
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) {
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

  Widget _buildCheckbox(String title, bool value, ValueChanged<bool?> onChanged) {
    return CheckboxListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}
