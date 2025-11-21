import 'package:flutter_calculator/domain/entities/calculator_entity.dart';
import 'package:flutter_calculator/domain/repository/abstract_calculator_repo.dart';
import 'package:flutter_calculator/utils/usecase.dart';

class SaveCalculatorUsecase implements IUseCase<void, SaveCalculatorParams> {
  final ICalculatorRepository _repository;

  SaveCalculatorUsecase(this._repository);

  @override
  Future<void> execute([SaveCalculatorParams? params]) async {
    if (params == null) return;
    return _repository.save(params.entity);
  }
}

class SaveCalculatorParams {
  final CalculatorEntity entity;

  SaveCalculatorParams(this.entity);
}
