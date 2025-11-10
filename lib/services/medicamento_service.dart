// Importa o Firebase (Firestore) para interagir com o banco
import 'package:cloud_firestore/cloud_firestore.dart';

// Importa seu modelo de dados que corrigimos (com toMap/fromMap)
import 'package:med_reminder/data/medicamentos.dart';

class MedicamentoService {
  // Cria uma referência para a coleção 'medicamentos' no Firestore
  // É como dizer "em qual tabela eu vou trabalhar"
  final CollectionReference _colecaoMedicamentos =
      FirebaseFirestore.instance.collection('medicamentos');

  /// ADICIONAR
  /// Pega um objeto Medicamento, converte para Mapa e salva no Firebase
  Future<void> adicionarMedicamento(Medicamento medicamento) {
    // Usa o método toMap() que criamos para converter o objeto
    // em um formato que o Firebase entende (um Mapa).
    return _colecaoMedicamentos.add(medicamento.toMap());
  }

  /// OBTER TODOS
  /// Busca todos os documentos da coleção e converte em uma Lista de Medicamentos
  Future<List<Medicamento>> obterTodosMedicamentos() async {
    // Pega um "snapshot" (uma foto) de todos os documentos da coleção
    final snapshot = await _colecaoMedicamentos.get();

    // Transforma a lista de documentos (QueryDocumentSnapshot) em
    // uma lista de objetos Medicamento (List<Medicamento>)
    return snapshot.docs.map((doc) {
      // Pega os dados do documento (em formato Mapa)
      final dados = doc.data() as Map<String, dynamic>;
      
      // Usa o factory fromMap() que criamos para converter
      // o Mapa de volta em um objeto Medicamento.
      // Também passamos o ID do documento.
      return Medicamento.fromMap(dados, doc.id);
    }).toList();
  }

  /// EXCLUIR
  /// Recebe um ID e apaga o documento correspondente
  Future<void> excluirMedicamento(String id) {
    // Encontra o documento pelo ID e o deleta
    return _colecaoMedicamentos.doc(id).delete();
  }
}