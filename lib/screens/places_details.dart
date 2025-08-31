import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:places/models/place.dart';
import 'package:places/screens/map_screen.dart';

class PlaceDetails extends StatelessWidget {
  const PlaceDetails({super.key, required this.place});
  final Place place;

  @override
  Widget build(BuildContext context) {
    ImageProvider? avatarImageProvider;
    if (place.imageFile != null) {
      avatarImageProvider = FileImage(place.imageFile!);
    } else if (place.imageBytes != null) {
      avatarImageProvider = MemoryImage(place.imageBytes!);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(place.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              Hero(
                tag: place.id,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (ctx) => MapScreen(
                          isSelecting: false,
                          initialLocation: LatLng(
                            place.location.latitude,
                            place.location.longitude,
                          ),
                        ),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 90,
                    backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                    backgroundImage: avatarImageProvider,
                    child: avatarImageProvider == null
                        ? Icon(
                            Icons.image,
                            size: 100,
                            color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
                          )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Address: ${place.location.address}",
                          style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Latitude: ${place.location.latitude.toStringAsFixed(4)}",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Longitude: ${place.location.longitude.toStringAsFixed(4)}",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
