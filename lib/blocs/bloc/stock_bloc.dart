// lib/blocs/stock/stock_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/stock_service.dart';
import 'stock_event.dart';
import 'stock_state.dart';

class StockBloc extends Bloc<StockEvent, StockState> {
  final StockService _stockService;

  StockBloc(this._stockService) : super(StockInitial()) {
    on<LoadStock>(_onLoadStock);
  }

  Future<void> _onLoadStock(LoadStock event, Emitter<StockState> emit) async {
    emit(StockLoading());
    try {
      final stock = await _stockService.fetchStock(event.ticker);
      emit(StockLoaded(stock));
    } catch (e) {
      emit(StockError(e.toString()));
    }
  }
}
