import 'clasecasa.dart';
import 'diccionariocasas.dart';

// Agente de nivel principiante para modificar el archivo diccionariocasas.dart
class GuardarDatosDiccionario {
  void guardarCasa(String nombre, double precio, String ubicacion) {
    // 1. Crear instancia de la casa con el ID en curso
    Casa nuevaCasa = Casa(
      id: idActualCasa,
      nombre: nombre,
      precio: precio,
      ubicacion: ubicacion,
    );

    // 2. Guardar en el diccionario usando el ID autoincrementable como clave
    datoscasa[idActualCasa] = nuevaCasa;

    // 3. Incrementar el ID para el próximo registro
    idActualCasa++;
  }
}
