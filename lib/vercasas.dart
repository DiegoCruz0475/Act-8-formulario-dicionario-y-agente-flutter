import 'package:flutter/material.dart';
import 'diccionariocasas.dart';

class VerCasasScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Listado de Casas', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.indigo[800],
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: Colors.blue[50], // Fondo claro para balancear tonos fríos
        child: datoscasa.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.house_siding, size: 100, color: Colors.blue[300]),
                    SizedBox(height: 20),
                    Text(
                      'No hay casas registradas',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.indigo[800],
                      ),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: datoscasa.length,
                itemBuilder: (context, index) {
                  int key = datoscasa.keys.elementAt(index);
                  var casa = datoscasa[key]!;

                  return Card(
                    elevation: 5,
                    margin: EdgeInsets.only(bottom: 16),
                    shadowColor: Colors.blue.withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.indigo[100],
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '#${casa.id}',
                                style: TextStyle(
                                  color: Colors.indigo[900],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  casa.nombre,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.indigo[900],
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.location_on, size: 16, color: Colors.blue[700]),
                                    SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        casa.ubicacion,
                                        style: TextStyle(color: Colors.grey[800]),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.attach_money, size: 16, color: Colors.green[600]),
                                    SizedBox(width: 4),
                                    Text(
                                      '${casa.precio.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.green[800],
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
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
      ),
    );
  }
}
