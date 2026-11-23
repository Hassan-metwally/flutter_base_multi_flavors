part of '../provider_home_page.dart';

class _ProviderHomeBody extends StatefulWidget {
  const _ProviderHomeBody();

  @override
  State<_ProviderHomeBody> createState() => _ProviderHomeBodyState();
}

class _ProviderHomeBodyState extends State<_ProviderHomeBody> {
  Future<void> Function()? _refreshServiceOrders;
  Future<void> _onRefresh() {
    return Future.wait([_refreshServiceOrders?.call() ?? Future<void>.value()]);
  }

  void _bindServiceOrders(Future<void> Function()? refresh) => _refreshServiceOrders = refresh;

  @override
  Widget build(BuildContext context) {
    return LiquidPullToRefresh(
      color: AppColors.backgroundColor,
      backgroundColor: AppColors.primary,
      onRefresh: _onRefresh,
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(child: _ServiceOrdersSection(onBindRefresh: _bindServiceOrders)),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}
