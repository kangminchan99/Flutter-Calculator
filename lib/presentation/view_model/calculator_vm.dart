import 'package:flutter/material.dart';
import 'package:flutter_calculator/data/repository/calculator_repo_impl.dart';
import 'package:flutter_calculator/domain/usecase/usecase.dart';

class CalculatorViewModel extends ValueNotifier<CalculatorEntity> {
  final FetchCalculatorUsecase _fetchCalculatorUsecase;
  final SaveCalculatorUsecase _saveCalculatorUsecase;
  CalculatorViewModel(this._fetchCalculatorUsecase, this._saveCalculatorUsecase)
    : super(CalculatorEntity());
  Future<void> load() async {
    value = await _fetchCalculatorUsecase.execute();
  }

  Future<void> save() async {
    await _saveCalculatorUsecase.execute(value);
  }

  void calculate(String buttonText) {
    value.calculate(buttonText);
    notifyListeners();
  }
}
