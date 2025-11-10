import 'package:flutter/material.dart';
import 'package:med_reminder/data/medicamentos.dart';

class PaginaDetalhesMedicamento extends StatelessWidget {
  final Medicamento medicamento;

  const PaginaDetalhesMedicamento({required this.medicamento, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(medicamento.nome)),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: double.infinity),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                //Cabeçalho
                WidgetCabecalhoDetalheMedicamento(medicamento: medicamento),
                Divider(),
                SizedBox(height: 20),

                //Informações gerais
                WidgetInformacoesGeraisMedicamento(medicamento: medicamento),
                SizedBox(height: 20),

                //Observações
                if (medicamento.observacoes != null &&
                    medicamento.observacoes!.trim().isNotEmpty)
                  WidgetObservacoesMedicamento(medicamento: medicamento),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//CABEÇALHO
class WidgetCabecalhoDetalheMedicamento extends StatelessWidget {
  final Medicamento medicamento;

  const WidgetCabecalhoDetalheMedicamento({required this.medicamento, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medicamento.nome,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  medicamento.descricao,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          Icon(
            medicamento.estaAtivo ? Icons.medical_information : Icons.cancel,
            size: 32,
            color: medicamento.estaAtivo ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }
}

//INFO GERAL
class WidgetInformacoesGeraisMedicamento extends StatelessWidget {
  final Medicamento medicamento;

  const WidgetInformacoesGeraisMedicamento({required this.medicamento, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Informações do Medicamento",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 16),

            //Dose
            Row(
              children: [
                Icon(Icons.medication_liquid, color: Colors.blue),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Dose: ${medicamento.dose}",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            //Frequência
            Row(
              children: [
                Icon(Icons.schedule, color: Colors.blue),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Frequência: ${medicamento.frequencia}",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            //Horário
            Row(
              children: [
                Icon(Icons.access_time, color: Colors.blue),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Horário: ${medicamento.horario.format(context)}",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//OBSERVAÇÕES
class WidgetObservacoesMedicamento extends StatelessWidget {
  final Medicamento medicamento;

  const WidgetObservacoesMedicamento({required this.medicamento, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Center(
              child: Text(
                "Observações",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 12),
            Text(
              medicamento.observacoes!,
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
