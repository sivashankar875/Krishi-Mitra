import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Cart / Checkout — matches reference invoice layout: line items,
/// coupon, price breakdown (original/delivery/GST/discount/total),
/// shipping details, and a single primary checkout button.
class CartScreen extends StatefulWidget {
  final bool embedded;
  const CartScreen({super.key, this.embedded = false});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int _quantity = 1;

  static const int _itemPrice = 100;
  static const int _delivery = 40;
  static const int _gst = 18;
  static const int _discount = 20;

  int get _itemsTotal => _itemPrice * _quantity;
  int get _total => _itemsTotal + _delivery + _gst - _discount;

  @override
  Widget build(BuildContext context) {
    final content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      children: [
        if (!widget.embedded)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              "Your Cart",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: kPrimaryGreenDark,
              ),
            ),
          ),

        // --- Line item ---
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kLine),
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: kLightGreenTint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text("🍅", style: TextStyle(fontSize: 26)),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Pomegranate",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: kTextDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Add more items",
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: kPrimaryGreenDark,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "₹$_itemsTotal",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: kTextDark,
                ),
              ),
              const SizedBox(width: 10),
              _QuantityStepper(
                value: _quantity,
                onChanged: (v) => setState(() => _quantity = v),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // --- Coupon ---
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kLine),
          ),
          child: Row(
            children: const [
              Icon(Icons.confirmation_number_outlined,
                  size: 18, color: kPrimaryGreenDark),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Apply Coupon",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: kTextDark,
                  ),
                ),
              ),
              Icon(Icons.chevron_right, color: kTextMuted),
            ],
          ),
        ),

        const SizedBox(height: 22),

        const Text(
          "Invoice",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 12),
        _InvoiceRow(label: "Original Price", value: "₹$_itemsTotal"),
        _InvoiceRow(label: "Delivery", value: "+₹$_delivery", isAccent: true),
        _InvoiceRow(label: "GST", value: "+₹$_gst", isAccent: true),
        _InvoiceRow(label: "Discount", value: "-₹$_discount", isDiscount: true),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(color: kLine, height: 1),
        ),
        _InvoiceRow(label: "Total", value: "₹$_total", isTotal: true),

        const SizedBox(height: 22),

        // --- Shipping details ---
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kLine),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Shipping Details",
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: kTextDark,
                    ),
                  ),
                  Text(
                    "Edit",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: kPrimaryGreenDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                "Ramesh Kumar",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 2),
              const Text(
                "Village Rampur, Tehsil Sadar,\nLucknow, Uttar Pradesh 226001",
                style: TextStyle(fontSize: 13, color: kTextMuted, height: 1.4),
              ),
              const SizedBox(height: 2),
              const Text(
                "+91 98765 43210",
                style: TextStyle(fontSize: 13, color: kTextMuted),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),
        const Text(
          "+ Add Delivery Instructions",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: kPrimaryGreenDark,
          ),
        ),
      ],
    );

    final checkoutButton = Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      decoration: BoxDecoration(
        color: kCard,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Order placed! 🎉"),
                backgroundColor: kPrimaryGreenDark,
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryGreen,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 0,
          ),
          child: const Text(
            "Proceed to Checkout",
            style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );

    final body = Column(
      children: [
        Expanded(child: content),
        checkoutButton,
      ],
    );

    if (widget.embedded) return body;

    return Scaffold(backgroundColor: kBgLight, body: SafeArea(child: body));
  }
}

class _InvoiceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isAccent;
  final bool isDiscount;
  final bool isTotal;

  const _InvoiceRow({
    required this.label,
    required this.value,
    this.isAccent = false,
    this.isDiscount = false,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    Color valueColor = kTextDark;
    if (isAccent) valueColor = kPriceRed;
    if (isDiscount) valueColor = kPrimaryGreenDark;
    if (isTotal) valueColor = kTextDark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 15.5 : 13.5,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500,
              color: isTotal ? kTextDark : kTextMuted,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 17 : 13.5,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w700,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const _QuantityStepper({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kPrimaryGreenDark,
        borderRadius: BorderRadius.circular(999),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _stepButton(Icons.remove, () {
            if (value > 1) onChanged(value - 1);
          }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              "$value",
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: Colors.white,
              ),
            ),
          ),
          _stepButton(Icons.add, () => onChanged(value + 1)),
        ],
      ),
    );
  }

  Widget _stepButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(icon, size: 14, color: Colors.white),
      ),
    );
  }
}
