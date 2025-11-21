import 'package:flutter_calculator/domain/entities/calculator_entity.dart';

abstract class ICalculatorRepository {
  ICalculatorRepository();

  Future<void> save(CalculatorEntity entity);

  Future<CalculatorEntity> fetch();
}
