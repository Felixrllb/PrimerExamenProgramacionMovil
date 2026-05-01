// PREGUNTA 2, Biblioteca y BibliotecaUniversitaria (Dart)

/* Crea la clase Biblioteca con nombre, ciudad y totalLibros. Implementa prestarLibro(int cantidad)
 (valida que haya suficientes), devolver(int cantidad) y mostrarEstado(). 
 La clase BibliotecaUniversitaria agrega el atributo cupoEstudiantes y el método 
 registrarEstudiante() con validación de cupo.*/

class Biblioteca {
  late String nombre;
  late String ciudad;
  late int totalLibros;

  Biblioteca(String n, String c, int t) {
  
    nombre = n;
    ciudad = c;
    totalLibros = t;
  }

  void prestarLibro(int cantidad) {
    if (totalLibros >= cantidad) { 
      totalLibros = totalLibros - cantidad;
      print("se prestaron " + cantidad.toString() + " libros con exito");
    } else {
      print("error!! no hay tantos libros para prestar");
    }
  }

  void devolver(int cantidad) {
    totalLibros = totalLibros + cantidad;
    print("se devolvieron los libros..... ahora hay mas");
  }

  void mostrarEstado() {
    print("---** Datos de la biblioteca **---");
    print("nombre: " + nombre);
    print("ciudad: " + ciudad);
    print("libros totales:  " + totalLibros.toString());
  }
}

class BibliotecaUniversitaria extends Biblioteca {
  late int cupoEstudiantes;

  BibliotecaUniversitaria(String n, String c, int t, int cupo) : super(n, c, t);

  void registrarEstudiante() {
    if (cupoEstudiantes > 0) { 
      cupoEstudiantes = cupoEstudiantes - 1;
      print("estudiante registrado.... cupo restado!");
    } else {
      print("ya no hay cupo para mas estudiantes en la biblioteca!!!");
    }
  }
}

void main() {
  print("probando la Biblioteca Universitaria ");
  Biblioteca b1 = Biblioteca("central", "La Paz", 50);
  b1.mostrarEstado();
  b1.prestarLibro(10); 
  b1.prestarLibro(100); 
  b1.mostrarEstado();

  print("");
  print("probando la biblioteca de la u");

  BibliotecaUniversitaria u1 = BibliotecaUniversitaria("Universidad M.S.", "La Paz", 200, 1);
  u1.mostrarEstado();
  u1.registrarEstudiante(); //mas un cupo
  u1.registrarEstudiante(); 
}