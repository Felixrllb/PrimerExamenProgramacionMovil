// Pregunta 1, Figura Geométrica y Círculo (Dart)

/*Crea la clase Figura con nombre, color y numLados. Implementa describir(), 
mostrarInfo() y tieneMuchosLados() (true si lados > 4). La clase Circulo hereda de Figura,
sobreescribe describir() y agrega calcularArea(double radio). */

// EXAMEN PROGRAMACION MOVIL - PREGUNTA 1

class Figura {
  late String nombre; //uso de late porque las variables estan vacias al inicio
  late String color;
  late int numLados;

  Figura(String n, String c, int nl) {
    nombre = n;
    color = c;
    numLados = nl;
  }

  void describir() {
    print("la figura se llama: ");
    print(nombre); 
  }

  void mostrarInfo() {
    print("Nombre: " + nombre + " - Color: " + color + " - Lados: " + numLados.toString());
  }

  bool tieneMuchosLados() {
    if (numLados > 4) {
      return true;
    } else {
      return false;
    }
  }
}

class Circulo extends Figura {
  
  Circulo(String nom, String col) : super(nom, col, 0);

  @override
  void describir() {
    print("soy el circulo...  " + nombre);
  }

  void calcularArea(double radio) {
    double resultado = 3.14 * radio * radio; 
    print("el area es: " + resultado.toString());
  }
}

void main() {
  print("---** FIGURA **---");
  Figura f = Figura("triangulo", "Azul", 3);
  f.describir();
  f.mostrarInfo();
  print("Tiene mas de 4 lados?: " + f.tieneMuchosLados().toString());

  print("");
  print("---* CIRCULO *---");
  Circulo c = Circulo("El circulo", "Rojo");
  c.describir();
  c.calcularArea(5.0); 
}



