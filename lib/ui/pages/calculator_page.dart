import 'package:flutter/material.dart';
import 'package:flutter_calculator/data/data_sources/calculator_shared_prefs.dart';
import 'package:flutter_calculator/data/data_sources/local/abstract_calculator_shared_prefs.dart';
import 'package:flutter_calculator/data/repository/calculator_repo_impl.dart';
import 'package:flutter_calculator/domain/entities/calculator_entity.dart';
import 'package:flutter_calculator/domain/repository/abstract_calculator_repo.dart';
import 'package:flutter_calculator/domain/usecase/fetch_calculator_usecase.dart';
import 'package:flutter_calculator/domain/usecase/save_calculator_usecase.dart';
import 'package:flutter_calculator/presentation/view_model/calculator_vm.dart';
import 'package:flutter_calculator/ui/pages/widgets/calculator_board.dart';
import 'package:flutter_calculator/ui/pages/widgets/calculator_button.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final ICalculatorLocalDataSource _localDataSource =
      CalculatorLocalDataSource();
  late final CalculatorDataSource _dataSource = CalculatorDataSource(
    _localDataSource,
  );
  late final ICalculatorRepository _repository = CalculatorRepositoryImpl(
    _dataSource,
  );
  late final FetchCalculatorUsecase _fetchCalculatorUsecase =
      FetchCalculatorUsecase(_repository);

  late final SaveCalculatorUsecase _saveCalculatorUsecase =
      SaveCalculatorUsecase(_repository);

  late final CalculatorViewModel _viewModel = CalculatorViewModel(
    _fetchCalculatorUsecase,
    _saveCalculatorUsecase,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _viewModel.load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: SafeArea(
        child: ValueListenableBuilder<CalculatorEntity>(
          valueListenable: _viewModel,
          builder: (context, calculator, child) => Column(
            children: [
              CalculatorBoard(number: calculator.result),
              Row(
                children: [
                  Expanded(
                    child: CalculatorButton.complex(
                      text: "AC",
                      onTap: (value) => _perform(value, save: true),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.complex(
                      text: "+/-",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.complex(
                      text: "<",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.operator(
                      text: "/",
                      operator: calculator.operator,
                      onTap: (value) => _perform(value),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "7",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "8",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "9",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.operator(
                      text: "X",
                      operator: calculator.operator,
                      onTap: (value) => _perform(value),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "4",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "5",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "6",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.operator(
                      text: "-",
                      operator: calculator.operator,
                      onTap: (value) => _perform(value),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "1",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "2",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: "3",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.operator(
                      text: "+",
                      operator: calculator.operator,
                      onTap: (value) => _perform(value),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CalculatorButton.simple(
                      text: "0",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.simple(
                      text: ".",
                      onTap: (value) => _perform(value),
                    ),
                  ),
                  Expanded(
                    child: CalculatorButton.operator(
                      text: "=",
                      operator: calculator.operator,
                      onTap: (value) => _perform(value, save: true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _perform(String buttonText, {bool save = false}) async {
    _viewModel.calculate(buttonText);

    if (save) {
      await _viewModel.save();
    }
  }
}
