import 'package:flutter/material.dart';
import 'package:flutter_calculator/data/data_sources/calculator_shared_prefs.dart';
import 'package:flutter_calculator/data/data_sources/local/abstract_calculator_shared_prefs.dart';
import 'package:flutter_calculator/data/repository/calculator_repo_impl.dart';
import 'package:flutter_calculator/domain/repository/abstract_calculator_repo.dart';
import 'package:flutter_calculator/domain/usecase/fetch_calculator_usecase.dart';
import 'package:flutter_calculator/domain/usecase/save_calculator_usecase.dart';
import 'package:flutter_calculator/presentation/view_model/calculator_vm.dart';
import 'package:provider/provider.dart';

class CalculatorProvider extends StatelessWidget {
  final Widget child;
  const CalculatorProvider({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ICalculatorLocalDataSource>(
          create: (_) => CalculatorLocalDataSource(),
        ),
      ],
      child: MultiProvider(
        providers: [
          Provider<CalculatorDataSource>(
            create: (context) => CalculatorDataSource(context.read()),
          ),
        ],
        child: MultiProvider(
          providers: [
            Provider<ICalculatorRepository>(
              create: (context) => CalculatorRepositoryImpl(context.read()),
            ),
          ],
          child: MultiProvider(
            providers: [
              Provider<FetchCalculatorUsecase>(
                create: (context) => FetchCalculatorUsecase(context.read()),
              ),
              Provider<SaveCalculatorUsecase>(
                create: (context) => SaveCalculatorUsecase(context.read()),
              ),
            ],
            child: MultiProvider(
              providers: [
                ChangeNotifierProvider<CalculatorViewModel>(
                  create: (context) =>
                      CalculatorViewModel(context.read(), context.read()),
                ),
              ],
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
