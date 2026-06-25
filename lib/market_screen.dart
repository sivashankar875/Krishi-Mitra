import 'package:flutter/material.dart';
import 'market_service.dart';
import 'price_detail_screen.dart';

class MarketScreen extends StatefulWidget {
  final String stateName;
  final String districtName;
  final String cropName;
  final String varietyName;

  const MarketScreen({
    super.key,
    required this.stateName,
    required this.districtName,
    required this.cropName,
    required this.varietyName,
  });

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  bool _loading = true;
  String? _error;
  List<MandiPrice> _prices = [];

  String get _commodityName {
    final cleaned = widget.cropName.replaceAll(
      RegExp(r'[^\x00-\x7F]+'),
      '',
    ).trim();
    return cleaned;
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final prices = await MarketService.getPrices(
        state: widget.stateName,
        district: widget.districtName,
        commodity: _commodityName,
        variety: widget.varietyName,
      );
      if (!mounted) return;
      setState(() {
        _prices = prices;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.districtName),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? _ErrorView(message: _error!, onRetry: _load)
              : _prices.isEmpty
                  ? _EmptyView(
                      cropName: widget.cropName,
                      districtName: widget.districtName,
                      onRetry: _load,
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: _prices.length,
                      itemBuilder: (context, index) {
                        final price = _prices[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: const Icon(Icons.storefront, color: Colors.green),
                            title: Text(
                              price.market,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              "Modal price: ₹${price.modalPrice}  •  Updated: ${price.arrivalDate}",
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PriceDetailScreen(
                                    cropName: widget.cropName,
                                    varietyName: widget.varietyName,
                                    price: price,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 44, color: Colors.redAccent),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: const Text("Try Again")),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final String cropName;
  final String districtName;
  final VoidCallback onRetry;
  const _EmptyView({
    required this.cropName,
    required this.districtName,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 44, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              "No price records found for $cropName in $districtName today.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            const Text(
              "Mandi data is reported daily by local markets — try another "
              "nearby district, or check back tomorrow.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: const Text("Try Again")),
          ],
        ),
      ),
    );
  }
}