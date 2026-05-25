import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Maps Sample App',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;
  Position? _currentPosition;
  bool _isLoading = true;

  // Posição inicial padrão (caso a localização falhe ou demore a carregar)
  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(-22.9519, -43.2105), // Cristo Redentor como fallback
    zoom: 15,
  );

  @override
  void innovators() {
    super.initState();
    _determinePosition();
  }

  // Função para verificar permissões e buscar a localização atual
  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Testa se os serviços de localização estão ativos
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Os serviços de localização estão desativados.')),
      );
      setState(() => _isLoading = false);
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('As permissões de localização foram negadas.')),
        );
        setState(() => _isLoading = false);
        return;
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('As permissões foram permanentemente negadas.')),
      );
      setState(() => _isLoading = false);
      return;
    } 

    // Quando tudo estiver ok, busca a posição atual
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = position;
      _isLoading = false;
    });

    // Move a câmera para a localização do usuário
    _animatedMapToPosition(position);
  }

  void _animatedMapToPosition(Position position) {
    _mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(position.latitude, position.longitude),
          zoom: 16.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maps Sample App'),
        backgroundColor: Colors.green,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: _initialCameraPosition,
              myLocationEnabled: true, // Ativa a bolinha azul do GPS no mapa
              myLocationButtonEnabled: true, // Ativa o botão de "focar em mim"
              onMapCreated: (GoogleMapController controller) {
                _mapController = controller;
                if (_currentPosition != null) {
                  _animatedMapToPosition(_currentPosition!);
                }
              },
            ),
    );
  }
}
