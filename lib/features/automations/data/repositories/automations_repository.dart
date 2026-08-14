import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../domain/models/automation.dart';

///Abstrai onde/como as automações são guardadas. O Notifier e a UI
///conversam só com esta interface - trocar Hive por outro coisa no futuro
///não deveria exigir mudar mais nada além da implementação aqui dentro.

abstract class AutomationsRepository {
  List<Automation> getAll();
  void save(Automation automation);
  void delete(String id);
}

class HiveAutomationsRepository  implements AutomationsRepository {
  Box<Map> get _box => Hive.box<Map>('automations');

  @override
  List<Automation> getAll(){
    return _box.values
        .map(
            (json) =>
                Automation.fromJson(jsonDecode(jsonEncode(json)) as Map<String, dynamic>)
        ).toList();
  }

  @override
  void save(Automation automation) {
    _box.put(automation.id, automation.toJson());
  }

  @override
  void delete(String id){
    _box.delete(id);
  }
}

final automationsRepositoryProvider = Provider<AutomationsRepository>(
    (ref) => HiveAutomationsRepository(),
);

