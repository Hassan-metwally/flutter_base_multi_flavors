part of '../provider_home_page.dart';

class _ServiceOrdersSection extends StatefulWidget {
  const _ServiceOrdersSection({this.onBindRefresh});

  final void Function(Future<void> Function()? refresh)? onBindRefresh;

  @override
  State<_ServiceOrdersSection> createState() => _ServiceOrdersSectionState();
}

class _ServiceOrdersSectionState extends State<_ServiceOrdersSection> {
  @override
  void dispose() {
    widget.onBindRefresh?.call(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // return ProviderHomeServiceOrders();
    return const SizedBox();
  }
}
