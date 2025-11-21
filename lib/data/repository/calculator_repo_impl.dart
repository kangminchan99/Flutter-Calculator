import 'package:flutter_calculator/data/data_sources/calculator_shared_prefs.dart';
import 'package:flutter_calculator/data/model/calculator_model.dart';
import 'package:flutter_calculator/domain/entities/calculator_entity.dart';
import 'package:flutter_calculator/domain/repository/abstract_calculator_repo.dart';

class CalculatorRepositoryImpl implements ICalculatorRepository {
  final CalculatorDataSource _dataSource;

  CalculatorRepositoryImpl(this._dataSource);

  @override
  Future<void> save(CalculatorEntity entity) {
    return _dataSource.save(entity.toModel());
  }

  @override
  Future<CalculatorEntity> fetch() async {
    final CalculatorModel model = await _dataSource.fetch();
    return model.toEntity();
  }
}

extension on CalculatorModel {
  CalculatorEntity toEntity() {
    return CalculatorEntity(result: result);
  }
}

extension on CalculatorEntity {
  CalculatorModel toModel() {
    return CalculatorModel(result: result);
  }
}
