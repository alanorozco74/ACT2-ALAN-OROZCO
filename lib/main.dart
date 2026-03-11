import 'package:flutter/material.dart';

void main() {
  runApp(const TiendaDeportiva());
}

class TiendaDeportiva extends StatelessWidget {
  const TiendaDeportiva({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tienda Deportiva',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Gris claro
      ),
      home: const PantallaProductos(),
    );
  }
}

class PantallaProductos extends StatelessWidget {
  const PantallaProductos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PRODUCTOS',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Sección Superior: Cuadrícula de 2 columnas
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: const [
                TarjetaProducto(
                  titulo: 'Jerseys',
                  imageUrl: 'https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/chivas%20jerseys.jfif',
                ),
                TarjetaProducto(
                  titulo: 'Shorts',
                  imageUrl: 'https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/barca%20short.jfif',
                ),
                TarjetaProducto(
                  titulo: 'Tenis',
                  imageUrl: 'https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/f50%20naranajas.jfif',
                ),
                TarjetaProducto(
                  titulo: 'Termos',
                  imageUrl: 'https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/termo%20barca%201.jfif',
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Sección Inferior: Destacado de Mochilas
            const Text(
              'MOCHILAS',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            
            const SizedBox(height: 15),

            // Tarjeta grande destacada
            const SizedBox(
              width: double.infinity,
              height: 200,
              child: TarjetaProducto(
                titulo: 'Mochila Pro-Sport',
                imageUrl: 'https://raw.githubusercontent.com/alanorozco74/imagenes-/refs/heads/main/MOCHILA_CHIVAS.webp',
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Widget reutilizable para las tarjetas
class TarjetaProducto extends StatelessWidget {
  final String titulo;
  final String imageUrl;

  const TarjetaProducto({
    super.key,
    required this.titulo,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
                // Manejo de error por si la URL falla
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.sports_soccer, size: 50, color: Colors.grey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: Text(
              titulo,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}