import 'package:flutter/material.dart';

class ResultadoPage extends StatelessWidget {
  final String nomePlaneta;
  final double distancia;
  final bool propulsaoExtra;

  const ResultadoPage({
    super.key,
    required this.nomePlaneta,
    required this.distancia,
    required this.propulsaoExtra,
  });

  @override
  Widget build(BuildContext context) {
    // Fórmula Combustível
    double combustivel = (distancia * 0.5) + (propulsaoExtra ? 200 : 0);

    // Cor do círculo
    Color corDoCirculo = combustivel < 100 ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(title: const Text("Relatório Intergaláctico")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Destino: $nomePlaneta", style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 30),

            // Círculo com o resultado
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: corDoCirculo,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("TOTAL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text(
                      "${combustivel.toInt()}",
                      style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                    ),
                    const Text("LITROS", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("NOVA VIAGEM"),
            )
          ],
        ),
      ),
    );
  }
}