###### Class gatewayprotocol.v1.TransactionDataKtKt (gatewayprotocol.v1.TransactionDataKtKt)
.class public final Lgatewayprotocol/v1/TransactionDataKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializetransactionData(Lpc/l;)Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lgatewayprotocol/v1/TransactionDataKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;"
        }
    .end annotation

    sget-object v0, Lgatewayprotocol/v1/TransactionDataKt$Dsl;->Companion:Lgatewayprotocol/v1/TransactionDataKt$Dsl$Companion;

    invoke-static {}, Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;->newBuilder()Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lgatewayprotocol/v1/TransactionDataKt$Dsl$Companion;->_create(Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData$Builder;)Lgatewayprotocol/v1/TransactionDataKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lgatewayprotocol/v1/TransactionDataKt$Dsl;->_build()Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;Lpc/l;)Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;",
            "Lpc/l<",
            "-",
            "Lgatewayprotocol/v1/TransactionDataKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;"
        }
    .end annotation

    sget-object v0, Lgatewayprotocol/v1/TransactionDataKt$Dsl;->Companion:Lgatewayprotocol/v1/TransactionDataKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData$Builder;

    invoke-virtual {v0, p0}, Lgatewayprotocol/v1/TransactionDataKt$Dsl$Companion;->_create(Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData$Builder;)Lgatewayprotocol/v1/TransactionDataKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lgatewayprotocol/v1/TransactionDataKt$Dsl;->_build()Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionData;

    move-result-object p0

    return-object p0
.end method

.method public static final getTimestampOrNull(Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionDataOrBuilder;)Lcom/google/protobuf/Timestamp;
    .registers 2

    invoke-interface {p0}, Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionDataOrBuilder;->hasTimestamp()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p0}, Lgatewayprotocol/v1/TransactionEventRequestOuterClass$TransactionDataOrBuilder;->getTimestamp()Lcom/google/protobuf/Timestamp;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method
