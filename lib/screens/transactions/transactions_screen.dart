import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constants/app_constants.dart';
import '../../widgets/transaction_item.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppColors.gray50),
      appBar: AppBar(
        title: const Text(
          'Transactions',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(AppColors.gray900),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(AppColors.gray900),
          ),
          onPressed: () => context.go('/home'),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.filter_list,
              color: Color(AppColors.primaryBlue),
            ),
            onPressed: () {
              _showFilterBottomSheet();
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.search,
              color: Color(AppColors.primaryBlue),
            ),
            onPressed: () {
              // TODO: Implement search
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(AppColors.primaryBlue),
          unselectedLabelColor: const Color(AppColors.gray500),
          indicatorColor: const Color(AppColors.primaryBlue),
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Income'),
            Tab(text: 'Expenses'),
            Tab(text: 'Transfers'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTransactionsList('all'),
          _buildTransactionsList('income'),
          _buildTransactionsList('expenses'),
          _buildTransactionsList('transfers'),
        ],
      ),
    );
  }

  Widget _buildTransactionsList(String type) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(AppColors.white),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'This Month',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(AppColors.gray600),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getMonthlyAmount(type),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _getAmountColor(type),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(AppColors.primaryBlue).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getTypeIcon(type),
                    color: const Color(AppColors.primaryBlue),
                    size: 24,
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 600.ms),
          
          const SizedBox(height: 24),
          
          // Transactions List
          const Text(
            'Recent Transactions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(AppColors.gray900),
            ),
          ),
          const SizedBox(height: 16),
          
          ..._getTransactionsForType(type).asMap().entries.map((entry) {
            final index = entry.key;
            final transaction = entry.value;
            return TransactionItem(
              title: transaction['title'],
              subtitle: transaction['subtitle'],
              amount: transaction['amount'],
              icon: transaction['icon'],
              iconColor: transaction['iconColor'],
              onTap: () {
                // TODO: Navigate to transaction details
              },
            ).animate().slideX(
              delay: Duration(milliseconds: 100 * index),
              begin: -0.3,
            );
          }).toList(),
        ],
      ),
    );
  }

  String _getMonthlyAmount(String type) {
    switch (type) {
      case 'income':
        return '+\$8,420.50';
      case 'expenses':
        return '-\$3,247.89';
      case 'transfers':
        return '\$1,200.00';
      default:
        return '\$5,172.61';
    }
  }

  Color _getAmountColor(String type) {
    switch (type) {
      case 'income':
        return const Color(AppColors.success);
      case 'expenses':
        return const Color(AppColors.error);
      default:
        return const Color(AppColors.gray900);
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'income':
        return Icons.trending_up;
      case 'expenses':
        return Icons.trending_down;
      case 'transfers':
        return Icons.swap_horiz;
      default:
        return Icons.account_balance_wallet;
    }
  }

  List<Map<String, dynamic>> _getTransactionsForType(String type) {
    final allTransactions = [
      {
        'title': 'Salary Deposit',
        'subtitle': 'Monthly salary • Today',
        'amount': 5420.50,
        'icon': Icons.work,
        'iconColor': const Color(AppColors.success),
        'type': 'income',
      },
      {
        'title': 'Grocery Store',
        'subtitle': 'Whole Foods Market • Yesterday',
        'amount': -127.89,
        'icon': Icons.shopping_cart,
        'iconColor': const Color(AppColors.warning),
        'type': 'expenses',
      },
      {
        'title': 'Transfer to Savings',
        'subtitle': 'High-Yield Savings • Dec 15',
        'amount': -1200.00,
        'icon': Icons.savings,
        'iconColor': const Color(AppColors.primaryBlue),
        'type': 'transfers',
      },
      {
        'title': 'Coffee Shop',
        'subtitle': 'Starbucks • Dec 14',
        'amount': -8.50,
        'icon': Icons.local_cafe,
        'iconColor': const Color(AppColors.warning),
        'type': 'expenses',
      },
      {
        'title': 'Freelance Payment',
        'subtitle': 'Client Project • Dec 13',
        'amount': 850.00,
        'icon': Icons.computer,
        'iconColor': const Color(AppColors.success),
        'type': 'income',
      },
      {
        'title': 'Gas Station',
        'subtitle': 'Shell • Dec 12',
        'amount': -45.20,
        'icon': Icons.local_gas_station,
        'iconColor': const Color(AppColors.error),
        'type': 'expenses',
      },
    ];

    if (type == 'all') {
      return allTransactions;
    }
    
    return allTransactions.where((t) => t['type'] == type).toList();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Color(AppColors.white),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Transactions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(AppColors.gray900),
              ),
            ),
            const SizedBox(height: 20),
            ...[('All', 'Show all transactions'),
                ('Last 7 days', 'Recent transactions'),
                ('Last 30 days', 'This month'),
                ('Last 90 days', 'Last 3 months')]
                .map((filter) => ListTile(
                      title: Text(filter.$1),
                      subtitle: Text(filter.$2),
                      trailing: _selectedFilter == filter.$1
                          ? const Icon(
                              Icons.check_circle,
                              color: Color(AppColors.primaryBlue),
                            )
                          : null,
                      onTap: () {
                        setState(() {
                          _selectedFilter = filter.$1;
                        });
                        Navigator.pop(context);
                      },
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}