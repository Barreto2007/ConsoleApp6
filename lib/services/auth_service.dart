import 'package:fitmanager_pro/models/user_model.dart';
import 'package:flutter/material.dart';

class AuthService {
  // Simulação de um banco de dados de usuários
  static final Map<String, dynamic> _users = {
    'admin@fitmanager.com': {
      'password': 'admin',
      'user': User(
        id: '1',
        name: 'Admin',
        email: 'admin@fitmanager.com',
        userType: UserType.admin,
      ),
    },
    'aluno@fitmanager.com': {
      'password': 'aluno',
      'user': User(
        id: '2',
        name: 'Aluno Teste',
        email: 'aluno@fitmanager.com',
        userType: UserType.student,
      ),
    }
  };

  Future<User?> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simula a latência da rede

    if (_users.containsKey(email) && _users[email]!['password'] == password) {
      return _users[email]!['user'];
    }
    return null;
  }

  Future<bool> register(String name, String email, String password, String plan) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simula o envio dos dados para o backend para aprovação
    print('Solicitação de registro recebida:');
    print('Nome: $name, Email: $email, Plano: $plan');
    // Em um app real, aqui você faria a chamada para a API.
    // O backend então criaria um usuário com status "pendente".
    return true; // Retorna true para indicar que a solicitação foi enviada
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Em um app real, aqui você limparia o token JWT, etc.
  }
}