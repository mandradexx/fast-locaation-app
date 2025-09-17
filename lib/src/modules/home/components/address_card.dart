import 'package:flutter/material.dart';
import 'package:projeto_flutter/src/modules/home/model/address_model.dart';

class AddressCard extends StatelessWidget {
  final AddressModel address;

  const AddressCard({
    super.key,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Endereço: ${address.logradouro ?? 'Não informado'}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Bairro: ${address.bairro ?? 'Não informado'}'),
            Text('Cidade: ${address.localidade ?? 'Não informado'}'),
            Text('Estado: ${address.uf ?? 'Não informado'}'),
          ],
        ),
      ),
    );
  }
}