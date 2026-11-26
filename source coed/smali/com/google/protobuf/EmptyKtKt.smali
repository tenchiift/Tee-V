###### Class com.google.protobuf.EmptyKtKt (com.google.protobuf.EmptyKtKt)
.class public final Lcom/google/protobuf/EmptyKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializeempty(Lpc/l;)Lcom/google/protobuf/Empty;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/EmptyKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Empty;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/EmptyKt$Dsl;->Companion:Lcom/google/protobuf/EmptyKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Empty;->newBuilder()Lcom/google/protobuf/Empty$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/EmptyKt$Dsl$Companion;->_create(Lcom/google/protobuf/Empty$Builder;)Lcom/google/protobuf/EmptyKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/EmptyKt$Dsl;->_build()Lcom/google/protobuf/Empty;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Empty;Lpc/l;)Lcom/google/protobuf/Empty;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Empty;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/EmptyKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Empty;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/EmptyKt$Dsl;->Companion:Lcom/google/protobuf/EmptyKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Empty$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/EmptyKt$Dsl$Companion;->_create(Lcom/google/protobuf/Empty$Builder;)Lcom/google/protobuf/EmptyKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/EmptyKt$Dsl;->_build()Lcom/google/protobuf/Empty;

    move-result-object p0

    return-object p0
.end method
