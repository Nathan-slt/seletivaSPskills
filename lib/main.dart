import 'package:flutter/material.dart'; 
import 'tela02.dart';          

void main() {
  runApp(const MyApp());
}

class NomePlaneta { late String planeta; }
class AnosLuz { late int anos; }
class Propulsao { late bool propExtra; }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Combustível Intergaláctico',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromRGBO(1, 31, 112, 1)),
      ),
      
      home: const MyHomePage(title: 'Calculadora de Combustível Intergaláctico'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controlePlaneta = TextEditingController(); // Guardar o texto
  double _distanciaAnosLuz = 0;
  bool _ligado = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  backgroundColor: Theme.of(context).colorScheme.inversePrimary,
  title: Text(
    widget.title,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _controlePlaneta, // Guardar o texto
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Nome do Planeta de destino',
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Distância: ${_distanciaAnosLuz.toInt()} anos-luz',
                style: const TextStyle(fontSize: 20),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("0", style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(
                    child: Slider(
                      value: _distanciaAnosLuz,
                      min: 0,
                      max: 1000,
                      label: _distanciaAnosLuz.round().toString(),
                      onChanged: (double novoValor) {
                        setState(() {
                          _distanciaAnosLuz = novoValor;
                        });
                      },
                    ),
                  ),
                  const Text("1000", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),       
              const SizedBox(height: 20),

              const Text("Usar Propulsão Extra?"),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Não"),
                  Switch(
                    value: _ligado,
                    onChanged: (value) {
                      setState(() {
                        _ligado = value;
                      });
                    },
                  ),
                  const Text("Sim"),
                ],
              ),
              const SizedBox(height: 20),

             ElevatedButton(
  // Se for ímpar, onPressed recebe null (desabilita). Se for par, habilita.
  onPressed: (_distanciaAnosLuz.toInt() % 2 != 0) 
    ? null 
    : () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultadoPage(
              nomePlaneta: _controlePlaneta.text,
              distancia: _distanciaAnosLuz,
              propulsaoExtra: _ligado,
            ),
          ),
        );
      },
  child: const Text('Calcular'),
),
// Aviso visual para o usuário entender o motivo
if (_distanciaAnosLuz.toInt() % 2 != 0)
  const Text(
    "Sistema bloqueado: Escolha uma distância PAR",
    style: TextStyle(color: Colors.red, fontSize: 12),
  ),

            ],

          ),

        ),

      ),

    );

  }

}