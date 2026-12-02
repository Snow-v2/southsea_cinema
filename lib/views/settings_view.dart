import 'package:flutter/material.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final _formKey = GlobalKey<FormState>();

  final _addressController = TextEditingController();
  final _emailController = TextEditingController();
  final _patronNumberController = TextEditingController();

  String _savedAddress = '';
  String _savedEmail = '';
  String _savedPatronNumber = '';
  bool _savedReceiveNews = false;
  bool _receiveNews = false;

  void _cancelChanges() {
    setState(() {
      _addressController.text = _savedAddress;
      _emailController.text = _savedEmail;
      _patronNumberController.text = _savedPatronNumber;
      _receiveNews = _savedReceiveNews;
    });
  }

  void _saveSettings() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _savedAddress = _addressController.text;
      _savedEmail = _emailController.text;
      _savedPatronNumber = _patronNumberController.text;
      _savedReceiveNews = _receiveNews;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved.')),
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    _emailController.dispose();
    _patronNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Settings'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Address', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                hintText: 'Enter your address',
                border: OutlineInputBorder(),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Please enter your address'
                  : null,
            ),
            const SizedBox(height: 20),
            Text(
              'Email address',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'Enter your email address',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your email address';
                }
                if (!value.contains('@') || !value.contains('.')) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Patron number',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _patronNumberController,
              decoration: const InputDecoration(
                hintText: 'Enter your patron number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Preferences',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Receive news by email',
                style: TextStyle(color: Colors.white),
              ),
              value: _receiveNews,
              activeThumbColor: Colors.white,
              activeTrackColor: Colors.blueGrey,
              onChanged: (value) {
                setState(() {
                  _receiveNews = value;
                });
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _cancelChanges,
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _saveSettings,
                    child: const Text('Save Settings'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}