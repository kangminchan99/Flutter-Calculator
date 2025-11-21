import 'package:flutter/material.dart';

import 'package:flutter_calculator/domain/entities/calculator_entity.dart';
import 'package:flutter_calculator/domain/usecase/fetch_calculator_usecase.dart';
import 'package:flutter_calculator/domain/usecase/save_calculator_usecase.dart';

class CalculatorViewModel extends ValueNotifier<CalculatorEntity> {
  final FetchCalculatorUsecase _fetchCalculatorUsecase;
  final SaveCalculatorUsecase _saveCalculatorUsecase;
  CalculatorViewModel(this._fetchCalculatorUsecase, this._saveCalculatorUsecase)
    : super(CalculatorEntity());
  Future<void> load() async {
    value = await _fetchCalculatorUsecase.execute();
  }

  Future<void> save() async {
    final SaveCalculatorParams params = SaveCalculatorParams(value);

    await _saveCalculatorUsecase.execute(params);
  }

  void calculate(String buttonText) {
    value.calculate(buttonText);
    notifyListeners();
  }
}
