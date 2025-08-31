import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:places/models/place.dart';
import 'package:path_provider/path_provider.dart' as syspaths;
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart' as sql;

Future <sql.Database> _getdb() async {
    final db = await sql.openDatabase(
      path.join(
        await syspaths.getApplicationDocumentsDirectory().then(
          (value) => value.path,
        ),
        'places.db',
      ),
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE user_places(id TEXT PRIMARY KEY, title TEXT, image TEXT, lat REAL, lng REAL, address TEXT)',
        );
      },
    );
    return db;
  }

class UserPlacesNotifier extends StateNotifier<List<Place>> {
  UserPlacesNotifier() : super([]);

  Future<void> loadPlaces() async {
    final db = await _getdb();
    final data = await db.query('user_places');
    final places = data
        .map(
          (place) => Place(
            id: place['id'] as String,
            title: place['title'] as String,
            imageFile: File(place['image'] as String),
            location: PlaceLocation(
              latitude: place['lat'] as double,
              longitude: place['lng'] as double,
              address: place['address'] as String,
            ),
          ),
        ).toList();
    state = places;
  }

  Future<void> addPlace(
    String title,
    File image,
    PlaceLocation location,
  ) async {
    final Directory appDir = await syspaths.getApplicationDocumentsDirectory();
    final fileName = path.basename(image.path);

    final copiedImage = await image.copy(path.join(appDir.path, fileName));

    final newPlace = Place(
      id: DateTime.now().toString(),
      title: title,
      imageFile: copiedImage,
      location: location,
    );

    final db = await _getdb();
    db.insert('user_places', {
      'id': newPlace.id,
      'title': newPlace.title,
      'image': newPlace.imageFile!.path,
      'lat': newPlace.location.latitude,
      'lng': newPlace.location.longitude,
      'address': newPlace.location.address,
    });

    state = [newPlace, ...state];
  }
}

final userPlacesProvider =
    StateNotifierProvider<UserPlacesNotifier, List<Place>>(
      (ref) => UserPlacesNotifier(),
    );
