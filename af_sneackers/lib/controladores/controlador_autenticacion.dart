import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ControladorAutenticacion extends ChangeNotifier {
  bool cargando = false;
  Map<String, dynamic>? usuario;

  // LOGIN
  Future<bool> iniciarSesion(String email, String password) async {
    cargando = true;
    notifyListeners();

    try {
      final url = Uri.parse('http://localhost/af_sneackers/login.php');
      final response = await http.post(url, body: {
        'email': email,
        'password': password,
      });

      final data = jsonDecode(response.body);

      if (data['exito']) {
        usuario = data['usuario'];
        cargando = false;
        notifyListeners();
        return true;
      } else {
        cargando = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      cargando = false;
      notifyListeners();
      return false;
    }
  }

  // REGISTRO
  Future<bool> registrar(String email, String password, String nombre) async {
    cargando = true;
    notifyListeners();

    try {
      final url = Uri.parse('http://localhost/af_sneackers_api/registro.php'); // tu PHP de registro
      final response = await http.post(url, body: {
        'nombre': nombre,
        'email': email,
        'password': password,
      });

      final data = jsonDecode(response.body);

      if (data['exito']) {
        usuario = data['usuario']; // guarda el usuario registrado
        cargando = false;
        notifyListeners();
        return true;
      } else {
        cargando = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      cargando = false;
      notifyListeners();
      return false;
    }
  }

  // CERRAR SESIÓN
  void cerrarSesion() {
    usuario = null;
    notifyListeners();
  }
}
