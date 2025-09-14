import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'account.g.dart';

@HiveType(typeId: 6)
enum AccountType {
  @HiveField(0)
  checking,
  @HiveField(1)
  savings,
  @HiveField(2)
  credit,
  @HiveField(3)
  investment,
}

@HiveType(typeId: 1)
@JsonSerializable()
class Account {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String userId;
  
  @HiveField(2)
  final String accountNumber;
  
  @HiveField(3)
  final String accountName;
  
  @HiveField(4)
  final AccountType type;
  
  @HiveField(5)
  final double balance;
  
  @HiveField(6)
  final double availableBalance;
  
  @HiveField(7)
  final String currency;
  
  @HiveField(8)
  final bool isActive;
  
  @HiveField(9)
  final DateTime createdAt;
  
  @HiveField(10)
  final DateTime lastUpdated;
  
  @HiveField(11)
  final double? creditLimit;
  
  @HiveField(12)
  final double? interestRate;

  const Account({
    required this.id,
    required this.userId,
    required this.accountNumber,
    required this.accountName,
    required this.type,
    required this.balance,
    required this.availableBalance,
    this.currency = 'USD',
    this.isActive = true,
    required this.createdAt,
    required this.lastUpdated,
    this.creditLimit,
    this.interestRate,
  });

  String get formattedBalance {
    return '\$${balance.toStringAsFixed(2)}';
  }
  
  String get formattedAvailableBalance {
    return '\$${availableBalance.toStringAsFixed(2)}';
  }
  
  String get maskedAccountNumber {
    if (accountNumber.length < 4) return accountNumber;
    return '**** **** **** ${accountNumber.substring(accountNumber.length - 4)}';
  }
  
  String get typeDisplayName {
    switch (type) {
      case AccountType.checking:
        return 'Checking';
      case AccountType.savings:
        return 'Savings';
      case AccountType.credit:
        return 'Credit Card';
      case AccountType.investment:
        return 'Investment';
    }
  }

  factory Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);
  Map<String, dynamic> toJson() => _$AccountToJson(this);

  Account copyWith({
    String? id,
    String? userId,
    String? accountNumber,
    String? accountName,
    AccountType? type,
    double? balance,
    double? availableBalance,
    String? currency,
    bool? isActive,
    DateTime? createdAt,
    DateTime? lastUpdated,
    double? creditLimit,
    double? interestRate,
  }) {
    return Account(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      accountNumber: accountNumber ?? this.accountNumber,
      accountName: accountName ?? this.accountName,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      availableBalance: availableBalance ?? this.availableBalance,
      currency: currency ?? this.currency,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      creditLimit: creditLimit ?? this.creditLimit,
      interestRate: interestRate ?? this.interestRate,
    );
  }
}