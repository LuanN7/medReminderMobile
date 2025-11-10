import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:med_reminder/data/medicamentos.dart';
import 'package:med_reminder/pages/cadastro_medicamento/pagina_cadastro_medicamento.dart';
import 'package:med_reminder/pages/lista_medicamentos/pagina_lista_medicamentos.dart';
import 'package:med_reminder/services/medicamento_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Med Reminder',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MedicamentoService _medicamentoService = MedicamentoService();
  Key _listaMedicamentosKey = UniqueKey();

  void _atualizarLista() {
    setState(() => _listaMedicamentosKey = UniqueKey());
  }

  void adicionarNovoMedicamento(Medicamento medicamento) async {
    try {
      await _medicamentoService.adicionarMedicamento(medicamento);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Medicamento adicionado com sucesso!')),
        );
        _atualizarLista();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao adicionar medicamento: $e')),
        );
      }
    }
  }

  void excluirMedicamento(String id) async {
    try {
      await _medicamentoService.excluirMedicamento(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Medicamento excluído com sucesso!')),
        );
        _atualizarLista();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao excluir medicamento: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meus Medicamentos"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _atualizarLista,
            tooltip: 'Atualizar',
          ),
        ],
      ),
      body: FutureBuilder<List<Medicamento>>(
        key: _listaMedicamentosKey,
        future: _medicamentoService.obterTodosMedicamentos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text(
                    'Erro ao carregar medicamentos',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _atualizarLista,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Tentar Novamente'),
                  ),
                ],
              ),
            );
          }

          final medicamentos = snapshot.data ?? [];

          if (medicamentos.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.medication_liquid, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Nenhum medicamento cadastrado',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Toque no botão + para adicionar',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return PaginaListaMedicamentos(
            medicamentos: medicamentos,
            aoExcluir: excluirMedicamento,
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PaginaCadastroMedicamento(),
            ),
          );
          _atualizarLista();
        },
        label: const Text("Novo Medicamento"),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
