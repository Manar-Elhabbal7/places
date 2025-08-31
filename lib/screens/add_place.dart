import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:places/models/place.dart';
import 'package:places/widgets/image_input.dart';
import 'package:places/widgets/location_input.dart';

class AddPlace extends StatefulWidget {
  const AddPlace({super.key, required this.onAddPlace});
  final void Function(Place place) onAddPlace;

  @override
  State<AddPlace> createState() => _AddPlaceState();
}

class _AddPlaceState extends State<AddPlace> {
  final _titleController = TextEditingController();
  File? _pickedImageFile;
  Uint8List? _pickedImageBytes;
  PlaceLocation? _pickedLocation; 

  void _savePlace() {
    final enteredTitle = _titleController.text;

    if (enteredTitle.isEmpty ||
        (_pickedImageFile == null && _pickedImageBytes == null) ||
        _pickedLocation == null) {
      return;
    }

    final newPlace = Place(
      title: enteredTitle,
      imageFile: _pickedImageFile,
      imageBytes: _pickedImageBytes,
      location: _pickedLocation!, id: '', 
    );

    widget.onAddPlace(newPlace);
    Navigator.of(context).pop();
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add a New Place'),
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            TextField(
              controller: _titleController,
              style: TextStyle(color: theme.colorScheme.onBackground),
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: theme.colorScheme.onBackground),
                filled: true,
                fillColor: theme.colorScheme.surface.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ImageInput(
                onPickImage: (file, bytes) {
                  setState(() {
                    _pickedImageFile = file;
                    _pickedImageBytes = bytes;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),

            
            LocationInput(
              onSelectLocation: (location) {
                setState(() {
                  _pickedLocation = location;
                });
              },
            ),
            const SizedBox(height: 20),

            
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: _savePlace,
              icon: const Icon(Icons.add),
              label: const Text('Add Place'),
            ),
          ],
        ),
      ),
    );
  }
}
