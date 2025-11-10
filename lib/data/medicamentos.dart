import 'package:flutter/material.dart';

class Medicamento {
  final String? id; // <-- 1. Trocado para String? (pode ser nulo)
  final String nome;
  final String descricao;
  final String dose;
  final String frequencia;
  final TimeOfDay horario;
  final String? observacoes;
  final bool estaAtivo;

  Medicamento({
    this.id, // <-- 2. Removido o 'required'
    required this.nome,
    required this.descricao,
    required this.dose,
    required this.frequencia,
    required this.horario,
    this.observacoes,
    this.estaAtivo = true,
  });

  // 3. Método para converter o objeto Medicamento em um Mapa (para o Firebase)
  Map<String, dynamic> toMap() {
    return {
      // 'id' não é incluído aqui, pois é o nome do documento no Firestore
      'nome': nome,
      'descricao': descricao,
      'dose': dose,
      'frequencia': frequencia,
      'observacoes': observacoes,
      'estaAtivo': estaAtivo,
      // Salva o horário como um mapa simples, que o Firestore entende
      'horario': {
        'hour': horario.hour,
        'minute': horario.minute,
      },
    };
  }

  // 4. Método para criar um objeto Medicamento a partir de um Mapa (vindo do Firebase)
  factory Medicamento.fromMap(Map<String, dynamic> map, String id) {
    // Pega o mapa 'horario' salvo no Firestore
    final horarioMap = map['horario'] as Map<String, dynamic>?;
    
    // Converte o mapa de volta para TimeOfDay
    final horario = horarioMap != null
        ? TimeOfDay(hour: horarioMap['hour'], minute: horarioMap['minute'])
        // Define um horário padrão caso algo dê errado (ex: 12:00)
        : const TimeOfDay(hour: 12, minute: 00); 

    return Medicamento(
      id: id, // O ID vem do documento do Firestore
      nome: map['nome'] ?? '',
      descricao: map['descricao'] ?? '',
      dose: map['dose'] ?? '',
      frequencia: map['frequencia'] ?? '',
      observacoes: map['observacoes'],
      estaAtivo: map['estaAtivo'] ?? true,
      horario: horario,
    );
  }
}