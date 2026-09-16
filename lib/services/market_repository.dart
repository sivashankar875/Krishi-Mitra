import '../models/mandi_price.dart';

class MarketRepository {
  List<MandiPrice> sortByHighestPrice(List<MandiPrice> prices) {
    prices.sort((a, b) {
      final aPrice = int.tryParse(a.modalPrice) ?? 0;
      final bPrice = int.tryParse(b.modalPrice) ?? 0;
      return bPrice.compareTo(aPrice);
    });

    return prices;
  }

  List<MandiPrice> searchMarket(
    List<MandiPrice> prices,
    String keyword,
  ) {
    if (keyword.isEmpty) return prices;

    return prices.where((price) {
      return price.market.toLowerCase().contains(
            keyword.toLowerCase(),
          );
    }).toList();
  }
}