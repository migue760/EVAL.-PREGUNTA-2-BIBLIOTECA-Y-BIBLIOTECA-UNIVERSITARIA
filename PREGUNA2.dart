// Clase: Biblioteca
class Biblioteca {
  String nombre;
  String ciudad;
  int totalLibros;

  // Constructor
  Biblioteca(this.nombre, this.ciudad, this.totalLibros);

  // prestar libros
  void prestarLibro(int cantidad) {
    if (cantidad <= 0) {
      print("Cantidad inválida para préstamo.");
      return;
    }

    if (cantidad <= totalLibros) {
      totalLibros -= cantidad;
      print("Se prestaron $cantidad libros.");
    } else {
      print("No hay suficientes libros disponibles.");
    }
  }

  // devolver libros
  void devolver(int cantidad) {
    if (cantidad <= 0) {
      print("Cantidad inválida para devolución.");
      return;
    }

    totalLibros += cantidad;
    print("Se devolvieron $cantidad libros.");
  }

  // Mostrar estado actual
  void mostrarEstado() {
    print("Biblioteca: $nombre");
    print("Ciudad: $ciudad");
    print("Total de libros disponibles: $totalLibros");
  }
}

// Clase derivada: Biblioteca_Universitaria
class BibliotecaUniversitaria extends Biblioteca {
  int cupoEstudiantes;
  int estudiantesRegistrados = 0;

  // Constructor
  BibliotecaUniversitaria(String nombre, String ciudad, int totalLibros, this.cupoEstudiantes)
      : super(nombre, ciudad, totalLibros);

  // Método para registrar estudiantes
  void registrarEstudiante() {
    if (estudiantesRegistrados < cupoEstudiantes) {
      estudiantesRegistrados++;
      print("Estudiante registrado correctamente.");
    } else {
      print("Cupo máximo de estudiantes alcanzado.");
    }
  }

  // Sobrescritura que muestra el  estado
  @override
  void mostrarEstado() {
    super.mostrarEstado();
    print("Cupo de estudiantes: $cupoEstudiantes");
    print("Estudiantes registrados: $estudiantesRegistrados");
  }
}

// Función principal
void main() {
  // Biblioteca normal
  Biblioteca biblio = Biblioteca("Central", "Trinidad", 100);
  biblio.mostrarEstado();

  print("\n--- Préstamo ---");
  biblio.prestarLibro(20);
  biblio.mostrarEstado();

  print("\n--- Devolución ---");
  biblio.devolver(10);
  biblio.mostrarEstado();

  print("\n========================\n");

  // Biblioteca universitaria
  BibliotecaUniversitaria uni = BibliotecaUniversitaria("Universitaria", "Trinidad", 200, 2);
  uni.mostrarEstado();

  print("\n--- Registro de estudiantes ---");
  uni.registrarEstudiante();
  uni.registrarEstudiante();
  uni.registrarEstudiante(); // excede el cupo

  print("\n--- Estado final ---");
  uni.mostrarEstado();
}