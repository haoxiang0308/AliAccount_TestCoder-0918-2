void main() {
  // Map para almacenar calificaciones de estudiantes
  Map<String, double> calificaciones = {
    'Ana': 8.5,
    'Luis': 9.0,
    'Carlos': 7.2,
    'María': 9.8,
    'Pedro': 6.5,
  };

  print('Calificaciones almacenadas:');
  calificaciones.forEach((nombre, calificacion) {
    print('$nombre: $calificacion');
  });

  // Guardar el mapa en un archivo con nombre aleatorio
  _guardarCalificacionesEnArchivo(calificaciones);
}

void _guardarCalificacionesEnArchivo(Map<String, double> calificaciones) {
  // Generar un nombre de archivo aleatorio
  String nombreArchivo = _generarNombreAleatorio();
  String contenido = '';

  calificaciones.forEach((nombre, calificacion) {
    contenido += '$nombre: $calificacion\n';
  });

  // En un entorno real, aquí usaríamos dart:io para escribir en un archivo
  // Por ejemplo: File(nombreArchivo).writeAsStringSync(contenido);
  print('\nArchivo generado con nombre: $nombreArchivo');
  print('Contenido del archivo:');
  print(contenido);
}

String _generarNombreAleatorio() {
  // Generar un nombre de archivo aleatorio
  int numeroAleatorio = DateTime.now().millisecondsSinceEpoch;
  return 'calificaciones_$numeroAleatorio.txt';
}