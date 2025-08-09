import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../servicos/rf_service.dart';

class ControlePortaoPage extends StatelessWidget {
  void enviar(String codigo) async {
    await RFService.enviarComando(codigo);
  }

  void sairDoApp() {
    SystemNavigator.pop(); // Encerra o app
  }

  Widget buildBotao({
    required IconData icone,
    required String texto,
    required String codigo,
  }) {
    return ElevatedButton.icon(
      onPressed: () => enviar(codigo),
      icon: Icon(icone, size: 40),
      label: Text(texto, style: TextStyle(fontSize: 20)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo[900],
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Controle do Portão", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.indigo[900],
        actions: [
          IconButton(
            onPressed: sairDoApp,
            icon: Icon(Icons.exit_to_app),
            tooltip: 'Sair do App',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity, // largura total disponível
              height: 70,              // aumenta a altura do botão
              child: buildBotao(
                icone: Icons.arrow_upward,
                texto: "Subir",
                codigo: "13983640",
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity, // largura total disponível
              height: 70,              // aumenta a altura do botão
              child: buildBotao(
                icone: Icons.lock,
                texto: "Travar",
                codigo: "13983636",
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity, // largura total disponível
              height: 70,              // aumenta a altura do botão
              child: buildBotao(
                icone: Icons.square_outlined,
                texto: "Destravar",
                codigo: "13983634",
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity, // largura total disponível
              height: 70,              // aumenta a altura do botão
              child: buildBotao(
                icone: Icons.arrow_downward,
                texto: "Descer",
                codigo: "13983633",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
