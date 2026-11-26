###### Class com.google.protobuf.UInt64ValueKtKt (com.google.protobuf.UInt64ValueKtKt)
.class public final Lcom/google/protobuf/UInt64ValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializeuInt64Value(Lpc/l;)Lcom/google/protobuf/UInt64Value;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/UInt64ValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/UInt64Value;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/UInt64ValueKt$Dsl;->Companion:Lcom/google/protobuf/UInt64ValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/UInt64Value;->newBuilder()Lcom/google/protobuf/UInt64Value$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/UInt64ValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/UInt64Value$Builder;)Lcom/google/protobuf/UInt64ValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/UInt64ValueKt$Dsl;->_build()Lcom/google/protobuf/UInt64Value;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/UInt64Value;Lpc/l;)Lcom/google/protobuf/UInt64Value;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/UInt64Value;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/UInt64ValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/UInt64Value;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/UInt64ValueKt$Dsl;->Companion:Lcom/google/protobuf/UInt64ValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/UInt64Value$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/UInt64ValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/UInt64Value$Builder;)Lcom/google/protobuf/UInt64ValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/UInt64ValueKt$Dsl;->_build()Lcom/google/protobuf/UInt64Value;

    move-result-object p0

    return-object p0
.end method
