import 'package:flutter/material.dart';
import 'package:med_reminder/data/medicamentos.dart';
import 'package:med_reminder/pages/detalhes_medicamento/pagina_detalhe_medicamento.dart';

class ItemListaMedicamento extends StatelessWidget {
  final Medicamento medicamento;
  final VoidCallback aoExcluir;

  const ItemListaMedicamento({
    required this.medicamento,
    required this.aoExcluir,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PaginaDetalhesMedicamento(
                medicamento: medicamento,
              ),
            ),
          );
        },
        leading: const Icon(Icons.medication_liquid, color: Colors.blueAccent),
        title: Text(
          medicamento.nome,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (medicamento.descricao.isNotEmpty)
              Text(
                medicamento.descricao,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  // Precisamos do 'context' para formatar
                  'Horário: ${medicamento.horario.format(context)}', // <--- CORRETO
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: aoExcluir,
        ),
      ),
    );
  }
}
