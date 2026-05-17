import 'package:app_bur/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

enum PaymentMethod { cashOnDelivery, debitCard }

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  PaymentMethod _method = PaymentMethod.cashOnDelivery;
  bool _saveCardDetails = false;

  final double _order = 16.48;
  final double _taxes = 0.30;
  final double _deliveryFees = 1.50;

  double get _total => _order + _taxes + _deliveryFees;

  @override
  Widget build(BuildContext context) {
    final totalText = _total.toStringAsFixed(2);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(8),
            const Text(
              'Order summary',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Gap(14),
            _SummaryRow(label: 'Order', value: '\$16.48'),
            const Gap(10),
            _SummaryRow(label: 'Taxes', value: '\$0.3'),
            const Gap(10),
            _SummaryRow(label: 'Delivery fees', value: '\$1.5'),
            const Gap(16),
            const Divider(height: 1),
            const Gap(12),
            _SummaryRow(
              label: 'Total:',
              value: '\$$totalText',
              bold: true,
              labelColor: Colors.black,
              valueColor: Colors.black,
            ),
            const Gap(14),
            _SummaryRow(
              label: 'Estimated delivery time:',
              value: '15 - 30 mins',
              labelColor: Colors.black,
              valueColor: Colors.black,
              small: true,
            ),
            const Gap(26),
            const Text(
              'Payment ',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Gap(14),
            _PaymentCard(
              selected: _method == PaymentMethod.cashOnDelivery,
              title: 'Cash on Delivery',
              leading: Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Center(
                  child: Text(
                    '\$',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              onTap: () =>
                  setState(() => _method = PaymentMethod.cashOnDelivery),
            ),
            const Gap(14),
            _PaymentCard(
              selected: _method == PaymentMethod.debitCard,
              title: 'Debit card',
              subtitle: '3566 **** **** 0505',
              leading: const _VisaLogo(),
              onTap: () => setState(() => _method = PaymentMethod.debitCard),
            ),
            const Gap(10),
            InkWell(
              onTap: () => setState(() => _saveCardDetails = !_saveCardDetails),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    SizedBox(
                      height: 18,
                      width: 18,
                      child: Checkbox(
                        value: _saveCardDetails,
                        onChanged: (v) =>
                            setState(() => _saveCardDetails = v ?? false),
                        activeColor: Colors.blue,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                    const Gap(10),
                    const Expanded(
                      child: Text(
                        'Save card details for future payments',
                        style: TextStyle(fontSize: 12.5, color: Colors.black54),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Total price',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                      const Gap(4),
                      Text(
                        '\$$totalText',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 52,
                    width: 160,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Pay Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.small = false,
    this.labelColor,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool bold;
  final bool small;
  final Color? labelColor;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      fontSize: small ? 12.5 : 13.5,
      color: labelColor ?? Colors.black54,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );
    final valueStyle = TextStyle(
      fontSize: small ? 12.5 : 13.5,
      color: valueColor ?? Colors.black54,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );

    return Row(
      children: [
        Text(label, style: labelStyle),
        const Spacer(),
        Text(value, style: valueStyle),
      ],
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({
    required this.selected,
    required this.title,
    required this.leading,
    required this.onTap,
    this.subtitle,
  });

  final bool selected;
  final String title;
  final String? subtitle;
  final Widget leading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = selected ? const Color(0xFF3B2F2F) : Colors.white;
    final fg = selected ? Colors.white : Colors.black;
    final border = selected ? Colors.transparent : Colors.black12;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      elevation: selected ? 6 : 2,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              leading,
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: fg,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const Gap(2),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          color: selected ? Colors.white70 : Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _RadioDot(selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.selected});
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 18,
      width: 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? Colors.white : Colors.black12,
          width: 2,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}

class _VisaLogo extends StatelessWidget {
  const _VisaLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'VISA',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A56C5),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
