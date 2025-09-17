import 'package:projeto_flutter/src/modules/home/model/address_model.dart';
import 'package:projeto_flutter/src/modules/home/repositories/address_repository.dart';

class AddressService {
  final AddressRepository _addressRepository;

  AddressService(this._addressRepository);

  Future<AddressModel?> getAddress(String cep) async {
    return _addressRepository.getAddress(cep.replaceAll('-', ''));
  }
}