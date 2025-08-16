import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:location/history.dart';

class Locationmap extends StatefulWidget {
  const Locationmap({super.key});

  @override
  State<Locationmap> createState() => _LocationmapState();
}

class _LocationmapState extends State<Locationmap> {
  final MapController _mapController = MapController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Google Map Example')),
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 11.0,
        ),
        markers: {
          Marker(
            markerId: MarkerId('sfMarker'),
            position: _center,
            infoWindow: InfoWindow(title: 'San Francisco'),
          ),
        },
      ),
    );
  }
}
