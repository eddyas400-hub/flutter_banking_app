// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TransactionAdapter extends TypeAdapter<Transaction> {
  @override
  final int typeId = 2;

  @override
  Transaction read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Transaction(
      id: fields[0] as String,
      accountId: fields[1] as String,
      toAccountId: fields[2] as String?,
      amount: fields[3] as double,
      type: fields[4] as TransactionType,
      status: fields[5] as TransactionStatus,
      category: fields[6] as TransactionCategory,
      description: fields[7] as String,
      reference: fields[8] as String?,
      createdAt: fields[9] as DateTime,
      processedAt: fields[10] as DateTime?,
      currency: fields[11] as String,
      merchantName: fields[12] as String?,
      location: fields[13] as String?,
      balanceAfter: fields[14] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, Transaction obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.accountId)
      ..writeByte(2)
      ..write(obj.toAccountId)
      ..writeByte(3)
      ..write(obj.amount)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.status)
      ..writeByte(6)
      ..write(obj.category)
      ..writeByte(7)
      ..write(obj.description)
      ..writeByte(8)
      ..write(obj.reference)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.processedAt)
      ..writeByte(11)
      ..write(obj.currency)
      ..writeByte(12)
      ..write(obj.merchantName)
      ..writeByte(13)
      ..write(obj.location)
      ..writeByte(14)
      ..write(obj.balanceAfter);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransactionTypeAdapter extends TypeAdapter<TransactionType> {
  @override
  final int typeId = 3;

  @override
  TransactionType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TransactionType.debit;
      case 1:
        return TransactionType.credit;
      case 2:
        return TransactionType.transfer;
      case 3:
        return TransactionType.payment;
      case 4:
        return TransactionType.deposit;
      case 5:
        return TransactionType.withdrawal;
      default:
        return TransactionType.debit;
    }
  }

  @override
  void write(BinaryWriter writer, TransactionType obj) {
    switch (obj) {
      case TransactionType.debit:
        writer.writeByte(0);
        break;
      case TransactionType.credit:
        writer.writeByte(1);
        break;
      case TransactionType.transfer:
        writer.writeByte(2);
        break;
      case TransactionType.payment:
        writer.writeByte(3);
        break;
      case TransactionType.deposit:
        writer.writeByte(4);
        break;
      case TransactionType.withdrawal:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransactionStatusAdapter extends TypeAdapter<TransactionStatus> {
  @override
  final int typeId = 4;

  @override
  TransactionStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TransactionStatus.pending;
      case 1:
        return TransactionStatus.completed;
      case 2:
        return TransactionStatus.failed;
      case 3:
        return TransactionStatus.cancelled;
      default:
        return TransactionStatus.pending;
    }
  }

  @override
  void write(BinaryWriter writer, TransactionStatus obj) {
    switch (obj) {
      case TransactionStatus.pending:
        writer.writeByte(0);
        break;
      case TransactionStatus.completed:
        writer.writeByte(1);
        break;
      case TransactionStatus.failed:
        writer.writeByte(2);
        break;
      case TransactionStatus.cancelled:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransactionCategoryAdapter extends TypeAdapter<TransactionCategory> {
  @override
  final int typeId = 5;

  @override
  TransactionCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TransactionCategory.food;
      case 1:
        return TransactionCategory.transport;
      case 2:
        return TransactionCategory.shopping;
      case 3:
        return TransactionCategory.entertainment;
      case 4:
        return TransactionCategory.bills;
      case 5:
        return TransactionCategory.healthcare;
      case 6:
        return TransactionCategory.education;
      case 7:
        return TransactionCategory.travel;
      case 8:
        return TransactionCategory.investment;
      case 9:
        return TransactionCategory.salary;
      case 10:
        return TransactionCategory.other;
      default:
        return TransactionCategory.food;
    }
  }

  @override
  void write(BinaryWriter writer, TransactionCategory obj) {
    switch (obj) {
      case TransactionCategory.food:
        writer.writeByte(0);
        break;
      case TransactionCategory.transport:
        writer.writeByte(1);
        break;
      case TransactionCategory.shopping:
        writer.writeByte(2);
        break;
      case TransactionCategory.entertainment:
        writer.writeByte(3);
        break;
      case TransactionCategory.bills:
        writer.writeByte(4);
        break;
      case TransactionCategory.healthcare:
        writer.writeByte(5);
        break;
      case TransactionCategory.education:
        writer.writeByte(6);
        break;
      case TransactionCategory.travel:
        writer.writeByte(7);
        break;
      case TransactionCategory.investment:
        writer.writeByte(8);
        break;
      case TransactionCategory.salary:
        writer.writeByte(9);
        break;
      case TransactionCategory.other:
        writer.writeByte(10);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Transaction _$TransactionFromJson(Map<String, dynamic> json) => Transaction(
      id: json['id'] as String,
      accountId: json['accountId'] as String,
      toAccountId: json['toAccountId'] as String?,
      amount: (json['amount'] as num).toDouble(),
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      status: $enumDecode(_$TransactionStatusEnumMap, json['status']),
      category: $enumDecode(_$TransactionCategoryEnumMap, json['category']),
      description: json['description'] as String,
      reference: json['reference'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      processedAt: json['processedAt'] == null
          ? null
          : DateTime.parse(json['processedAt'] as String),
      currency: json['currency'] as String? ?? 'USD',
      merchantName: json['merchantName'] as String?,
      location: json['location'] as String?,
      balanceAfter: (json['balanceAfter'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TransactionToJson(Transaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'accountId': instance.accountId,
      'toAccountId': instance.toAccountId,
      'amount': instance.amount,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'status': _$TransactionStatusEnumMap[instance.status]!,
      'category': _$TransactionCategoryEnumMap[instance.category]!,
      'description': instance.description,
      'reference': instance.reference,
      'createdAt': instance.createdAt.toIso8601String(),
      'processedAt': instance.processedAt?.toIso8601String(),
      'currency': instance.currency,
      'merchantName': instance.merchantName,
      'location': instance.location,
      'balanceAfter': instance.balanceAfter,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.debit: 'debit',
  TransactionType.credit: 'credit',
  TransactionType.transfer: 'transfer',
  TransactionType.payment: 'payment',
  TransactionType.deposit: 'deposit',
  TransactionType.withdrawal: 'withdrawal',
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.pending: 'pending',
  TransactionStatus.completed: 'completed',
  TransactionStatus.failed: 'failed',
  TransactionStatus.cancelled: 'cancelled',
};

const _$TransactionCategoryEnumMap = {
  TransactionCategory.food: 'food',
  TransactionCategory.transport: 'transport',
  TransactionCategory.shopping: 'shopping',
  TransactionCategory.entertainment: 'entertainment',
  TransactionCategory.bills: 'bills',
  TransactionCategory.healthcare: 'healthcare',
  TransactionCategory.education: 'education',
  TransactionCategory.travel: 'travel',
  TransactionCategory.investment: 'investment',
  TransactionCategory.salary: 'salary',
  TransactionCategory.other: 'other',
};
