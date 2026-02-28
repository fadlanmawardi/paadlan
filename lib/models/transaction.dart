// To parse this JSON data, do
//
//     final transactionPayload = transactionPayloadFromJson(jsonString);

import 'dart:convert';

TransactionPayload transactionPayloadFromJson(String str) => TransactionPayload.fromJson(json.decode(str));

String transactionPayloadToJson(TransactionPayload data) => json.encode(data.toJson());

class TransactionPayload {
    String id;
    int userId;
    String recipientName;
    String recipientAddress;
    String recipientPhone;
    int subtotal;
    int totalAmount;
    String status;
    DateTime createdAt;
    List<Detail> details;

    TransactionPayload({
        required this.id,
        required this.userId,
        required this.recipientName,
        required this.recipientAddress,
        required this.recipientPhone,
        required this.subtotal,
        required this.totalAmount,
        required this.status,
        required this.createdAt,
        required this.details,
    });

    factory TransactionPayload.fromJson(Map<String, dynamic> json) => TransactionPayload(
        id: json["id"],
        userId: json["user_id"],
        recipientName: json["recipient_name"],
        recipientAddress: json["recipient_address"],
        recipientPhone: json["recipient_phone"],
        subtotal: json["subtotal"],
        totalAmount: json["total_amount"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        details: List<Detail>.from(json["details"].map((x) => Detail.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "recipient_name": recipientName,
        "recipient_address": recipientAddress,
        "recipient_phone": recipientPhone,
        "subtotal": subtotal,
        "total_amount": totalAmount,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "details": List<dynamic>.from(details.map((x) => x.toJson())),
    };
}

class Detail {
    String transactionId;
    int productId;
    int quantity;
    int price;
    int subtotal;

    Detail({
        required this.transactionId,
        required this.productId,
        required this.quantity,
        required this.price,
        required this.subtotal,
    });

    factory Detail.fromJson(Map<String, dynamic> json) => Detail(
        transactionId: json["transaction_id"],
        productId: json["product_id"],
        quantity: json["quantity"],
        price: json["price"],
        subtotal: json["subtotal"],
    );

    Map<String, dynamic> toJson() => {
        "transaction_id": transactionId,
        "product_id": productId,
        "quantity": quantity,
        "price": price,
        "subtotal": subtotal,
    };
}
