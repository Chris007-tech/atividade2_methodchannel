import 'package:flutter/services.dart';

class MetodoServico {
  static const MethodChannel _canal = MethodChannel(
    "com.example.atividade2_methodchannel",
  );

  static Future<void> mostrarToast(String mensagem) async {
    await _canal.invokeMethod("mostrarToast", {"mensagem": mensagem});
  }

  static Future<void> mostrarDialogo(String titulo, String mensagem) async {
    await _canal.invokeMethod("mostrarDialogo", {
      "titulo": titulo,
      "mensagem": mensagem,
    });
  }
}
