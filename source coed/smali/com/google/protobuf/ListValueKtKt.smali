###### Class com.google.protobuf.ListValueKtKt (com.google.protobuf.ListValueKtKt)
.class public final Lcom/google/protobuf/ListValueKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializelistValue(Lpc/l;)Lcom/google/protobuf/ListValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/ListValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/ListValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/ListValueKt$Dsl;->Companion:Lcom/google/protobuf/ListValueKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/ListValue;->newBuilder()Lcom/google/protobuf/ListValue$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/ListValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/ListValue$Builder;)Lcom/google/protobuf/ListValueKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/ListValueKt$Dsl;->_build()Lcom/google/protobuf/ListValue;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/ListValue;Lpc/l;)Lcom/google/protobuf/ListValue;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/ListValue;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/ListValueKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/ListValue;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/ListValueKt$Dsl;->Companion:Lcom/google/protobuf/ListValueKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/ListValue$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/ListValueKt$Dsl$Companion;->_create(Lcom/google/protobuf/ListValue$Builder;)Lcom/google/protobuf/ListValueKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/ListValueKt$Dsl;->_build()Lcom/google/protobuf/ListValue;

    move-result-object p0

    return-object p0
.end method
