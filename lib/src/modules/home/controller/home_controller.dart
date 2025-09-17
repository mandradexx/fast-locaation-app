
import 'package:projeto_flutter/src/modules/home/model/address_model.dart';
import 'package:projeto_flutter/src/modules/home/repositories/address_repository.dart';
import 'package:projeto_flutter/src/modules/home/service/address_service.dart';
import 'package:mobx/mobx.dart';

part 'home_controller.g.dart';

class HomeController = _HomeControllerBase with _$HomeController;

abstract class _HomeControllerBase with Store {
  final AddressService _addressService;
  final AddressRepository _addressRepository;

  _HomeControllerBase(this._addressService, this._addressRepository);

  @observable
  AddressModel? address;

  @observable
  AddressModel? previousAddress;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> searchAddress(String cep) async {
    isLoading = true;
    errorMessage = null;

    try {
      final result = await _addressService.getAddress(cep);
      if (result == null || result.cep == null) {
        errorMessage = 'CEP não encontrado ou serviço indisponível.';
        address = null;
      } else {
        if (address != null) {
          previousAddress = address;
        }
        address = result;
        await _addressRepository.saveAddress(result);
      }
    } catch (e) {
      errorMessage = 'Ocorreu um erro ao buscar o CEP.';
      address = null;
    } finally {
      isLoading = false;
    }
  }
}