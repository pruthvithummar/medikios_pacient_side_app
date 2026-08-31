import 'package:flutter/material.dart';

class VoiceCaptureScreen extends StatefulWidget {
  const VoiceCaptureScreen({super.key});

  @override
  State<VoiceCaptureScreen> createState() => _VoiceCaptureScreenState();
}

class _VoiceCaptureScreenState extends State<VoiceCaptureScreen> {
  final String _transcript = "I have had chest pain since yesterday morning...";
  bool _isListening = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Step 2 of 6', style: TextStyle(fontSize: 18)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Tell us what's bothering you",
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Listening... tap to edit',
              style: TextStyle(fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.blue.shade200, width: 2),
              ),
              child: Text(
                _transcript,
                style: const TextStyle(fontSize: 24, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(height: 48),
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _isListening = !_isListening),
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: _isListening ? Colors.red.shade50 : Colors.blue.shade50,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _isListening ? Colors.red : Colors.blue,
                          width: 4,
                        ),
                      ),
                      child: Icon(
                        _isListening ? Icons.mic : Icons.mic_none,
                        size: 80,
                        color: _isListening ? Colors.red : Colors.blue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isListening ? 'Speak now, or tap a chip below' : 'Tap to start speaking',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 12,
              children: [
                ChoiceChip(
                  label: const Text('Fever', style: TextStyle(fontSize: 18)),
                  selected: false,
                  onSelected: (val) {},
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                ChoiceChip(
                  label: const Text('Headache', style: TextStyle(fontSize: 18)),
                  selected: false,
                  onSelected: (val) {},
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                ChoiceChip(
                  label: const Text('Other', style: TextStyle(fontSize: 18)),
                  selected: false,
                  onSelected: (val) {},
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/document-scanner'),
                    child: const Text('Skip', style: TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/document-scanner'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Next question'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
