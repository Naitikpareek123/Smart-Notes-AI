import 'package:flutter/material.dart';
import '../../../shared/widgets/empty_state_widget.dart';

class NotesListScreen extends StatelessWidget {
  const NotesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: EmptyStateWidget(
        icon: Icons.note_alt_outlined,
        title: 'No notes yet',
        description: 'Create your first note or organize your thoughts with folders and tags.',
        buttonText: 'Create Note',
        onButtonPressed: () {},
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
