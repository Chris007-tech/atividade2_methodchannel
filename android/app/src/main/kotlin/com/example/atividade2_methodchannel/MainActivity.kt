package com.example.atividade2_methodchannel

import android.app.AlertDialog
import android.os.Bundle
import android.widget.Toast
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.atividade2_methodchannel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "mostrarToast" -> {
                        val mensagem = call.argument<String>("mensagem")
                        Toast.makeText(this, mensagem ?: "Toast vazio", Toast.LENGTH_SHORT).show()
                        result.success(null)
                    }
                    "mostrarDialogo" -> {
                        val titulo = call.argument<String>("titulo") ?: "Título"
                        val mensagem = call.argument<String>("mensagem") ?: "Mensagem"
                        runOnUiThread {
                            AlertDialog.Builder(this)
                                .setTitle(titulo)
                                .setMessage(mensagem)
                                .setPositiveButton("OK", null)
                                .show()
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
