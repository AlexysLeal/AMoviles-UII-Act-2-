import 'package:flutter/material.dart';

void main() => runApp(NetflixApp());

class NetflixApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(), // Fondo oscuro estilo Netflix
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              // --- Recuadro Superior con Paleta Microsoft ---
              Container(
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white, // Fondo para que resalten los colores
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    // Fila de colores representativa de la imagen
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _colorSquare(Colors.orange),
                        _colorSquare(Colors.green),
                        _colorSquare(Colors.blue),
                        _colorSquare(Colors.yellow),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "NETFLIX EALG 6 I",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              
              // --- Lista de Tarjetas ---
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildNetflixCard("Películas", "Tus estrenos favoritos", "https://picsum.photos/200/301"),
                    _buildNetflixCard("Series", "Maratones recomendadas", "https://picsum.photos/200/302"),
                    _buildNetflixCard("Categorías", "Explora por género", "https://picsum.photos/200/303"),
                    _buildNetflixCard("Perfil", "Configuración de cuenta", "https://picsum.photos/200/304"),
                    _buildNetflixCard("Descargas", "Contenido sin conexión", "https://picsum.photos/200/305"),
                    _buildNetflixCard("Notificaciones", "Novedades para ti", "https://picsum.photos/200/306"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para los cuadritos de colores
  Widget _colorSquare(Color color) {
    return Container(
      width: 20,
      height: 20,
      margin: EdgeInsets.symmetric(horizontal: 4),
      color: color,
    );
  }

  // Widget para crear las tarjetas siguiendo tu diseño
  Widget _buildNetflixCard(String titulo, String subtitulo, String imageUrl) {
    return Card(
      color: Color(0xFF1A1A1A), // Gris muy oscuro
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen a la IZQUIERDA (como pediste en el diseño)
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            child: Image.network(
              imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          // Textos a la DERECHA
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    subtitulo,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}