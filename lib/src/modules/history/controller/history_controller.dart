
import 'package:projeto_flutter/src/modules/home/model/address_model.dart';
import 'package:projeto_flutter/src/modules/home/repositories/address_repository.dart';
import 'package:mobx/mobx.dart';

part 'history_controller.g.dart';

class HistoryController = _HistoryControllerBase with _$HistoryController;

abstract class _HistoryControllerBase with Store {
  final AddressRepository localRepository;

  _HistoryControllerBase(this.localRepository);

  @observable
  ObservableList<AddressModel> addressHistory = ObservableList<AddressModel>();

  @action
  Future<void> loadHistory() async {
    try {
      final history = await localRepository.getAddresses();
      addressHistory = ObservableList<AddressModel>.of(history);
    } catch (e) {
      addressHistory = ObservableList<AddressModel>();
    }
  }
}