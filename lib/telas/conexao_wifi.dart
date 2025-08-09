import 'dart:io'; // permite comunicação de baixo nível com sockets TCP/UDP, no caso, usada pra tentar onectar a um socket TCP no IP do ESP32
import 'package:flutter/material.dart'; // Importa os widgets de UI padrão do Flutter, como Scanffold, Text, Icon, etc
import 'controle_portao.dart'; //Importa a tela de controle do portão, para ser acessada caso a conexão com o ESP32 seja bem-sucedida

class ConexaoWiFiPage extends StatefulWidget { // Define a tela ConexaoWiFiPage como um StatefulWidget(widget com estado mutável)
  // Essa tela exibirá a verificação da conexão com o ESP32
  @override // esta reescrevendo um método da classe base
  _ConexaoWiFiPageState createState() => _ConexaoWiFiPageState(); // criando o estado da tela, onde a lógica e os dados(como status da conexão) são gerenciados.
}

class _ConexaoWiFiPageState extends State<ConexaoWiFiPage>{ // Define a classe que controla o estado da interface e lógica da tela ConexaoWiFiPage
  String status = 'Verificando conexão com ESP32...'; // Mensagem que será exibida na tela para informar o usário
  bool conectado = false; // Flag booleana que indica se o ESP32 foi encontrado ou não;

  @override
  void initState() { // método que é chamado automaticamente quando a tela é carregada pela primeira vez
    super.initState();
    verificarConexaoComESP(); // Inicia imediatamente a verificação da conexão com o ESP32
  }

  Future<void> verificarConexaoComESP() async { // Define uma função assicrona (Usa Furure) para verificar a conexão TCP com ESP32
    try {
      final socket = await Socket.connect('192.168.4.1', 80, timeout: Duration(seconds: 2)); // Tentar abrir uma conexão TCP com o ESP32 no IP 192.168.4.1, porta 80(http)
      // Se conectar, significa que o ESP32 está ligado e na mesma rede
      socket.destroy(); // fecha o socket depois do teste
      setState(() { // Atualiza a interface para indicar que o ESP32 está conectado
        status = 'ESP32 conectado!';
        conectado = true;
      });
      await Future.delayed(Duration(milliseconds: 1000));// aguarda 1s antes de mudar de tela -- apenas para o usuário ver a mensagem de sucesso
      if (!mounted) return;// verifica se a tela aainda está ativa/montada na árvore de widgets; evita erros caso o usuário tenha fechado do Navigator.push
      Navigator.pushReplacement( //troca de tela: substitui a tela atual pela ControlePortaoPage, sem permitir voltar(pushReplacement).
        context,
        MaterialPageRoute(builder: (_) => ControlePortaoPage()), // materialPageRoute é a forma tradicional de navegação entre telas no flutter
      );
    } catch (e) { // Atualiza a interface para indicar que o ESP32
      setState(() {
        status = '⚠️ Não conectado ao ESP32\nConecte-se à rede Wi-Fi do ESP32';
        conectado = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[900],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text(
              status,
              style: TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: verificarConexaoComESP,
              child: Text("Tentar Novamente"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

