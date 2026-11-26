import 'package:flutter/material.dart';
import '../../../shared/widgets/empty_state_widget.dart';

class DocumentListScreen extends StatelessWidget {
  const DocumentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Documents', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: EmptyStateWidget(
        icon: Icons.upload_file_outlined,
        title: 'No documents uploaded',
        description: 'Upload PDF files to view, extract text, and ask AI questions.',
        buttonText: 'Upload PDF',
        onButtonPressed: () {},
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.upload_file),
        label: const Text('Upload PDF'),
      ),
    );
  }
}
