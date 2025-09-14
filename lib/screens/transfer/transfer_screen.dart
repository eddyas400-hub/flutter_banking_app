import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../constants/app_constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class TransferScreen extends ConsumerStatefulWidget {
  const TransferScreen({super.key});

  @override
  ConsumerState<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends ConsumerState<TransferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  final _recipientController = TextEditingController();
  
  String _selectedFromAccount = 'Primary Checking (****1234)';
  String _selectedToAccount = 'High-Yield Savings (****5678)';
  String _transferType = 'internal'; // internal, external, contact
  bool _isLoading = false;

  final List<String> _accounts = [
    'Primary Checking (****1234)',
    'High-Yield Savings (****5678)',
    'Business Checking (****9012)',
  ];

  final List<Map<String, String>> _recentContacts = [
    {'name': 'John Doe', 'account': 'john.doe@email.com'},
    {'name': 'Sarah Wilson', 'account': 'sarah.w@email.com'},
    {'name': 'Mike Johnson', 'account': '+1 (555) 123-4567'},
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    _recipientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppColors.gray50),
      appBar: AppBar(
        title: const Text(
          'Transfer Money',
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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Transfer Type Selector
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(AppColors.gray100),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildTypeButton(
                        'Internal',
                        'internal',
                        Icons.swap_horiz,
                      ),
                    ),
                    Expanded(
                      child: _buildTypeButton(
                        'External',
                        'external',
                        Icons.send,
                      ),
                    ),
                    Expanded(
                      child: _buildTypeButton(
                        'Contact',
                        'contact',
                        Icons.person,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms),
              
              const SizedBox(height: 32),
              
              // From Account
              const Text(
                'From Account',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(AppColors.gray900),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(AppColors.white),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(AppColors.gray200),
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedFromAccount,
                    isExpanded: true,
                    items: _accounts.map((account) {
                      return DropdownMenuItem(
                        value: account,
                        child: Text(account),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedFromAccount = value!;
                      });
                    },
                  ),
                ),
              ).animate().slideX(delay: 200.ms, begin: -0.3),
              
              const SizedBox(height: 24),
              
              // To Account/Recipient
              Text(
                _transferType == 'internal' ? 'To Account' : 'Recipient',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(AppColors.gray900),
                ),
              ),
              const SizedBox(height: 12),
              
              if (_transferType == 'internal')
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(AppColors.white),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(AppColors.gray200),
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedToAccount,
                      isExpanded: true,
                      items: _accounts
                          .where((account) => account != _selectedFromAccount)
                          .map((account) {
                        return DropdownMenuItem(
                          value: account,
                          child: Text(account),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedToAccount = value!;
                        });
                      },
                    ),
                  ),
                ).animate().slideX(delay: 300.ms, begin: -0.3)
              else
                Column(
                  children: [
                    CustomTextField(
                      controller: _recipientController,
                      label: _transferType == 'external'
                          ? 'Account Number or Email'
                          : 'Contact Name or Phone',
                      hintText: _transferType == 'external'
                          ? 'Enter account number or email'
                          : 'Enter contact name or phone',
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Please enter recipient information';
                        }
                        return null;
                      },
                    ).animate().slideX(delay: 300.ms, begin: -0.3),
                    
                    if (_transferType == 'contact' && _recentContacts.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Recent Contacts',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(AppColors.gray700),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._recentContacts.map((contact) => 
                        ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(AppColors.primaryBlue).withOpacity(0.1),
                            child: Text(
                              contact['name']![0],
                              style: const TextStyle(
                                color: Color(AppColors.primaryBlue),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(contact['name']!),
                          subtitle: Text(contact['account']!),
                          onTap: () {
                            _recipientController.text = contact['account']!;
                          },
                        ),
                      ).toList(),
                    ],
                  ],
                ),
              
              const SizedBox(height: 24),
              
              // Amount
              const Text(
                'Amount',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(AppColors.gray900),
                ),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _amountController,
                label: 'Transfer Amount',
                hintText: '0.00',
                keyboardType: TextInputType.number,
                prefixIcon: Icons.attach_money,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value!);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount';
                  }
                  if (amount > 10000) {
                    return 'Amount exceeds daily limit';
                  }
                  return null;
                },
              ).animate().slideX(delay: 400.ms, begin: -0.3),
              
              const SizedBox(height: 24),
              
              // Note (Optional)
              const Text(
                'Note (Optional)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(AppColors.gray900),
                ),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _noteController,
                label: 'Add a note',
                hintText: 'What\'s this transfer for?',
                maxLines: 3,
              ).animate().slideX(delay: 500.ms, begin: -0.3),
              
              const SizedBox(height: 32),
              
              // Transfer Summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(AppColors.primaryBlue).withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(AppColors.primaryBlue).withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Transfer Summary',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(AppColors.gray900),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Transfer Fee:',
                          style: TextStyle(
                            color: Color(AppColors.gray600),
                          ),
                        ),
                        Text(
                          _transferType == 'internal' ? 'Free' : '\$2.50',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(AppColors.gray900),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Processing Time:',
                          style: TextStyle(
                            color: Color(AppColors.gray600),
                          ),
                        ),
                        Text(
                          'Instant',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(AppColors.success),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms),
              
              const SizedBox(height: 32),
              
              // Transfer Button
              CustomButton(
                text: 'Transfer Money',
                onPressed: _isLoading ? null : _handleTransfer,
                isLoading: _isLoading,
              ).animate().slideY(delay: 700.ms, begin: 0.3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String label, String type, IconData icon) {
    final isSelected = _transferType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _transferType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(AppColors.white)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? const Color(AppColors.primaryBlue)
                  : const Color(AppColors.gray500),
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? const Color(AppColors.primaryBlue)
                    : const Color(AppColors.gray500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleTransfer() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(AppColors.success).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Color(AppColors.success),
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Transfer Successful!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(AppColors.gray900),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your transfer of \$${_amountController.text} has been completed.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(AppColors.gray600),
                ),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Done',
                onPressed: () {
                  Navigator.of(context).pop();
                  context.go('/home');
                },
              ),
            ],
          ),
        ),
      );
    }
  }
}