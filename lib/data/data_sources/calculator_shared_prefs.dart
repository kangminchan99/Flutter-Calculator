import 'package:flutter_calculator/data/data_sources/local/abstract_calculator_shared_prefs.dart';
import 'package:flutter_calculator/data/model/calculator_model.dart';

class CalculatorDataSource {
  final ICalculatorLocalDataSource _localDataSource;

  CalculatorDataSource(this._localDataSource);

  Future<void> save(CalculatorModel model) {
    return _localDataSource.setString(model.result);
  }

  Future<CalculatorModel> fetch() async {
    final String value = await _localDataSource.getString() ?? '';
    return CalculatorModel(result: value);
  }
}
