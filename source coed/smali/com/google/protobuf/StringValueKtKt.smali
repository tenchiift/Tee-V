###### Class com.google.protobuf.StringValueKtKt (com.google.protobuf.StringValueKtKt)
.class public final Lcom/google/protobuf/StringValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializestringValue(Lpc/l;)Lcom/google/protobuf/StringValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/StringValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/StringValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/StringValueKt$Dsl;->Companion:Lcom/google/protobuf/StringValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/StringValue;->newBuilder()Lcom/google/protobuf/StringValue$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/StringValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/StringValue$Builder;)Lcom/google/protobuf/StringValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/StringValueKt$Dsl;->_build()Lcom/google/protobuf/StringValue;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/StringValue;Lpc/l;)Lcom/google/protobuf/StringValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/StringValue;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/StringValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/StringValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/StringValueKt$Dsl;->Companion:Lcom/google/protobuf/StringValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/StringValue$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/StringValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/StringValue$Builder;)Lcom/google/protobuf/StringValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/StringValueKt$Dsl;->_build()Lcom/google/protobuf/StringValue;

    move-result-object p0

    return-object p0
.end method
