import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/cards/card_detail_screen.dart';
import '../features/cards/card_form_screen.dart';
import '../features/cards/card_list_screen.dart';
import '../features/cash_flow/cash_flow_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/schedule/schedule_screen.dart';
import '../features/settings/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => _ScaffoldWithNav(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/cards',
          builder: (context, state) => const CardListScreen(),
          routes: [
            GoRoute(
              path: 'new',
              builder: (context, state) => const CardFormScreen(),
            ),
            GoRoute(
              path: ':id',
              builder: (context, state) =>
                  CardDetailScreen(cardId: state.pathParameters['id']!),
              routes: [
                GoRoute(
                  path: 'edit',
                  builder: (context, state) => CardFormScreen(
                    cardId: state.pathParameters['id'],
                  ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: '/cash-flow',
          builder: (context, state) => const CashFlowScreen(),
        ),
        GoRoute(
          path: '/schedule',
          builder: (context, state) => const ScheduleScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);

class _ScaffoldWithNav extends StatelessWidget {
  const _ScaffoldWithNav({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexForLocation(location),
        onTap: (index) => _navigateTo(context, index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_outlined),
            activeIcon: Icon(Icons.credit_card),
            label: 'Cards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            activeIcon: Icon(Icons.account_balance_wallet),
            label: 'Cash Flow',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            activeIcon: Icon(Icons.calendar_month),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  int _indexForLocation(String location) {
    if (location.startsWith('/cards')) return 1;
    if (location.startsWith('/cash-flow')) return 2;
    if (location.startsWith('/schedule')) return 3;
    if (location.startsWith('/settings')) return 4;
    return 0;
  }

  void _navigateTo(BuildContext context, int index) {
    final paths = ['/', '/cards', '/cash-flow', '/schedule', '/settings'];
    context.go(paths[index]);
  }
}
