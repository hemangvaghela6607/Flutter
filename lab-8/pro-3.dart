import 'package:flutter/material.dart';

class SurveyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Survey Form',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SurveyForm(),
    );
  }
}

class SurveyForm extends StatefulWidget {
  @override
  _SurveyFormState createState() => _SurveyFormState();
}

class _SurveyFormState extends State<SurveyForm> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedAgeGroup;
  bool _agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Survey Form'),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Personal Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Age Group',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              Column(
                children: [
                  RadioListTile<String>(
                    title: Text('Under 18'),
                    value: 'Under 18',
                    groupValue: _selectedAgeGroup,
                    onChanged: (value) {
                      setState(() {
                        _selectedAgeGroup = value;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('18-35'),
                    value: '18-35',
                    groupValue: _selectedAgeGroup,
                    onChanged: (value) {
                      setState(() {
                        _selectedAgeGroup = value;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('35-50'),
                    value: '35-50',
                    groupValue: _selectedAgeGroup,
                    onChanged: (value) {
                      setState(() {
                        _selectedAgeGroup = value;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('Over 50'),
                    value: 'Over 50',
                    groupValue: _selectedAgeGroup,
                    onChanged: (value) {
                      setState(() {
                        _selectedAgeGroup = value;
                      });
                    },
                  ),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: _agreedToTerms,
                    onChanged: (bool? value) {
                      setState(() {
                        _agreedToTerms = value ?? false;
                      });
                    },
                  ),
                  Text('I agree to the terms and conditions'),
                ],
              ),
              SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() &&
                        _selectedAgeGroup != null &&
                        _agreedToTerms) {
                      // Submit logic here
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Survey Submitted!')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Please complete the form'),
                        ),
                      );
                    }
                  },
                  child: Text('Submit Survey'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}