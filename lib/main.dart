import 'package:flutter/material.dart';

void main() {
  runApp(const MiPrimeraApp());
}

class MiPrimeraApp extends StatefulWidget {
  const MiPrimeraApp({super.key});

  @override
  State<MiPrimeraApp> createState() => _MiPrimeraAppState();
}

//? guion bajo _ indica que es una clase privada
class _MiPrimeraAppState extends State<MiPrimeraApp> {
  //? Nuestra variable de estado
  String mensaje = 'holaaaa :D';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //? cuerpo de la app
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 197, 236, 250),
        //? barra superior de la app
        appBar: AppBar(
          title: const Text(
            'Mi Primera App',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.blue,
          shadowColor: Colors.black,
          elevation: 5,
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                print('Buscando...');
              },
            ),
          ],
        ),
        //? contenido de la app
        body: Center(
          child: Column(
            //? alineacion vertical
            mainAxisAlignment: MainAxisAlignment.center,
            //? alineacion horizontal
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                mensaje,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              //? espacio en blanco para separar los elementos
              const SizedBox(height: 20),
              const Icon(Icons.person, size: 50, color: Colors.blue),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    mensaje = 'Mi Primera App';
                  });
                },
                child: const Text('Presionar'),
              ),
            ],
          ),
        ),
        //? acciones de la app
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              mensaje = 'Botón flotante presionado';
            });
          },
          child: const Icon(Icons.add),
        ),
        //? pie de la app
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          unselectedItemColor: Colors.grey,
          selectedItemColor: Colors.blue,
          onTap: (index) {
            print('Menu Seleccionado: $index');
          },
        ),
      ),
    );
  }
}
