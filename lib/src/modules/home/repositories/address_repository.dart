import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'package:projeto_flutter/src/modules/home/model/address_model.dart';

class AddressRepository {
  final Dio dio;

  AddressRepository(this.dio);

  Future<AddressModel?> getAddress(String cep) async {
    try {
      final response = await dio.get('$cep/json');
      return AddressModel.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  Future<void> saveAddress(AddressModel address) async {
    final prefs = await SharedPreferences.getInstance();
    final addresses = prefs.getStringList('addressHistory') ?? [];
    addresses.add(jsonEncode(address.toJson()));
    await prefs.setStringList('addressHistory', addresses);
  }

  Future<List<AddressModel>> getAddresses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final addressesJson = prefs.getStringList('addressHistory') ?? [];
      
      return addressesJson.map((jsonString) {
        final Map<String, dynamic> json = jsonDecode(jsonString);
        return AddressModel.fromJson(json);
      }).toList();
    } catch (e) {
      print('Erro ao carregar endereços do histórico: $e');
      return [];
    }
  }
}