abstract class StockEvent {}

class LoadStock extends StockEvent {
  final String ticker;
  LoadStock(this.ticker);
}
