###### Class com.google.protobuf.FloatValueKtKt (com.google.protobuf.FloatValueKtKt)
.class public final Lcom/google/protobuf/FloatValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializefloatValue(Lpc/l;)Lcom/google/protobuf/FloatValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/FloatValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/FloatValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/FloatValueKt$Dsl;->Companion:Lcom/google/protobuf/FloatValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/FloatValue;->newBuilder()Lcom/google/protobuf/FloatValue$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/FloatValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/FloatValue$Builder;)Lcom/google/protobuf/FloatValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/FloatValueKt$Dsl;->_build()Lcom/google/protobuf/FloatValue;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/FloatValue;Lpc/l;)Lcom/google/protobuf/FloatValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/FloatValue;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/FloatValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/FloatValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/FloatValueKt$Dsl;->Companion:Lcom/google/protobuf/FloatValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/FloatValue$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/FloatValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/FloatValue$Builder;)Lcom/google/protobuf/FloatValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/FloatValueKt$Dsl;->_build()Lcom/google/protobuf/FloatValue;

    move-result-object p0

    return-object p0
.end method
