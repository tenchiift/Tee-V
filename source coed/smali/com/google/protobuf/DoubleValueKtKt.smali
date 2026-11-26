###### Class com.google.protobuf.DoubleValueKtKt (com.google.protobuf.DoubleValueKtKt)
.class public final Lcom/google/protobuf/DoubleValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializedoubleValue(Lpc/l;)Lcom/google/protobuf/DoubleValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/DoubleValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/DoubleValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/DoubleValueKt$Dsl;->Companion:Lcom/google/protobuf/DoubleValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/DoubleValue;->newBuilder()Lcom/google/protobuf/DoubleValue$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/DoubleValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/DoubleValue$Builder;)Lcom/google/protobuf/DoubleValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/DoubleValueKt$Dsl;->_build()Lcom/google/protobuf/DoubleValue;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/DoubleValue;Lpc/l;)Lcom/google/protobuf/DoubleValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/DoubleValue;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/DoubleValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/DoubleValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/DoubleValueKt$Dsl;->Companion:Lcom/google/protobuf/DoubleValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/DoubleValue$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/DoubleValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/DoubleValue$Builder;)Lcom/google/protobuf/DoubleValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/DoubleValueKt$Dsl;->_build()Lcom/google/protobuf/DoubleValue;

    move-result-object p0

    return-object p0
.end method
