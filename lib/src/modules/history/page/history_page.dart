import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'package:projeto_flutter/src/modules/history/controller/history_controller.dart';

class HistoryPage extends StatefulWidget {
  final HistoryController controller;
  const HistoryPage({super.key, required this.controller});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    super.initState();
    widget.controller.loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico'),
        centerTitle: true,
      ),
      body: Observer(
        builder: (_) {
          final history = widget.controller.addressHistory;
          if (history.isEmpty) {
            return const Center(
              child: Text('Nenhum endereço consultado ainda.'),
            );
          }
          return ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final address = history[index];
              return Card(
                child: ListTile(
                  title: Text(address.logradouro ?? 'Não informado'),
                  subtitle: Text(
                    '${address.bairro ?? ''}, ${address.localidade ?? ''} - ${address.uf ?? ''}',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}