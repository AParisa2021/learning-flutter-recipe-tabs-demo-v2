import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:recipe_tabs_demo/models/recipe_draft.dart';

class RecipePhotoTab extends StatefulWidget {
  final RecipeDraft draft;

  const RecipePhotoTab({super.key, required this.draft});

  @override
  State<RecipePhotoTab> createState() => _RecipePhotoTabState();
}

class _RecipePhotoTabState extends State<RecipePhotoTab> {
  bool _isPickingImage = false;

  Future<void> pickImage() async {
    if (_isPickingImage) return;

    _isPickingImage = true;

    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        setState(() {
          widget.draft.photoPath = image.path;
          print("IMAGE PATH: ${image.path}");
        });
      }
    } finally {
      _isPickingImage = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),

        widget.draft.photoPath.isNotEmpty
            ? Image.file(
                File(widget.draft.photoPath),
                height: 200,
              )
            : const Icon(Icons.image, size: 100),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: pickImage,
          child: const Text("Bild auswählen"),
        ),
      ],
    );
  }
}

