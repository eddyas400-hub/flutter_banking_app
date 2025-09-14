import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constants/app_constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/account_card.dart';
import '../../widgets/transaction_item.dart';
import '../../widgets/quick_action_button.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppColors.gray50),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                decoration: const BoxDecoration(
                  color: Color(AppColors.primaryBlue),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Good Morning',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              'John Doe',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                // TODO: Implement notifications
                              },
                              icon: const Icon(
                                Icons.notifications_outlined,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                context.go('/profile');
                              },
                              icon: const CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.person,
                                  color: Color(AppColors.primaryBlue),
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ).animate().fadeIn(duration: 600.ms),
                    const SizedBox(height: 24),
                    
                    // Total Balance Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Balance',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            '\$24,567.89',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.trending_up,
                                color: const Color(AppColors.success),
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '+2.5% from last month',
                                style: TextStyle(
                                  color: const Color(AppColors.success),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ).animate().slideY(delay: 300.ms, begin: 0.3),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(AppColors.gray900),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        QuickActionButton(
                          icon: Icons.send,
                          label: 'Transfer',
                          onTap: () => context.go('/transfer'),
                        ).animate().slideX(delay: 400.ms, begin: -0.3),
                        QuickActionButton(
                          icon: Icons.call_received,
                          label: 'Receive',
                          onTap: () {
                            // TODO: Implement receive money
                          },
                        ).animate().slideX(delay: 500.ms, begin: -0.3),
                        QuickActionButton(
                          icon: Icons.payment,
                          label: 'Pay Bills',
                          onTap: () {
                            // TODO: Implement bill payment
                          },
                        ).animate().slideX(delay: 600.ms, begin: -0.3),
                        QuickActionButton(
                          icon: Icons.more_horiz,
                          label: 'More',
                          onTap: () {
                            // TODO: Show more options
                          },
                        ).animate().slideX(delay: 700.ms, begin: -0.3),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // My Accounts
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'My Accounts',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(AppColors.gray900),
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.go('/accounts'),
                          child: const Text(
                            'View All',
                            style: TextStyle(
                              color: Color(AppColors.primaryBlue),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 160,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          AccountCard(
                            accountName: 'Checking Account',
                            accountNumber: '****1234',
                            balance: 15420.50,
                            cardColor: const Color(AppColors.primaryBlue),
                          ).animate().slideX(delay: 800.ms, begin: -0.5),
                          const SizedBox(width: 16),
                          AccountCard(
                            accountName: 'Savings Account',
                            accountNumber: '****5678',
                            balance: 9147.39,
                            cardColor: const Color(AppColors.primaryGreen),
                          ).animate().slideX(delay: 900.ms, begin: -0.5),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Recent Transactions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Recent Transactions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(AppColors.gray900),
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.go('/transactions'),
                          child: const Text(
                            'View All',
                            style: TextStyle(
                              color: Color(AppColors.primaryBlue),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: [
                        TransactionItem(
                          title: 'Starbucks Coffee',
                          subtitle: 'Today, 2:30 PM',
                          amount: -4.50,
                          icon: Icons.local_cafe,
                          iconColor: const Color(AppColors.primaryOrange),
                        ).animate().slideX(delay: 1000.ms, begin: 0.3),
                        TransactionItem(
                          title: 'Salary Deposit',
                          subtitle: 'Yesterday, 9:00 AM',
                          amount: 3500.00,
                          icon: Icons.account_balance_wallet,
                          iconColor: const Color(AppColors.success),
                        ).animate().slideX(delay: 1100.ms, begin: 0.3),
                        TransactionItem(
                          title: 'Netflix Subscription',
                          subtitle: 'Dec 15, 2023',
                          amount: -15.99,
                          icon: Icons.play_circle_filled,
                          iconColor: const Color(AppColors.error),
                        ).animate().slideX(delay: 1200.ms, begin: 0.3),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 100), // Bottom padding for navigation
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          
          switch (index) {
            case 0:
              // Already on home
              break;
            case 1:
              context.go('/accounts');
              break;
            case 2:
              context.go('/transactions');
              break;
            case 3:
              context.go('/transfer');
              break;
            case 4:
              context.go('/profile');
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(AppColors.primaryBlue),
        unselectedItemColor: const Color(AppColors.gray500),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: 'Accounts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Transactions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Transfer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}