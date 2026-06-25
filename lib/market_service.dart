import 'dart:convert';
import 'package:http/http.dart' as http;

class MarketService {
  static const String _resourceId =
      '9ef84268-d588-465a-a308-a864a43d0070';

  static const String _apiKey =
      '579b464db66ec23bdd000001cdd3946e44ce4aad7209ff7b23ac571b';

  static const String _baseUrl =
      'https://api.data.gov.in/resource';

  static Future<List<MandiPrice>> getPrices({
    required String state,
    required String district,
    required String commodity,
    String? variety,
    int limit = 200,
  }) async {
    String searchCommodity = commodity.trim();

    if (searchCommodity.toLowerCase() == 'chilli') {
      searchCommodity = 'Chilly';
    }

    if (searchCommodity.toLowerCase() == 'rice') {
      searchCommodity = 'Paddy(Dhan)';
    }

    final params = <String, String>{
      'api-key': _apiKey,
      'format': 'json',
      'limit': '$limit',
      'filters[state]': state,
      'filters[district]': district,
    };

    final url = Uri.parse(
      '$_baseUrl/$_resourceId',
    ).replace(
      queryParameters: params,
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load market prices (${response.statusCode})',
      );
    }

    final data = jsonDecode(response.body);

    final List<dynamic> records =
        data['records'] ?? [];

    print("TOTAL RECORDS = ${records.length}");

    for (var r in records.take(50)) {
      print("COMMODITY = ${r['commodity']}");
    }

    final filtered = records.where((r) {
      final commodityValue =
          (r['commodity'] ?? '')
              .toString()
              .toLowerCase();

      return commodityValue.contains(
        searchCommodity.toLowerCase(),
      );
    }).toList();

    filtered.sort((a, b) {
      final aPrice =
          int.tryParse(
                a['modal_price']?.toString() ?? '0',
              ) ??
              0;

      final bPrice =
          int.tryParse(
                b['modal_price']?.toString() ?? '0',
              ) ??
              0;

      return bPrice.compareTo(aPrice);
    });

    return filtered
        .map((r) => MandiPrice.fromJson(r))
        .toList();
  }
}

class MandiPrice {
  final String state;
  final String district;
  final String market;
  final String commodity;
  final String variety;
  final String minPrice;
  final String maxPrice;
  final String modalPrice;
  final String arrivalDate;

  MandiPrice({
    required this.state,
    required this.district,
    required this.market,
    required this.commodity,
    required this.variety,
    required this.minPrice,
    required this.maxPrice,
    required this.modalPrice,
    required this.arrivalDate,
  });

  factory MandiPrice.fromJson(Map<String, dynamic> json) {
    return MandiPrice(
      state: json['state']?.toString() ?? '',
      district: json['district']?.toString() ?? '',
      market: json['market']?.toString() ?? 'Unknown Market',
      commodity: json['commodity']?.toString() ?? '',
      variety: json['variety']?.toString() ?? 'General',
      minPrice: json['min_price']?.toString() ?? '0',
      maxPrice: json['max_price']?.toString() ?? '0',
      modalPrice: json['modal_price']?.toString() ?? '0',
      arrivalDate: json['arrival_date']?.toString() ?? '',
    );
  }
}