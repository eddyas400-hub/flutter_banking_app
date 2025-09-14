import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constants/app_constants.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(AppColors.gray50),
      appBar: AppBar(
        title: const Text(
          'Profile',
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
              Icons.edit,
              color: Color(AppColors.primaryBlue),
            ),
            onPressed: () {
              // TODO: Navigate to edit profile
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          children: [
            // Profile Header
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
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(AppColors.primaryBlue).withOpacity(0.1),
                        child: const Text(
                          'JD',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Color(AppColors.primaryBlue),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(AppColors.primaryBlue),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(AppColors.white),
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Color(AppColors.white),
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'John Doe',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(AppColors.gray900),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'john.doe@email.com',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(AppColors.gray600),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(AppColors.primaryGreen).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Premium Member',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(AppColors.primaryGreen),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms),
            
            const SizedBox(height: 24),
            
            // Account Information
            _buildSection(
              'Account Information',
              [
                _buildListItem(
                  Icons.person_outline,
                  'Personal Information',
                  'Update your personal details',
                  () {},
                ),
                _buildListItem(
                  Icons.security,
                  'Security Settings',
                  'Password, biometrics, and 2FA',
                  () {},
                ),
                _buildListItem(
                  Icons.notifications_outlined,
                  'Notifications',
                  'Manage your notification preferences',
                  () {},
                ),
                _buildListItem(
                  Icons.privacy_tip_outlined,
                  'Privacy Settings',
                  'Control your data and privacy',
                  () {},
                ),
              ],
            ).animate().slideX(delay: 200.ms, begin: -0.3),
            
            const SizedBox(height: 24),
            
            // Banking Services
            _buildSection(
              'Banking Services',
              [
                _buildListItem(
                  Icons.credit_card,
                  'Cards & Payments',
                  'Manage your cards and payment methods',
                  () {},
                ),
                _buildListItem(
                  Icons.account_balance,
                  'Account Statements',
                  'Download and view statements',
                  () {},
                ),
                _buildListItem(
                  Icons.receipt_long,
                  'Transaction Limits',
                  'View and modify transaction limits',
                  () {},
                ),
                _buildListItem(
                  Icons.support_agent,
                  'Customer Support',
                  'Get help and contact support',
                  () {},
                ),
              ],
            ).animate().slideX(delay: 300.ms, begin: -0.3),
            
            const SizedBox(height: 24),
            
            // App Settings
            _buildSection(
              'App Settings',
              [
                _buildListItem(
                  Icons.dark_mode_outlined,
                  'Dark Mode',
                  'Switch between light and dark themes',
                  () {},
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {
                      // TODO: Implement theme switching
                    },
                    activeColor: const Color(AppColors.primaryBlue),
                  ),
                ),
                _buildListItem(
                  Icons.language,
                  'Language',
                  'English (US)',
                  () {},
                ),
                _buildListItem(
                  Icons.info_outline,
                  'About',
                  'App version and information',
                  () {},
                ),
                _buildListItem(
                  Icons.help_outline,
                  'Help & FAQ',
                  'Get answers to common questions',
                  () {},
                ),
              ],
            ).animate().slideX(delay: 400.ms, begin: -0.3),
            
            const SizedBox(height: 32),
            
            // Logout Button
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
              child: GestureDetector(
                onTap: () {
                  _showLogoutDialog(context);
                },
                child: const Row(
                  children: [
                    Icon(
                      Icons.logout,
                      color: Color(AppColors.error),
                      size: 24,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sign Out',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(AppColors.error),
                            ),
                          ),
                          Text(
                            'Sign out of your account',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(AppColors.gray500),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Color(AppColors.error),
                      size: 16,
                    ),
                  ],
                ),
              ),
            ).animate().slideY(delay: 500.ms, begin: 0.3),
            
            const SizedBox(height: 24),
            
            // App Version
            const Text(
              'SecureBank v1.0.0',
              style: TextStyle(
                fontSize: 12,
                color: Color(AppColors.gray400),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Container(
      width: double.infinity,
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
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(AppColors.gray900),
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildListItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    Widget? trailing,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Color(AppColors.gray100),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(AppColors.gray100),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: const Color(AppColors.gray600),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(AppColors.gray900),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(AppColors.gray500),
                    ),
                  ),
                ],
              ),
            ),
            trailing ??
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(AppColors.gray400),
                  size: 16,
                ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Sign Out',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(AppColors.gray900),
          ),
        ),
        content: const Text(
          'Are you sure you want to sign out of your account?',
          style: TextStyle(
            color: Color(AppColors.gray600),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(AppColors.gray600),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/login');
            },
            child: const Text(
              'Sign Out',
              style: TextStyle(
                color: Color(AppColors.error),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}