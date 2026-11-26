###### Class com.google.protobuf.BytesValueKtKt (com.google.protobuf.BytesValueKtKt)
.class public final Lcom/google/protobuf/BytesValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializebytesValue(Lpc/l;)Lcom/google/protobuf/BytesValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/BytesValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/BytesValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/BytesValueKt$Dsl;->Companion:Lcom/google/protobuf/BytesValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/BytesValue;->newBuilder()Lcom/google/protobuf/BytesValue$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/BytesValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/BytesValue$Builder;)Lcom/google/protobuf/BytesValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/BytesValueKt$Dsl;->_build()Lcom/google/protobuf/BytesValue;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/BytesValue;Lpc/l;)Lcom/google/protobuf/BytesValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/BytesValue;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/BytesValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/BytesValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/BytesValueKt$Dsl;->Companion:Lcom/google/protobuf/BytesValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/BytesValue$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/BytesValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/BytesValue$Builder;)Lcom/google/protobuf/BytesValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/BytesValueKt$Dsl;->_build()Lcom/google/protobuf/BytesValue;

    move-result-object p0

    return-object p0
.end method
