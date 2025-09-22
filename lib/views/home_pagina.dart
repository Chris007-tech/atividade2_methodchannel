import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_viewmodel.dart';

class HomePagina extends StatelessWidget {
  const HomePagina({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<HomeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Teste 'MethodChannel' (Porfavor funciona))"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: vm.mostrarToast,
              child: const Text("Mostrar Toast"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: vm.mostrarDialogo,
              child: const Text("Mostrar AlertDialog"),
            ),
          ],
        ),
      ),
    );
  }
}
