import 'package:http/http.dart' as http;// importa a biblioteca http que permite fazer requisições HTTP
// "as http" é o apelido ; essa biblioteca é necessaria para comunicação com servidores via internet ou rede local , neste caso é o esp32

class RFService { // definindo uma classe chamada RFService
  static const String espIp = 'http://192.168.4.1'; // Define uma constante estática chamada espIp
  // "static" quer dizer que pertence à classe, não precisa criar um objeto da classe para acessar
  // 'http://192.168.4.1' -> é o endereço IP de ESP32 no modo Access Point (AP).
  // "const" esse valor não muda

  static Future<void> enviarComando(String codigo) async { // Define uma função assíncrona que não retorna valor (void)
    //"async"-> permite usar await dentro da função que é palavra chave para esperar a conclusão de uma operação assícrona antes de executar o codigo
    //String codigo -> parametro da função: código que será enviado ao ESP32, por exemplo, um código RF clonado ao um comando tipo "subir"
    //enviarComando -> nome da função

    final uri = Uri.parse('$espIp/enviar?codigo=$codigo'); // Cria um objeto Uri (uniform resource identifier) a partir de uma string
      // Usa interpolação de strings para montar a URL completa
    try { // Usado para capturar erros/exceções que possam ocorrer durante a execução da requisição
      await http.get(uri); //envia uma requisição HTTP GET para o ESP32, usando a URL criada
      // await aguarda a resposta do servirdor, sem travar a interface do app
    } catch (e) { // caso aconteça algum erro, ele será capturado aqui
      print('Erro ao enviar comando: $e'); // Mostra o erro
    }
  }
}
