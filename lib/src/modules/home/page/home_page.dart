import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:projeto_flutter/src/modules/home/controller/home_controller.dart';
import 'package:projeto_flutter/src/routes/app_routes.dart';

class HomePage extends StatelessWidget {
  final HomeController controller;
  final _cepController = TextEditingController();

  HomePage({super.key, required this.controller});

  void _launchMapsUrl(String origin, String destination) async {
    final url = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&origin=$origin&destination=$destination');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Não foi possível abrir o Google Maps.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fast Location'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Opções'),
            ),
            ListTile(
              title: const Text('Histórico'),
              onTap: () {
                Navigator.of(context).pushNamed(AppRoutes.history);
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cepController,
              decoration: InputDecoration(
                labelText: 'Digite o CEP',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    controller.searchAddress(_cepController.text);
                  },
                ),
              ),
              onSubmitted: (text) {
                controller.searchAddress(text);
              },
            ),
            const SizedBox(height: 20),
            Observer(
              builder: (_) {
                if (controller.isLoading) {
                  return const CircularProgressIndicator();
                } else if (controller.address != null) {
                  return Column(
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Endereço: ${controller.address!.logradouro ?? 'Não informado'}',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text('Bairro: ${controller.address!.bairro ?? 'Não informado'}'),
                              Text('Cidade: ${controller.address!.localidade ?? 'Não informado'}'),
                              Text('Estado: ${controller.address!.uf ?? 'Não informado'}'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (controller.previousAddress != null)
                        ElevatedButton.icon(
                          onPressed: () => _launchMapsUrl(
                            '${controller.previousAddress!.logradouro}, ${controller.previousAddress!.localidade}, ${controller.previousAddress!.uf}',
                            '${controller.address!.logradouro}, ${controller.address!.localidade}, ${controller.address!.uf}',
                          ),
                          icon: const Icon(Icons.directions),
                          label: const Text('Traçar Rota'),
                        ),
                    ],
                  );
                } else if (controller.errorMessage != null) {
                  return Text(controller.errorMessage!);
                }
                return const Text('Digite um CEP para buscar.');
              },
            ),
          ],
        ),
      ),
    );
  }
}