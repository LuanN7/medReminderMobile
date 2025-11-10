import 'package:flutter/material.dart';
import 'package:med_reminder/data/medicamentos.dart';
import 'package:med_reminder/pages/lista_medicamentos/item_lista_medicamento_widget.dart';

class PaginaListaMedicamentos extends StatelessWidget {
  final List<Medicamento> medicamentos;
  final Function(String id) aoExcluir;

  const PaginaListaMedicamentos({
    required this.medicamentos,
    required this.aoExcluir,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: medicamentos.length,
      itemBuilder: (context, index) {
        final medicamento = medicamentos[index];

        return ItemListaMedicamento(
          medicamento: medicamento,
          aoExcluir: () => _confirmarExclusao(context, medicamento),
        );
      },
    );
  }

  void _confirmarExclusao(BuildContext context, Medicamento medicamento) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Medicamento'),
        content: Text('Deseja realmente excluir "${medicamento.nome}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              aoExcluir(medicamento.id!);
              Navigator.pop(context);
            },
            child: const Text('Excluir', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
