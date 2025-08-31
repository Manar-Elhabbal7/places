import 'dart:io';
import 'dart:typed_data';
import 'package:uuid/uuid.dart';

class PlaceLocation {
  final double latitude;
  final double longitude;
  final String address;

  const PlaceLocation({
    required this.latitude,
    required this.longitude, 
    required this.address,
  });
}

class Place {
  final String id;
  final String title;
  final File? imageFile;
  final Uint8List? imageBytes;
  final PlaceLocation location;

  Place({
    required this.title,
    this.imageFile,
    this.imageBytes,
    required this.location, required String id,
  }) : id = const Uuid().v4();  
}
