import 'package:flutter/material.dart';

void main() {
  runApp(MiExamen());
}

class MiExamen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatefulWidget {
  @override
  _PantallaInicioState createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {

  int contador = 0;

  void sumarUno() { //funcion suma1
    setState(() {
      contador = contador + 1;
    });
  }

 //funcion suma5
  void sumarCinco() {
    setState(() {
      contador = contador + 5;
    });
  }

//funcion resta1
  void restar() {
    if (contador > 0) {
      contador = contador - 1;
      print("el contador vale ahora: $contador");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contador de Incremento APP"),
      ),
      body: Column(
        children: [
          Text("el valor:  "),
          Text(
            contador.toString(),
            style: TextStyle(fontSize: 40),
          ),
          ElevatedButton(
            onPressed: sumarUno,
            child: Text("+1"),
          ),
          ElevatedButton(
            onPressed: sumarCinco,
            child: Text("+5"),
          ),
          ElevatedButton(
            onPressed: restar,
            child: Text("-1"),
          ),
        ],
      ),
    );
  }
}