import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:places/models/place.dart';
import 'package:places/providers/user_places.dart';
import 'package:places/screens/add_place.dart';
import 'package:places/widgets/places_list.dart';

class PlacesScr extends ConsumerStatefulWidget {
  const PlacesScr({super.key});

  @override
  ConsumerState<PlacesScr> createState() => _PlacesScrState();
}

class _PlacesScrState extends ConsumerState<PlacesScr> {
  late Future<void>_placesFuture ;

  @override
  void initState() {
    super.initState();
    _placesFuture = ref.read(userPlacesProvider.notifier).loadPlaces();
  }
  
  @override
  Widget build(BuildContext context) {
    final List<Place> places = ref.watch(userPlacesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Places'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => AddPlace(
                    onAddPlace: (place) {
                      ref.read(userPlacesProvider.notifier).addPlace(
                        place.title,
                        place.imageFile!,
                        place.location,
                      );
                    },
                  ),
                ),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FutureBuilder(
          future: _placesFuture,
          builder: (context, snapshot) => snapshot.connectionState == ConnectionState.waiting ? const Center(child: CircularProgressIndicator(),) : PlacesList(places: places,),
        )
      )
    );
  }
}
