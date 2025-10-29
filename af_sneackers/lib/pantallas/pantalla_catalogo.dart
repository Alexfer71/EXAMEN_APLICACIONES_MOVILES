import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'pantalla_detalle_producto.dart';

class PANTALLA_CATALOGO extends StatefulWidget {
  const PANTALLA_CATALOGO({super.key});

  @override
  State<PANTALLA_CATALOGO> createState() => _PANTALLA_CATALOGOState();
}

class _PANTALLA_CATALOGOState extends State<PANTALLA_CATALOGO> {
  final List<Map<String, dynamic>> productos = [
   {
      'nombre': 'Jordan Retro 4 Military black',
      'precio': '120',
      'imagen': 'https://images.stockx.com/images/Air-Jordan-4-Retro-Military-Black-Product.jpg?fit=fill&bg=FFFFFF&w=700&h=500&fm=webp&auto=compress&q=90&dpr=2&trim=color&updated_at=1738193358'
    },
    {
      'nombre': 'Jordan Retro 4 Military blue',
      'precio': '110',
      'imagen': 'https://i.ebayimg.com/images/g/HpIAAOSw0jVnuo8L/s-l1600.jpg'
    },
     {
      'nombre': 'Jordan Retro 4 green',
      'precio': '110',
      'imagen': 'https://images.stockx.com/images/Air-Jordan-4-Retro-SB-Pine-Green-Product.jpg?fit=fill&bg=FFFFFF&w=700&h=500&fm=webp&auto=compress&q=90&dpr=2&trim=color&updated_at=1738193358'
    },
     {
      'nombre': 'jordan retro 4 black cat',
      'precio': '110',
      'imagen': 'https://images.stockx.com/images/Air-Jordan-4-Retro-Black-Cat-2020-Product.jpg?fit=fill&bg=FFFFFF&w=1200&h=857&q=60&dpr=1&trim=color&updated_at=1738193358'
    },
     {
      'nombre': 'jordan retro 4 money',
      'precio': '110',
      'imagen': 'https://i.ebayimg.com/images/g/gFAAAOSwqmln8~Nu/s-l960.jpg'
    },
     {
      'nombre': 'jordan retro 4 off white',
      'precio': '110',
      'imagen': 'https://images.stockx.com/images/Air-Jordan-4-Retro-Off-White-Sail-W-Product.jpg?fit=fill&bg=FFFFFF&w=1200&h=857&q=60&dpr=1&trim=color&updated_at=1738193358'
    },
  ];

  final ImagePicker _picker = ImagePicker();

  Future<void> agregarProducto() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      String nombre = '';
      String precio = '';
      await showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Nuevo producto'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    onChanged: (value) => nombre = value,
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Precio'),
                    keyboardType: TextInputType.number,
                    onChanged: (value) => precio = value,
                  ),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar')),
                ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Agregar')),
              ],
            );
          });

      if (nombre.isNotEmpty && precio.isNotEmpty) {
        setState(() {
          productos.add({
            'nombre': nombre,
            'precio': precio,
            'imagen': File(pickedFile.path),
          });
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        title: Text(
          'Catálogo AF SNEACKERS',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: agregarProducto,
        backgroundColor: Colors.black,
        child: const Icon(Icons.add),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = 2;
          if (constraints.maxWidth > 900) {
            crossAxisCount = 4;
          } else if (constraints.maxWidth > 600) {
            crossAxisCount = 3;
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: GridView.builder(
              itemCount: productos.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final producto = productos[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => PANTALLA_DETALLE_PRODUCTO(
                          nombre: producto['nombre']!,
                          precio: producto['precio']!,
                          imagenUrl: producto['imagen'] is File
                              ? (producto['imagen'] as File).path
                              : producto['imagen']!,
                        ),
                        transitionsBuilder: (_, anim, __, child) =>
                            FadeTransition(opacity: anim, child: child),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Imagen con BoxFit.contain para que no se recorte
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16)),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: producto['imagen'] is File
                                ? Image.file(
                                    producto['imagen'],
                                    fit: BoxFit.contain,
                                  )
                                : Image.network(
                                    producto['imagen'],
                                    fit: BoxFit.contain,
                                  ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Column(
                            children: [
                              Text(
                                producto['nombre']!,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: Colors.black87,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "\$${producto['precio']}",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
