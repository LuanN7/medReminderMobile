import 'package:flutter/material.dart';
import 'package:med_reminder/data/medicamentos.dart';
import 'package:med_reminder/services/medicamento_service.dart';

class PaginaCadastroMedicamento extends StatefulWidget {
  const PaginaCadastroMedicamento({super.key});

  @override
  State<PaginaCadastroMedicamento> createState() => _PaginaCadastroMedicamentoState();
}

class _PaginaCadastroMedicamentoState extends State<PaginaCadastroMedicamento> {
  final _formKey = GlobalKey<FormState>();
  final _medicamentoService = MedicamentoService();

  //Campos do form
  String _nome = '';
  String _descricao = '';
  TimeOfDay? _horario;

  bool _isLoading = false;

  Future<void> _selecionarHorario() async {
    final horaSelecionada = await showTimePicker(
      context: context,
      initialTime: _horario ?? TimeOfDay.now(),
    );

    if (horaSelecionada != null) {
      setState(() {
        _horario = horaSelecionada;
      });
    }
  }

  Future<void> _salvarMedicamento() async {
    if (!_formKey.currentState!.validate()) return;
    if (_horario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecione um horário para o medicamento'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    _formKey.currentState!.save();

    setState(() => _isLoading = true);

    try {
      final novoMedicamento = Medicamento(
          nome: _nome,
          descricao: _descricao,
          horario: _horario!, // <--- CORRETO (passando o objeto TimeOfDay)
          
          // ATENÇÃO: Seus campos 'dose' e 'frequencia' são 'required' no modelo.
          // Você precisa adicioná-los ao formulário ou passar um valor padrão.
          // Por agora, vou passar valores padrão para evitar o erro:
          dose: "1 comprimido", // <-- ADICIONE ISSO (ou pegue do form)
          frequencia: "1 vez ao dia", // <-- ADICIONE ISSO (ou pegue do form)
        );

      await _medicamentoService.adicionarMedicamento(novoMedicamento);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: const [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Expanded(child: Text('Medicamento salvo com sucesso!')),
              ],
            ),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(child: Text('Erro ao salvar medicamento: $e')),
              ],
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastrar Medicamento"),
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(16),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  // Card: informações básicas
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Informações do Medicamento",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[700],
                            ),
                          ),
                          const Divider(),
                          const SizedBox(height: 8),

                          // Nome
                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: "Nome do Medicamento",
                              hintText: "Ex: Paracetamol 500mg",
                              prefixIcon: Icon(Icons.medication),
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                    ? 'Informe o nome do medicamento'
                                    : null,
                            onSaved: (value) => _nome = value!.trim(),
                            enabled: !_isLoading,
                          ),
                          const SizedBox(height: 16),

                          // Descrição
                          TextFormField(
                            decoration: const InputDecoration(
                              labelText: "Descrição (opcional)",
                              hintText: "Ex: Tomar após o café da manhã",
                              prefixIcon: Icon(Icons.description),
                              border: OutlineInputBorder(),
                            ),
                            maxLines: 2,
                            onSaved: (value) => _descricao = value?.trim() ?? '',
                            enabled: !_isLoading,
                          ),
                          const SizedBox(height: 16),

                          // Horário
                          InkWell(
                            onTap: _isLoading ? null : _selecionarHorario,
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                labelText: "Horário para tomar",
                                border: OutlineInputBorder(),
                                prefixIcon: Icon(Icons.access_time),
                              ),
                              child: Text(
                                _horario == null
                                    ? 'Toque para escolher o horário'
                                    : _horario!.format(context),
                                style: TextStyle(
                                  color: _horario == null
                                      ? Colors.grey[600]
                                      : Colors.black,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Botões
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _isLoading ? null : () => Navigator.pop(context),
                          icon: const Icon(Icons.cancel),
                          label: const Text("Cancelar"),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _isLoading ? null : _salvarMedicamento,
                          icon: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor:
                                        AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Icon(Icons.save),
                          label: Text(
                            _isLoading ? "Salvando..." : "Salvar Medicamento",
                            style: const TextStyle(fontSize: 16),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Overlay de loading
          if (_isLoading)
            Container(
              color: Colors.black26,
              child: const Center(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text(
                          "Salvando medicamento...",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text("Aguarde um momento"),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
