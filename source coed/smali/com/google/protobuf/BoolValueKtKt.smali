###### Class com.google.protobuf.BoolValueKtKt (com.google.protobuf.BoolValueKtKt)
.class public final Lcom/google/protobuf/BoolValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializeboolValue(Lpc/l;)Lcom/google/protobuf/BoolValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/BoolValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/BoolValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/BoolValueKt$Dsl;->Companion:Lcom/google/protobuf/BoolValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/BoolValue;->newBuilder()Lcom/google/protobuf/BoolValue$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/BoolValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/BoolValue$Builder;)Lcom/google/protobuf/BoolValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/BoolValueKt$Dsl;->_build()Lcom/google/protobuf/BoolValue;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/BoolValue;Lpc/l;)Lcom/google/protobuf/BoolValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/BoolValue;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/BoolValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/BoolValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/BoolValueKt$Dsl;->Companion:Lcom/google/protobuf/BoolValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/BoolValue$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/BoolValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/BoolValue$Builder;)Lcom/google/protobuf/BoolValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/BoolValueKt$Dsl;->_build()Lcom/google/protobuf/BoolValue;

    move-result-object p0

    return-object p0
.end method
