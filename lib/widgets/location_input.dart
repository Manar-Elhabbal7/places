import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/place.dart';
import '../screens/map.dart';
import 'package:latlong2/latlong.dart';

class LocationInput extends StatefulWidget {
  const LocationInput({super.key, required this.onSelectLocation});
  final void Function(PlaceLocation location) onSelectLocation;

  @override
  State<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends State<LocationInput> {
  String? _pickedLocationText;
  bool _isGettingLocation = false;
  
  Widget _previewContent = const Center(
    child: Text(
      'No location chosen yet.',
      style: TextStyle(color: Colors.grey),
    ),
  );

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
      _previewContent = const Center(child: CircularProgressIndicator());
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'Location services are disabled.';
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied.';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw 'Location permissions are permanently denied, we cannot request permissions.';
      }

      final locData = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10), 
      );

      final pickedLocation = PlaceLocation(
        latitude: locData.latitude,
        longitude: locData.longitude,
        address: '', 
      );

      setState(() {
        _pickedLocationText = 'Lat: ${locData.latitude.toStringAsFixed(4)}, Lng: ${locData.longitude.toStringAsFixed(4)}';
        _previewContent = Text(_pickedLocationText!, textAlign: TextAlign.center,
        style:TextStyle(color: Theme.of(context).colorScheme.onBackground),
        );
        _isGettingLocation = false;
      });

      widget.onSelectLocation(pickedLocation);
      
    } 
    catch (error) {
      setState(() {
        _previewContent = Center(
          child: Text(
            error.toString(),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        );
        _isGettingLocation = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to get location: $error', 
        style:TextStyle(color: Theme.of(context).colorScheme.error),
        ),
        ),
      );
    }
  }

  Future<void> _selectOnMap() async {
    final selectedLocation = await Navigator.of(context).push<LatLng>(
      MaterialPageRoute(
        builder: (ctx) => const MapScreenOSM(isSelecting: true, initialLocation: LatLng(30.9670, 31.1670)
,),
      ),
    );

    if (selectedLocation == null) return;

    final pickedLocation = PlaceLocation(
      latitude: selectedLocation.latitude,
      longitude: selectedLocation.longitude,
      address: '',
    );

    setState(() {
      _pickedLocationText = 'Lat: ${selectedLocation.latitude.toStringAsFixed(4)}, Lng: ${selectedLocation.longitude.toStringAsFixed(4)}';
      _previewContent =  Text(_pickedLocationText!, textAlign: TextAlign.center,
        style:TextStyle(color: Theme.of(context).colorScheme.onBackground),
        );
    });

    widget.onSelectLocation(pickedLocation);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 170,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            border: Border.all(
              width: 1,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _previewContent,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _isGettingLocation ? null : _getCurrentLocation,
                icon: const Icon(Icons.my_location),
                label: const Text('Get Current Location'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _isGettingLocation ? null : _selectOnMap,
                icon: const Icon(Icons.map_outlined),
                label: const Text('Select on Map'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}