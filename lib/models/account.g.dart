// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AccountAdapter extends TypeAdapter<Account> {
  @override
  final int typeId = 1;

  @override
  Account read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Account(
      id: fields[0] as String,
      userId: fields[1] as String,
      accountNumber: fields[2] as String,
      accountName: fields[3] as String,
      type: fields[4] as AccountType,
      balance: fields[5] as double,
      availableBalance: fields[6] as double,
      currency: fields[7] as String,
      isActive: fields[8] as bool,
      createdAt: fields[9] as DateTime,
      lastUpdated: fields[10] as DateTime,
      creditLimit: fields[11] as double?,
      interestRate: fields[12] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, Account obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.accountNumber)
      ..writeByte(3)
      ..write(obj.accountName)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.balance)
      ..writeByte(6)
      ..write(obj.availableBalance)
      ..writeByte(7)
      ..write(obj.currency)
      ..writeByte(8)
      ..write(obj.isActive)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.lastUpdated)
      ..writeByte(11)
      ..write(obj.creditLimit)
      ..writeByte(12)
      ..write(obj.interestRate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AccountTypeAdapter extends TypeAdapter<AccountType> {
  @override
  final int typeId = 6;

  @override
  AccountType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AccountType.checking;
      case 1:
        return AccountType.savings;
      case 2:
        return AccountType.credit;
      case 3:
        return AccountType.investment;
      default:
        return AccountType.checking;
    }
  }

  @override
  void write(BinaryWriter writer, AccountType obj) {
    switch (obj) {
      case AccountType.checking:
        writer.writeByte(0);
        break;
      case AccountType.savings:
        writer.writeByte(1);
        break;
      case AccountType.credit:
        writer.writeByte(2);
        break;
      case AccountType.investment:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Account _$AccountFromJson(Map<String, dynamic> json) => Account(
      id: json['id'] as String,
      userId: json['userId'] as String,
      accountNumber: json['accountNumber'] as String,
      accountName: json['accountName'] as String,
      type: $enumDecode(_$AccountTypeEnumMap, json['type']),
      balance: (json['balance'] as num).toDouble(),
      availableBalance: (json['availableBalance'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      creditLimit: (json['creditLimit'] as num?)?.toDouble(),
      interestRate: (json['interestRate'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$AccountToJson(Account instance) => <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'accountNumber': instance.accountNumber,
      'accountName': instance.accountName,
      'type': _$AccountTypeEnumMap[instance.type]!,
      'balance': instance.balance,
      'availableBalance': instance.availableBalance,
      'currency': instance.currency,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'creditLimit': instance.creditLimit,
      'interestRate': instance.interestRate,
    };

const _$AccountTypeEnumMap = {
  AccountType.checking: 'checking',
  AccountType.savings: 'savings',
  AccountType.credit: 'credit',
  AccountType.investment: 'investment',
};
