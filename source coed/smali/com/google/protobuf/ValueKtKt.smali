###### Class com.google.protobuf.ValueKtKt (com.google.protobuf.ValueKtKt)
.class public final Lcom/google/protobuf/ValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializevalue(Lpc/l;)Lcom/google/protobuf/Value;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/ValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Value;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/ValueKt$Dsl;->Companion:Lcom/google/protobuf/ValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Value;->newBuilder()Lcom/google/protobuf/Value$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/ValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/Value$Builder;)Lcom/google/protobuf/ValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/ValueKt$Dsl;->_build()Lcom/google/protobuf/Value;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Value;Lpc/l;)Lcom/google/protobuf/Value;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Value;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/ValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Value;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/ValueKt$Dsl;->Companion:Lcom/google/protobuf/ValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Value$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/ValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/Value$Builder;)Lcom/google/protobuf/ValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/ValueKt$Dsl;->_build()Lcom/google/protobuf/Value;

    move-result-object p0

    return-object p0
.end method

.method public static final getListValueOrNull(Lcom/google/protobuf/ValueOrBuilder;)Lcom/google/protobuf/ListValue;
    .registers 2

    invoke-interface {p0}, Lcom/google/protobuf/ValueOrBuilder;->hasListValue()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p0}, Lcom/google/protobuf/ValueOrBuilder;->getListValue()Lcom/google/protobuf/ListValue;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final getStructValueOrNull(Lcom/google/protobuf/ValueOrBuilder;)Lcom/google/protobuf/Struct;
    .registers 2

    invoke-interface {p0}, Lcom/google/protobuf/ValueOrBuilder;->hasStructValue()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p0}, Lcom/google/protobuf/ValueOrBuilder;->getStructValue()Lcom/google/protobuf/Struct;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method
