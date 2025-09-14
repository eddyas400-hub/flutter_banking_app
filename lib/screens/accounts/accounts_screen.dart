import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constants/app_constants.dart';
import '../../widgets/account_card.dart';

class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(AppColors.gray50),
      appBar: AppBar(
        title: const Text(
          'My Accounts',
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
              Icons.add,
              color: Color(AppColors.primaryBlue),
            ),
            onPressed: () {
              // TODO: Add new account
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Balance Summary
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Balance Across All Accounts',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(AppColors.gray600),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '\$24,567.89',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(AppColors.gray900),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Available',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(AppColors.gray500),
                              ),
                            ),
                            const Text(
                              '\$22,147.39',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(AppColors.success),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Pending',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(AppColors.gray500),
                              ),
                            ),
                            const Text(
                              '\$2,420.50',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(AppColors.warning),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms),
            
            const SizedBox(height: 32),
            
            // Account Cards
            const Text(
              'Your Accounts',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(AppColors.gray900),
              ),
            ),
            const SizedBox(height: 16),
            
            AccountCard(
              accountName: 'Primary Checking',
              accountNumber: '****1234',
              balance: 15420.50,
              cardColor: const Color(AppColors.primaryBlue),
              onTap: () {
                // TODO: Navigate to account details
              },
            ).animate().slideX(delay: 300.ms, begin: -0.3),
            
            const SizedBox(height: 16),
            
            AccountCard(
              accountName: 'High-Yield Savings',
              accountNumber: '****5678',
              balance: 9147.39,
              cardColor: const Color(AppColors.primaryGreen),
              onTap: () {
                // TODO: Navigate to account details
              },
            ).animate().slideX(delay: 400.ms, begin: -0.3),
            
            const SizedBox(height: 16),
            
            // Add Account Card
            GestureDetector(
              onTap: () {
                // TODO: Add new account flow
              },
              child: Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  color: const Color(AppColors.gray100),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(AppColors.gray300),
                    style: BorderStyle.solid,
                    width: 2,
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline,
                      size: 48,
                      color: Color(AppColors.gray500),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Add New Account',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(AppColors.gray600),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Open a new checking or savings account',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(AppColors.gray500),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ).animate().slideX(delay: 500.ms, begin: -0.3),
          ],
        ),
      ),
    );
  }
}