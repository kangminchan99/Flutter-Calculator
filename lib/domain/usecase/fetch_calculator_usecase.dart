import 'package:flutter_calculator/domain/entities/calculator_entity.dart';
import 'package:flutter_calculator/domain/repository/abstract_calculator_repo.dart';
import 'package:flutter_calculator/utils/usecase.dart';

class FetchCalculatorUsecase implements IUseCase<CalculatorEntity, void> {
  final ICalculatorRepository _repository;

  FetchCalculatorUsecase(this._repository);

  @override
  Future<CalculatorEntity> execute([void params]) async {
    return _repository.fetch();
  }
}
