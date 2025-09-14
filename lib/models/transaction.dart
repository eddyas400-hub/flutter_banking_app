import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'transaction.g.dart';

@HiveType(typeId: 3)
enum TransactionType {
  @HiveField(0)
  debit,
  @HiveField(1)
  credit,
  @HiveField(2)
  transfer,
  @HiveField(3)
  payment,
  @HiveField(4)
  deposit,
  @HiveField(5)
  withdrawal,
}

@HiveType(typeId: 4)
enum TransactionStatus {
  @HiveField(0)
  pending,
  @HiveField(1)
  completed,
  @HiveField(2)
  failed,
  @HiveField(3)
  cancelled,
}

@HiveType(typeId: 5)
enum TransactionCategory {
  @HiveField(0)
  food,
  @HiveField(1)
  transport,
  @HiveField(2)
  shopping,
  @HiveField(3)
  entertainment,
  @HiveField(4)
  bills,
  @HiveField(5)
  healthcare,
  @HiveField(6)
  education,
  @HiveField(7)
  travel,
  @HiveField(8)
  investment,
  @HiveField(9)
  salary,
  @HiveField(10)
  other,
}

@HiveType(typeId: 2)
@JsonSerializable()
class Transaction {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String accountId;
  
  @HiveField(2)
  final String? toAccountId;
  
  @HiveField(3)
  final double amount;
  
  @HiveField(4)
  final TransactionType type;
  
  @HiveField(5)
  final TransactionStatus status;
  
  @HiveField(6)
  final TransactionCategory category;
  
  @HiveField(7)
  final String description;
  
  @HiveField(8)
  final String? reference;
  
  @HiveField(9)
  final DateTime createdAt;
  
  @HiveField(10)
  final DateTime? processedAt;
  
  @HiveField(11)
  final String currency;
  
  @HiveField(12)
  final String? merchantName;
  
  @HiveField(13)
  final String? location;
  
  @HiveField(14)
  final double? balanceAfter;

  const Transaction({
    required this.id,
    required this.accountId,
    this.toAccountId,
    required this.amount,
    required this.type,
    required this.status,
    required this.category,
    required this.description,
    this.reference,
    required this.createdAt,
    this.processedAt,
    this.currency = 'USD',
    this.merchantName,
    this.location,
    this.balanceAfter,
  });

  String get formattedAmount {
    final sign = type == TransactionType.debit || type == TransactionType.withdrawal ? '-' : '+';
    return '$sign\$${amount.toStringAsFixed(2)}';
  }
  
  String get displayAmount {
    return '\$${amount.toStringAsFixed(2)}';
  }
  
  String get typeDisplayName {
    switch (type) {
      case TransactionType.debit:
        return 'Debit';
      case TransactionType.credit:
        return 'Credit';
      case TransactionType.transfer:
        return 'Transfer';
      case TransactionType.payment:
        return 'Payment';
      case TransactionType.deposit:
        return 'Deposit';
      case TransactionType.withdrawal:
        return 'Withdrawal';
    }
  }
  
  String get categoryDisplayName {
    switch (category) {
      case TransactionCategory.food:
        return 'Food & Dining';
      case TransactionCategory.transport:
        return 'Transportation';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.bills:
        return 'Bills & Utilities';
      case TransactionCategory.healthcare:
        return 'Healthcare';
      case TransactionCategory.education:
        return 'Education';
      case TransactionCategory.travel:
        return 'Travel';
      case TransactionCategory.investment:
        return 'Investment';
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.other:
        return 'Other';
    }
  }
  
  String get statusDisplayName {
    switch (status) {
      case TransactionStatus.pending:
        return 'Pending';
      case TransactionStatus.completed:
        return 'Completed';
      case TransactionStatus.failed:
        return 'Failed';
      case TransactionStatus.cancelled:
        return 'Cancelled';
    }
  }
  
  bool get isDebit => type == TransactionType.debit || type == TransactionType.withdrawal;
  bool get isCredit => type == TransactionType.credit || type == TransactionType.deposit;

  factory Transaction.fromJson(Map<String, dynamic> json) => _$TransactionFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionToJson(this);

  Transaction copyWith({
    String? id,
    String? accountId,
    String? toAccountId,
    double? amount,
    TransactionType? type,
    TransactionStatus? status,
    TransactionCategory? category,
    String? description,
    String? reference,
    DateTime? createdAt,
    DateTime? processedAt,
    String? currency,
    String? merchantName,
    String? location,
    double? balanceAfter,
  }) {
    return Transaction(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      toAccountId: toAccountId ?? this.toAccountId,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      status: status ?? this.status,
      category: category ?? this.category,
      description: description ?? this.description,
      reference: reference ?? this.reference,
      createdAt: createdAt ?? this.createdAt,
      processedAt: processedAt ?? this.processedAt,
      currency: currency ?? this.currency,
      merchantName: merchantName ?? this.merchantName,
      location: location ?? this.location,
      balanceAfter: balanceAfter ?? this.balanceAfter,
    );
  }
}