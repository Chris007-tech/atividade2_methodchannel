import 'package:flutter/material.dart';
import '../servicos/metodo_servico.dart';

class HomeViewModel extends ChangeNotifier {
  Future<void> mostrarToast() async {
    await MetodoServico.mostrarToast("Toast funcionando! Aeeeeeee :)");
  }

  Future<void> mostrarDialogo() async {
    await MetodoServico.mostrarDialogo("Aviso", "Você foi avisado! :/");
  }
}
